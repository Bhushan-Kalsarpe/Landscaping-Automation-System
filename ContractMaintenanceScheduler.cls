global class ContractMaintenanceScheduler implements Schedulable{
    
    global void execute(SchedulableContext sc){
        
        List<Contract> contracts=[
            
            SELECT Id,
            AccountId,
            StartDate,
            EndDate,
            Next_Service_Date__c,
            Service_Frequency__c,
            Work_Type__c,
            Service_Resource__c,
            Auto_Generate_Service__c
            
            FROM Contract
            WHERE Auto_Generate_Service__c=true
            
        ];
        
        Date todayDate=Date.today();
        
        for(Contract con:contracts){
            
            if(todayDate>=con.StartDate &&
               todayDate<=con.EndDate &&
               todayDate==con.Next_Service_Date__c){
                   
                   WorkOrderService.generateWorkOrders(con);
                   
                   FrequencyHelper.updateNextServiceDate(con);
                   
               }
            
        }
        
    }
    
}