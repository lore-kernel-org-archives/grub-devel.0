Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LOtUZ-0005tG-9i
	for mharc-grub-devel@gnu.org; Mon, 19 Jan 2009 07:44:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LOtUW-0005q2-HK
	for grub-devel@gnu.org; Mon, 19 Jan 2009 07:44:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LOtUU-0005n9-O1
	for grub-devel@gnu.org; Mon, 19 Jan 2009 07:44:32 -0500
Received: from [199.232.76.173] (port=57677 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LOtUU-0005ms-Ff
	for grub-devel@gnu.org; Mon, 19 Jan 2009 07:44:30 -0500
Received: from mailout06.t-online.de ([194.25.134.19]:51801)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LOtUU-0004ZC-2r
	for grub-devel@gnu.org; Mon, 19 Jan 2009 07:44:30 -0500
Received: from fwd04.aul.t-online.de by mailout06.sul.t-online.de with smtp 
	id 1LOtUR-0004CE-00; Mon, 19 Jan 2009 13:44:27 +0100
Received: from localhost
	(GEXSMQZLrhPWDPGw-q354pnTmX8Ff4M7qvS-fLHmmFirFYXkzKS-OOUpkaQlmeUw1v@[172.20.101.250])
	by fwd04.aul.t-online.de
	with esmtp id 1LOtU4-0rd5O40; Mon, 19 Jan 2009 13:44:04 +0100
MIME-Version: 1.0
Received: from 194.45.13.131:41520 by cmpweb17.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-2-24 on API V3-3-19)
In-Reply-To: <874ozvsisy.fsf@xs4all.nl>
References: <497376DE.1030302@t-online.de> <874ozvsisy.fsf@xs4all.nl>
Date: Mon, 19 Jan 2009 13:44:04 +0100
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-24
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1LOtU4-0rd5O40@fwd04.aul.t-online.de>
X-ID: GEXSMQZLrhPWDPGw-q354pnTmX8Ff4M7qvS-fLHmmFirFYXkzKS-OOUpkaQlmeUw1v@t-dialin.net
X-TOI-MSGID: adabba1b-23a9-42ef-9430-62e80ae7ec1a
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
X-List-Received-Date: Mon, 19 Jan 2009 12:44:33 -0000

Marco Gerards wrote:
> Christian Franke <...> writes:
> 
> > This patch fixes the data I/O protocol of the ATA PACKET command.
> > 
> > The current implementation does not read the byte count
> > registers. ATAPI read may not work if the drive sends the data in
> > more than one block.
> > 
> > In conjunction with my recent SCSI blocksize patch, ATAPI CD/DVD
> > drives should now work.
> > 
> 
> Sorry for not commenting on many things on this list.  I am too busy
> to check all this.  

N.P.

Meantime, I have tested the SCSI and ATAPI fixes on several PC. If there
are no further comments, I will commit these soon.

Christian





