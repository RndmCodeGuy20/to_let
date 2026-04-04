enum KanbanStatus { lead, contacted, visited, shortlisted, rejected, followUp }

extension KanbanStatusX on KanbanStatus {
  String get label => switch (this) {
    KanbanStatus.lead        => 'Lead',
    KanbanStatus.contacted   => 'Contacted',
    KanbanStatus.visited     => 'Visited',
    KanbanStatus.shortlisted => 'Shortlisted',
    KanbanStatus.rejected    => 'Rejected',
    KanbanStatus.followUp    => 'Follow up',
  };
}
