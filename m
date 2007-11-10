Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IquPA-00005G-Uq
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 12:46:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IquP9-0008Uh-73
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:45:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IquP7-0008S9-9V
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:45:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IquP7-0008S1-5V
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:45:57 -0500
Received: from smtp-vbr1.xs4all.nl ([194.109.24.21])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IquP5-0005Uk-Vq
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:45:56 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr1.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAAHjsbZ007500
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 18:45:54 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070905184109.GA30281@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 10 Nov 2007 18:46:28 +0100
In-Reply-To: <20070905184109.GA30281@thorin> (Robert Millan's message of "Wed, 
	5 Sep 2007 20:41:09 +0200")
Message-ID: <87lk96c7t7.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: detecting other versions of SmartFirmware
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
X-List-Received-Date: Sat, 10 Nov 2007 17:45:59 -0000

Robert Millan <rmh@aybabtu.com> writes:

> 2007-09-05  Robert Millan  <rmh@aybabtu.com>
>
>         * kern/powerpc/ieee1275/cmain.c (grub_ieee1275_test_flag): Detect
>         SmartFirmware version updates (as released by Sven Luther), and avoid
>         setting GRUB_IEEE1275_FLAG_NO_PARTITION_0 or
>         GRUB_IEEE1275_FLAG_0_BASED_PARTITIONS unless the running version is
>         known broken.

This doesn't break anything, right?  In that case we better have this
applied soon :-)

--
Marco



