Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOFy2-0000yV-3s
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOFy0-0000x5-PH
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOFxz-0000w8-5O
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:04 -0400
Received: from [199.232.76.173] (port=55866 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOFxy-0000vv-Op
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:02 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:50240)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KOFxy-0000dE-7v
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:02 -0400
Received: from [85.180.34.54] (e180034054.adsl.alicedsl.de [85.180.34.54])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KOFxr0gC3-0000dt; Wed, 30 Jul 2008 19:59:55 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Wed, 30 Jul 2008 19:59:57 +0200
Message-Id: <1217440797.23034.7.camel@fz-deb.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/+ifKCGwgFY7ZrqpeMUSGr3wrvroC/tZQC8tq
	gnyT/4+I+LnSEjCtfDN3oP1iRmKEgb4cLEk9l4JhH0l3MKTzcp
	AK210xgGn7eOPkbGVWHHb/8sEkP45G8
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Cc: 487565-forwarded@bugs.debian.org
Subject: booting grub2's core.img from grub2 or grub-legacy leads to a
	double prefix with mdraid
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
X-List-Received-Date: Wed, 30 Jul 2008 18:00:05 -0000

The multiboot code in grub2's core.img seems to be not correctly
working, if it's loaded from grub-legacy or grub2 when you use mdraid

As I already posted on Debian bug #487565
If the System is on a mdraid 1 so the core.img prefix is (md0)/boot/grub
then loading it from grub-legacy it becomes to (hd0,1)/boot/grub/

But now I tried loading core.img from grub2 with multiboot command
and this leads to (fd0,1,a)(md0)/boot/grub/
I don't use any BSD partitions just plain old msdos on Linux
The same core.img embed and loading directly with grub2 in MBR does work
fine.



