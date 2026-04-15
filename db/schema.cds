namespace RiskManagement;

using { apihub_sandbox } from '../srv/external/apihub_sandbox.cds';

entity Risks
{
    key ID : UUID;
    title : String(100);
    prio : String(5);
    descr : String(100);
    impact : Integer;
    Criticality : Integer;
    mitigation : Association to one Mitigations;
    supplier : Association to one apihub_sandbox.A_BusinessPartner;
}

entity Mitigations
{
    key ID : UUID;
    CreatedAt : String(100);
    CreatedBy : String(100);
    Description : String(100);
    Owner : String(100);
    Timeline : String(100);
    risks : Association to many Risks on risks.mitigation = $self;
}
