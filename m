Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKe3A-0005db-UP
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 14:54:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKe38-0005aJ-W1
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:54:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKe37-0005WM-5Q
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:54:26 -0400
Received: from [199.232.76.173] (port=41913 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKe36-0005W4-Qr
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:54:24 -0400
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28]:2449)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KKe36-0003pY-DN
	for grub-devel@gnu.org; Sun, 20 Jul 2008 14:54:24 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m6KIsKta064384
	for <grub-devel@gnu.org>; Sun, 20 Jul 2008 20:54:21 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080703001716.13881.1754.stgit@dv.roinet.com>
	<87lk0i6cxo.fsf@xs4all.nl> <1215118211.2734.8.camel@dv>
	<871w2927ia.fsf@xs4all.nl>
	<20080704130732.xtvmz0baecc04wc8-cebfxv@webmail.spamcop.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 20 Jul 2008 20:55:08 +0200
In-Reply-To: <20080704130732.xtvmz0baecc04wc8-cebfxv@webmail.spamcop.net>
	(Pavel Roskin's message of "Fri, 04 Jul 2008 13:07:32 -0400")
Message-ID: <87iqv0idwz.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Enable writing to ATA devices, fix several bugs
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
X-List-Received-Date: Sun, 20 Jul 2008 18:54:27 -0000

Pavel Roskin <proski@gnu.org> writes:

> Quoting Marco Gerards <mgerards@xs4all.nl>:
>
>>> I cannot get the ata module to recognize the hard drive on my test
>>> machine, so more work is needed to test it on the real hardware.
>>
>> Right, this needs more work.  I will have another look at ATA soon :-)
>
> That would be great!
>
>>> If you check Linux include/linux/ata.h, 1 is ATA_ERR, and we really need
>>> ata_ok(), which checks multiple flags.  So it's clearly material for a
>>> separate patch.
>>
>> No, I cannot check the Linux code.  AFAIK this can cause copyright
>> problems.  But I agree that more and better error checking is
>> required.
>
> I know.  That's why I'll write it from specifications or maybe I'll
> take it from the GNU/Hurd code.

Taking it from Specifications will be better.

I think the ATA driver of GNU Mach comes from Linux 2.0 or so.  So
that won't change anything for us ;(.

--
Marco



