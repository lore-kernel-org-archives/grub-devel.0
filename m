Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JodJl-0001aP-AR
	for mharc-grub-devel@gnu.org; Wed, 23 Apr 2008 07:39:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JodJj-0001aC-HW
	for grub-devel@gnu.org; Wed, 23 Apr 2008 07:39:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JodJi-0001Zt-Mh
	for grub-devel@gnu.org; Wed, 23 Apr 2008 07:39:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JodJi-0001Zk-I5
	for grub-devel@gnu.org; Wed, 23 Apr 2008 07:39:14 -0400
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JodJh-0006aG-KY
	for grub-devel@gnu.org; Wed, 23 Apr 2008 07:39:13 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m3NBdCnT066508
	for <grub-devel@gnu.org>; Wed, 23 Apr 2008 13:39:12 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080422184219.44620@gmx.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Apr 2008 13:40:11 +0200
In-Reply-To: <20080422184219.44620@gmx.net> (Dominik Epple's message of "Tue, 
	22 Apr 2008 20:42:19 +0200")
Message-ID: <87y774hk9w.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: First keystroke works, more do not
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
X-List-Received-Date: Wed, 23 Apr 2008 11:39:16 -0000

Hi Dominik,

"Dominik Epple" <Dominik.Epple@gmx.de> writes:

> using grub-pc 1.96 from debian testing, booting with grub works
> fine. If one does not touch the keyboard. If I touch any key, the
> following things happen:
>
> 1. The keytroke has the expected result, e.g. selecting the next boot
> image, or going into the command editor when pressing 'e', etc.
> 2. The count down for automatic booting stops 3. Further keystrokes do
> not work 4. The combination of 2. and 3. means that the system will
> not boot, and I need to reset the machine.
>
> Well... this is on a Mac Pro (early 2008) with its standard USB
> keyboard. Grub is invoked after rEFIt has done the first stage of
> booting. Grub is installed into the MBR of the linux partition. The
> disk is partitioned like bootcamp does it (using a GPT Partition
> Table, and mirroring the partion layout into the MBR partition (that
> should be the protective MBR partition...)), with four partitions
> (standard bootcamp partitioning includes three partitions).

This is a known problem when working with the Mac.  Actually, GRUB
Legacy has the same problem.  Here a hack is used by some
distributions to work around this problem.  So I assume a firmware
update might fix this.

I am not sure if I want this hack in GRUB 2, as it involved busy
waiting...

--
Marco



