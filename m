Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dX1eb-0001rS-Hi
	for mharc-grub-devel@gnu.org; Mon, 17 Jul 2017 04:45:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1dX1eZ-0001qx-7c
	for grub-devel@gnu.org; Mon, 17 Jul 2017 04:45:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1dX1eV-0006o4-CI
	for grub-devel@gnu.org; Mon, 17 Jul 2017 04:45:19 -0400
Received: from smtp2.signet.nl ([83.96.147.103]:48748)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@xenhideout.nl>) id 1dX1eV-0006Hf-4p
	for grub-devel@gnu.org; Mon, 17 Jul 2017 04:45:15 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp2.signet.nl (Postfix) with ESMTP id 1B88340D25DA
	for <grub-devel@gnu.org>; Mon, 17 Jul 2017 10:44:48 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Mon, 17 Jul 2017 10:44:48 +0200
From: Xen <list@xenhideout.nl>
To: grub-devel@gnu.org
Subject: Re: CAN GRUB DO WRITING OPERATIONS ON ATTACHED DRIVES ?
In-Reply-To: <15d4d561106.ingegneriaforense@alice.it>
References: <15d4d561106.ingegneriaforense@alice.it>
Message-ID: <cd2a89074a4bcd08c3cded0687fb7426@xenhideout.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.2.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 83.96.147.103
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 Jul 2017 08:45:20 -0000

ingegneriaforense@alice.it schreef op 16-07-2017 23:37:

> 1- After a PC restart (that is when the BIOS/UEFI has finished to 
> inizialize hardware periferals and give the control to the GRUB) i'm 
> interesting to know if GRUB implicitily (that is without an explicit 
> command from a user) can write to a drive attached to a computer.
> For example:
> A- the PC is turn off
> B- I put an usb stick in the usb port (no matter if usb is bootable or 
> not); you can suppose usb stick is formatted NTFS
> C- I turn on the PC
> QUESTION: after the BIOS finish its procedure and gives the control to 
> the GRUB, the GRUB can do, in some way that i ignore, writing 
> operations into the USB drive attached to the usb port.
> 
> The same question is for IDE and SATA drives (for example internal 
> attached Hard Disks different from the first containing the OS).

I don't think you have specified your question very well.

Is your question whether grub CAN do these things, or whether grub DOES 
do these things?

