"""Generate the fictional sample CSVs used by this portfolio project."""
import csv
import random
from datetime import date, timedelta
from pathlib import Path

random.seed(42)
ROOT = Path(__file__).parent
today = date(2026, 10, 31)
departments = ["Finance", "Operations", "Technology", "Human Resources", "Marketing", "Customer Experience", "Supply Chain", "Legal"]
managers = ["Alex Morgan", "Jamie Patel", "Taylor Chen", "Riley Brooks", "Casey Rivera", "Jordan Kim", "Avery Singh", "Quinn Bailey", "Morgan Reed", "Drew Foster"]
themes = ["Customer Portal", "Cloud Migration", "Inventory Optimization", "Finance Automation", "Data Governance", "Learning Platform", "Service Redesign", "Security Upgrade", "Regional Expansion", "Workforce Planning", "Reporting Modernization", "Supplier Integration", "Mobile Experience", "Process Improvement", "Network Refresh"]
statuses = ["Completed"] * 25 + ["In Progress"] * 55 + ["Not Started"] * 12 + ["On Hold"] * 8

def write(name, fields, rows):
    with (ROOT / name).open("w", newline="", encoding="utf-8-sig") as f:
        w = csv.DictWriter(f, fieldnames=fields); w.writeheader(); w.writerows(rows)

projects=[]; milestones=[]; risks=[]
for i in range(1, 101):
    status=statuses[i-1]; dept=departments[(i-1)%len(departments)]; start=date(2025,1,1)+timedelta(days=(i*11)%560)
    duration=120+(i*17)%240; due=start+timedelta(days=duration)
    if status=="Completed":
        actual=due+timedelta(days=(i%31)-10); pct=100
    elif status=="Not Started": actual=""; pct=0
    elif status=="On Hold": actual=""; pct=min(90, 20+(i*7)%65)
    else:
        actual=""; elapsed=max(0,(today-start).days); pct=min(95,max(5,int(elapsed/duration*100)+(i%17)-8))
    budget=round(80000+((i*7919)%920000),2)
    ratio={"Completed":0.92+(i%20)/100,"In Progress":0.25+(i%55)/100,"Not Started":0.02+(i%8)/100,"On Hold":0.15+(i%50)/100}[status]
    actual_spend=round(budget*ratio,2)
    projects.append(dict(ProjectID=f"P{i:03}",ProjectName=f"{themes[(i-1)%len(themes)]} - {dept} {((i-1)//len(themes))+1:02}",Department=dept,ProjectManager=managers[(i-1)%len(managers)],StartDate=start.isoformat(),DueDate=due.isoformat(),ActualCompletionDate=actual.isoformat() if actual else "",ProjectStatus=status,CompletionPercentage=pct,ProjectBudget=f"{budget:.2f}",ActualSpend=f"{actual_spend:.2f}"))
    for j in range(1,6):
        midue=start+timedelta(days=round(duration*j/5)); mstatus="Completed" if status=="Completed" or (status=="In Progress" and midue<=today and j<=max(1,pct//20)) else "Not Started"
        if status=="On Hold" and j==3: mstatus="In Progress"
        milestones.append(dict(MilestoneID=f"M{i:03}-{j:02}",ProjectID=f"P{i:03}",MilestoneName=["Requirements approved","Design signed off","Build complete","User acceptance testing","Launch and handover"][j-1],MilestoneDueDate=midue.isoformat(),MilestoneStatus=mstatus,ActualCompletionDate=(midue+timedelta(days=(i+j)%9-3)).isoformat() if mstatus=="Completed" else ""))
    for j in range(1,3):
        cats=["Schedule","Budget","Technology","Resources","Scope","Vendor"]
        severity=["Low","Medium","High","Critical"][(i+j*3)%4]
        risks.append(dict(RiskID=f"R{i:03}-{j:02}",ProjectID=f"P{i:03}",RiskCategory=cats[(i+j)%len(cats)],RiskDescription=f"Potential {cats[(i+j)%len(cats)].lower()} issue could affect delivery of project objectives.",RiskSeverity=severity,RiskStatus=["Open","Mitigating","Closed"][(i+j)%3],MitigationPlan="Review impact at weekly checkpoint; assign an owner and agree corrective actions.",RiskOwner=managers[(i+j-1)%len(managers)]))
write("projects.csv",list(projects[0]),projects); write("milestones.csv",list(milestones[0]),milestones); write("risks.csv",list(risks[0]),risks)
