-- this procedure retrieves all meetings for a specific client
DELIMITER //

CREATE PROCEDURE GetClientMeetings(IN inputClientId INT)
BEGIN
  SELECT c.cname, m.meetingTopic, m.meetingDate
  FROM clients c
  JOIN meetings m ON c.clientId = m.clientId
  WHERE c.clientId = inputClientId
  ORDER BY m.meetingDate;
END //

DELIMITER ;
call GetClientMeetings(1);

-- this view summarizes the total meetings and attendees for each client
create view ClientMeetingSummary AS
SELECT c.cname, COUNT(m.meetingId) AS totalMeetings, SUM(m.numberOfPeople) AS totalAttendees
FROM clients c
LEFT JOIN meetings m ON c.clientId = m.clientId
GROUP BY c.cname; 

select * from ClientMeetingSummary;

-- trigger to automatically delete meetings when a client is deleted
DELIMITER //

CREATE TRIGGER AfterClientDelete
AFTER DELETE ON clients
FOR EACH ROW
BEGIN
  DELETE FROM meetings WHERE clientId = OLD.clientId;
END //

DELIMITER ;

-- index to improve performance of queries filtering by clientId in meetings
CREATE INDEX idx_clientId ON meetings(clientId);

-- CREATE A COMPOSITE INDEX ON meetings for clientId and meetingDate to optimize queries filter by both fields
-- what data makes the index work
-- this index will improve performance for queries that filter by clientId and meetingDate, such as:
-- SELECT c.cname, m.meetingTopic, m.meetingDate
-- FROM clients c
-- JOIN meetings m ON c.clientId = m.clientId
-- WHERE c.clientId = 1 AND m.meetingDate > '2026-06-15'
CREATE INDEX idx_clientId_meetingDate ON meetings(clientId, meetingDate);
