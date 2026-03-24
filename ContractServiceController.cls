public with sharing class ContractServiceController {

    public class OptionWrapper {
        @AuraEnabled public String label;
        @AuraEnabled public String value;

        public OptionWrapper(String label,String value){
            this.label = label;
            this.value = value;
        }
    }

    // Contracts
    @AuraEnabled(cacheable=true)
    public static List<OptionWrapper> getContracts(){

        List<OptionWrapper> options = new List<OptionWrapper>();

        for(Contract c : [
            SELECT Id, ContractNumber
            FROM Contract
            LIMIT 50
        ]){
            options.add(new OptionWrapper(c.ContractNumber , c.Id));
        }

        return options;
    }

    // Work Types
    @AuraEnabled(cacheable=true)
    public static List<OptionWrapper> getWorkTypes(){

        List<OptionWrapper> options = new List<OptionWrapper>();

        for(WorkType wt : [
            SELECT Id, Name
            FROM WorkType
        ]){
            options.add(new OptionWrapper(wt.Name , wt.Id));
        }

        return options;
    }

    // Service Resources
    @AuraEnabled(cacheable=true)
    public static List<OptionWrapper> getResources(){

        List<OptionWrapper> options = new List<OptionWrapper>();

        for(ServiceResource sr : [
            SELECT Id, Name
            FROM ServiceResource
        ]){
            options.add(new OptionWrapper(sr.Name , sr.Id));
        }

        return options;
    }

 @AuraEnabled
public static String saveConfiguration(
    Id contractId,
    String frequency,
    Integer serviceDate,
    Id workTypeId,
    Id serviceResourceId,
    Datetime scheduleStart,
    Datetime scheduleEnd
){

    try{

        System.debug('Starting configuration');

        Contract con = [
            SELECT Id, AccountId
            FROM Contract
            WHERE Id = :contractId
            LIMIT 1
        ];

        // Update Contract
        con.Service_Frequency__c = frequency;
        con.Service_Date__c = serviceDate;
        con.Work_Type__c = workTypeId;
        con.Service_Resource__c = serviceResourceId;
        con.Auto_Generate_Service__c = true;

        if(scheduleStart != null){
            con.Next_Service_Date__c = scheduleStart.date();
        }

        update con;

        System.debug('Contract updated');

        /*
        ---------------------
        CREATE WORK ORDER
        ---------------------
        */

        WorkOrder wo = new WorkOrder();

        wo.AccountId = con.AccountId;
        wo.WorkTypeId = workTypeId;
        wo.Subject = 'Contract Service';

        insert wo;

        System.debug('WorkOrder created: ' + wo.Id);

        /*
        ---------------------
        SERVICE APPOINTMENT
        ---------------------
        */

        ServiceAppointment sa = new ServiceAppointment();

        sa.ParentRecordId = wo.Id;
      //  sa.Status = 'New';

        if(scheduleStart != null){
            sa.SchedStartTime = scheduleStart;
        }

        if(scheduleEnd != null){
            sa.SchedEndTime = scheduleEnd;
        }

        insert sa;

        System.debug('Service Appointment created: ' + sa.Id);

        /*
        ---------------------
        ASSIGN RESOURCE
        ---------------------
        */

        if(serviceResourceId != null){

            AssignedResource ar = new AssignedResource();

            ar.ServiceAppointmentId = sa.Id;
            ar.ServiceResourceId = serviceResourceId;

           

            insert ar;

            System.debug('Resource assigned');
        }

        return 'SUCCESS';

    } catch(Exception e){

        System.debug('ERROR: ' + e.getMessage());
        System.debug('STACK: ' + e.getStackTraceString());

        throw new AuraHandledException(e.getMessage());
    }
}
}