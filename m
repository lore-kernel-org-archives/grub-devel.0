Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6P7z-0000i2-5m
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 09:13:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6P7t-0000gn-BH
	for grub-devel@gnu.org; Tue, 19 May 2009 09:13:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6P7n-0000em-EZ
	for grub-devel@gnu.org; Tue, 19 May 2009 09:13:00 -0400
Received: from [199.232.76.173] (port=50677 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6P7l-0000eY-UQ
	for grub-devel@gnu.org; Tue, 19 May 2009 09:12:54 -0400
Received: from mailout09.t-online.de ([194.25.134.84]:33187)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1M6P7l-0000IU-BS
	for grub-devel@gnu.org; Tue, 19 May 2009 09:12:53 -0400
Received: from fwd04.aul.t-online.de by mailout09.sul.t-online.de with smtp 
	id 1M6P7j-00019R-03; Tue, 19 May 2009 15:12:51 +0200
Received: from localhost
	(Z2YinvZGwhchtDOtboHrNyxhfxtpxjWSiffAefGq5YXRsPju+-wZC9Fxi4LYTAGZRg@[172.20.101.250])
	by fwd04.aul.t-online.de
	with esmtp id 1M6P7a-0SfD5U0; Tue, 19 May 2009 15:12:42 +0200
MIME-Version: 1.0
Received: from 194.45.13.131:43494 by cmpweb33.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-3-0-5 on API V3-5-2-5)
In-Reply-To: <1242692278.26306.3.camel@mj>
References: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
	<d7ead6de0905181059m39d37f65kb6506a1336ba7437@mail.gmail.com>
	<d7ead6de0905181104pca0dc43y656348070447d977@mail.gmail.com>
	<1242689772.16522.1.camel@mj> <1242692278.26306.3.camel@mj>
Date: Tue, 19 May 2009 15:12:42 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-3-0-5
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1M6P7a-0SfD5U0@fwd04.aul.t-online.de>
X-ID: Z2YinvZGwhchtDOtboHrNyxhfxtpxjWSiffAefGq5YXRsPju+-wZC9Fxi4LYTAGZRg@t-dialin.net
X-TOI-MSGID: e97567ef-fcbb-40ff-bf5b-5b6445fab1ea
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] ata.mod under qemu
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
X-List-Received-Date: Tue, 19 May 2009 13:13:03 -0000

Pavel Roskin wrote:
> On Mon, 2009-05-18 at 19:36 -0400, Pavel Roskin wrote:
> 
> > I did a quick check, and your patch has no effect on my system.  I'm
> > using Fedora 11 with qemu 0.10.  After inserting the ata module, ls
> > shows no disks, with or without your patch.
> > 
> 
> Never mind, my "quick check" was too quick.  I forgot to change
> prefix, so it's just ls that was failing.
> 
> Your patch makes the CD-ROM visible.  Without your patch, only hard
> drivers are seen.
> 

Thanks for the problem report.

According to 'qemu-0.10.4/hw/ide.c', the (READY bit of the) status
register is actually cleared by some commands like RESET and DIAGNOSE if
an ATAPI device is connected. This conforms to ATA parallel transport
standard.

When I added the '(sts == 0x00)' check, I made the false assumption that
device detection through the READY bit is safe. It was added to speed-up
the detection of the missing slave port of some SATA controllers working
in IDE-mode. The check can be safely removed, the only drawback is an
extra ~1s timeout for each SATA controller.

I will commit a fix soon.

-- 
Regards,
Christian Franke





