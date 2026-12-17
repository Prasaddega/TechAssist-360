import { LightningElement, wire } from 'lwc';
import getRequests from '@salesforce/apex/ITRequestController.getRequests';

const COLUMNS = [
    { label: 'Request #', fieldName: 'Name', type: 'text' },
    { label: 'Subject', fieldName: 'Subject__c', type: 'text' },
    { label: 'Category', fieldName: 'Request_Category__c', type: 'text' },
    { label: 'Priority', fieldName: 'Priority__c', type: 'text' },
    { label: 'Status', fieldName: 'Status__c', type: 'text' },
    { label: 'Asset', fieldName: 'assetName', type: 'text' }
];

export default class ItRequestManager extends LightningElement {
    searchKey = '';
    statusFilter = 'All';
    columns = COLUMNS;
    requests = [];

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'New', value: 'New' },
        { label: 'Assigned', value: 'Assigned' },
        { label: 'In Progress', value: 'In Progress' },
        { label: 'Resolved', value: 'Resolved' },
        { label: 'Closed', value: 'Closed' }
    ];

    @wire(getRequests, { searchKey: '$searchKey', statusFilter: '$statusFilter' })
    wiredRequests({ data, error }) {
        if (data) {
            this.requests = data.map(row => ({
                ...row,
                assetName: row.Related_Asset__r ? row.Related_Asset__r.Asset_Name__c : 'N/A'
            }));
        } else if (error) {
            console.error('Error loading requests:', error);
        }
    }

    handleSearchChange(event) {
        this.searchKey = event.target.value;
    }

    handleStatusChange(event) {
        this.statusFilter = event.detail.value;
    }
}