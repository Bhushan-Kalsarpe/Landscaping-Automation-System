public class WorkOrderService {

public static void createWorkOrders(
    Id accountId,
    Id workTypeId,
    Id serviceResourceId,
    List<Date> serviceDates,
    Datetime scheduleStart,
    Datetime scheduleEnd
){

List<WorkOrder> woList = new List<WorkOrder>();

for(Date d : serviceDates){

    WorkOrder wo = new WorkOrder();

    wo.AccountId = accountId;
    wo.WorkTypeId = workTypeId;
    wo.Subject = 'Landscaping Service';

    woList.add(wo);
}

insert woList;

List<ServiceAppointment> saList = new List<ServiceAppointment>();

for(Integer i=0; i<woList.size(); i++){

    Date serviceDate = serviceDates[i];

    Datetime startDT = Datetime.newInstance(serviceDate, scheduleStart.time());
    Datetime endDT   = Datetime.newInstance(serviceDate, scheduleEnd.time());

    ServiceAppointment sa = new ServiceAppointment();

    sa.ParentRecordId = woList[i].Id;
    sa.Status = 'New';
    sa.SchedStartTime = startDT;
    sa.SchedEndTime = endDT;

    saList.add(sa);
}

insert saList;

List<AssignedResource> arList = new List<AssignedResource>();

for(ServiceAppointment sa : saList){

    AssignedResource ar = new AssignedResource();

    ar.ServiceAppointmentId = sa.Id;
    ar.ServiceResourceId = serviceResourceId;

    arList.add(ar);
}

insert arList;

}
}