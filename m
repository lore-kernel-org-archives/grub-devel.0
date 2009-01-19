Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LOr8u-00007k-JL
	for mharc-grub-devel@gnu.org; Mon, 19 Jan 2009 05:14:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LOr8r-00007Q-Tj
	for grub-devel@gnu.org; Mon, 19 Jan 2009 05:14:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LOr8p-00006H-MT
	for grub-devel@gnu.org; Mon, 19 Jan 2009 05:14:00 -0500
Received: from [199.232.76.173] (port=54684 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LOr8o-000064-Tz
	for grub-devel@gnu.org; Mon, 19 Jan 2009 05:13:59 -0500
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34]:2946)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1LOr8o-0002VG-F0
	for grub-devel@gnu.org; Mon, 19 Jan 2009 05:13:58 -0500
Received: from marco (249-174.surfsnel.dsl.internl.net [145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id n0JADsMd019722
	for <grub-devel@gnu.org>; Mon, 19 Jan 2009 11:13:54 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <497376DE.1030302@t-online.de>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 19 Jan 2009 11:15:41 +0100
In-Reply-To: <497376DE.1030302@t-online.de> (Christian Franke's message of
	"Sun, 18 Jan 2009 19:37:18 +0100")
Message-ID: <874ozvsisy.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 4.6-4.9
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
X-List-Received-Date: Mon, 19 Jan 2009 10:14:02 -0000

Christian Franke <Christian.Franke@t-online.de> writes:

> This patch fixes the data I/O protocol of the ATA PACKET command.
>
> The current implementation does not read the byte count
> registers. ATAPI read may not work if the drive sends the data in more
> than one block.
>
> In conjunction with my recent SCSI blocksize patch, ATAPI CD/DVD
> drives should now work.

Sorry for not commenting on many things on this list.  I am too busy
to check all this.  Perhaps my USB code might help in some occasions
for scsi.c, I am not completely sure if they are in sync.  I sent in
the USB code earlier.  This code can be committed, although endianess
is not handled correctly at all places.

--
Marco



