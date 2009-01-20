Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LPDKr-0007I2-8T
	for mharc-grub-devel@gnu.org; Tue, 20 Jan 2009 04:55:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LPDKp-0007HB-Bz
	for grub-devel@gnu.org; Tue, 20 Jan 2009 04:55:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LPDKn-0007Fm-P4
	for grub-devel@gnu.org; Tue, 20 Jan 2009 04:55:50 -0500
Received: from [199.232.76.173] (port=46287 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LPDKn-0007Fc-LF
	for grub-devel@gnu.org; Tue, 20 Jan 2009 04:55:49 -0500
Received: from mailout07.t-online.de ([194.25.134.83]:49667)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LPDKn-0008RU-6l
	for grub-devel@gnu.org; Tue, 20 Jan 2009 04:55:49 -0500
Received: from fwd06.aul.t-online.de by mailout07.sul.t-online.de with smtp 
	id 1LPDKj-000477-08; Tue, 20 Jan 2009 10:55:45 +0100
Received: from localhost
	(SaV71OZGrhvNEzckfNzRneDON9snzXr7F0IY0LWQFQV0hEYeA5ywAIxUDYp7Kg7wMS@[172.20.101.250])
	by fwd06.aul.t-online.de
	with esmtp id 1LPDKY-0M4aPY0; Tue, 20 Jan 2009 10:55:34 +0100
MIME-Version: 1.0
Received: from 62.153.158.82:56674 by cmpweb24.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-2-24 on API V3-3-19)
In-Reply-To: <87zlhmqrm3.fsf@xs4all.nl>
References: <497376DE.1030302@t-online.de> <874ozvsisy.fsf@xs4all.nl>
	<1LOtU4-0rd5O40@fwd04.aul.t-online.de> <4974E7AF.9030001@t-online.de>
	<87zlhmqrm3.fsf@xs4all.nl>
Date: Tue, 20 Jan 2009 10:55:34 +0100
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-24
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1LPDKY-0M4aPY0@fwd06.aul.t-online.de>
X-ID: SaV71OZGrhvNEzckfNzRneDON9snzXr7F0IY0LWQFQV0hEYeA5ywAIxUDYp7Kg7wMS@t-dialin.net
X-TOI-MSGID: cbea2a9b-2e32-4ff9-a356-41d59395477d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] (ata.mod) Fix ATAPI protocol
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Jan 2009 09:55:52 -0000

Marco Gerards wrote:
> > Committed, plus an additional wait in grub_atapi_identify.
> 
> Great! :-)
> 
> > Open issues:
> > - grub_pio_read/write() check the ERR bit without ensuring !BSY.
> > - ata_read fails if (batch % size) == 0.
> > - ata_write does not work at all, it uses the read cmd.
> 
> grub_ata_write does not use the read cmd, or do you mean indirectly?
> In that case, where does it use the read command?
> 

cmd_write is set, but not used:

grub_ata_readwrite (...)
{
  ...
      cmd = GRUB_ATA_CMD_READ_SECTORS;
      cmd_write = GRUB_ATA_CMD_WRITE_SECTORS;


  if (rw == 0)
    {
      ...
    } else {
      /* Write sectors.  */
      if (grub_ata_cmd (dev, cmd))
-----------------------------^^^ GRUB_ATA_CMD_READ_SECTORS
      ...
    }
  ...
}

I will post a patch for all 3 issues soon.

Christian





