import { LightningElement, track, wire } from 'lwc';

import saveConfiguration from '@salesforce/apex/ContractServiceController.saveConfiguration';
import getContracts from '@salesforce/apex/ContractServiceController.getContracts';
import getWorkTypes from '@salesforce/apex/ContractServiceController.getWorkTypes';
import getResources from '@salesforce/apex/ContractServiceController.getResources';

export default class ContractServiceScheduler extends LightningElement {

@track contractId;
@track frequency;
@track serviceDate;
@track workTypeId;
@track serviceResourceId;
@track scheduleStart;
@track scheduleEnd;

contractOptions=[];
workTypeOptions=[];
serviceResourceOptions=[];

frequencyOptions=[
{label:'Weekly',value:'Weekly'},
{label:'Monthly',value:'Monthly'},
{label:'Yearly',value:'Yearly'}
];

@wire(getContracts)
wiredContracts({data}){
if(data){
this.contractOptions=data;
}
}

@wire(getWorkTypes)
wiredWorkTypes({data}){
if(data){
this.workTypeOptions=data;
}
}

@wire(getResources)
wiredResources({data}){
if(data){
this.serviceResourceOptions=data;
}
}

handleContract(e){ this.contractId=e.detail.value; }
handleFrequency(e){ this.frequency=e.detail.value; }
handleDate(e){ this.serviceDate=e.detail.value; }
handleWorkType(e){ this.workTypeId=e.detail.value; }
handleServiceResource(e){ this.serviceResourceId=e.detail.value; }

handleStart(e){ this.scheduleStart=e.detail.value; }
handleEnd(e){ this.scheduleEnd=e.detail.value; }

saveConfig(){

    saveConfiguration({
        contractId: this.contractId,
        frequency: this.frequency,
        serviceDate: this.serviceDate,
        workTypeId: this.workTypeId,
        serviceResourceId: this.serviceResourceId,
        scheduleStart: this.scheduleStart ? new Date(this.scheduleStart).toISOString() : null,
        scheduleEnd: this.scheduleEnd ? new Date(this.scheduleEnd).toISOString() : null
    })
    .then(()=>{
        alert('Contract Updated Successfully');
    })
    .catch(error=>{
        console.error(error);
        alert('Error updating contract');
    })
    
    }
}