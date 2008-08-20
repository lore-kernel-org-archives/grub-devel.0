Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVmxx-0001Lc-JF
	for mharc-grub-devel@gnu.org; Wed, 20 Aug 2008 08:39:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVmxv-0001LF-EK
	for grub-devel@gnu.org; Wed, 20 Aug 2008 08:39:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVmxq-0001Kj-MV
	for grub-devel@gnu.org; Wed, 20 Aug 2008 08:39:06 -0400
Received: from [199.232.76.173] (port=49112 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVmxq-0001Kg-Gt
	for grub-devel@gnu.org; Wed, 20 Aug 2008 08:39:02 -0400
Received: from mta21.charter.net ([216.33.127.81]:58172)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KVmxq-0000z2-8m
	for grub-devel@gnu.org; Wed, 20 Aug 2008 08:39:02 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080820123853.TKGK9229.mta21.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 08:38:53 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080820123853.FBRB10008.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 08:38:53 -0400
Message-ID: <48AC105D.20604@isaac.cedarswampstudios.org>
Date: Wed, 20 Aug 2008 08:38:53 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: EFI report w/ linux 2.6.26.2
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
X-List-Received-Date: Wed, 20 Aug 2008 12:39:08 -0000

I tested with both video=vesafb and video=efifb on a 
self-compiled Linux-2.6.26.2 with a config based on 
Ubuntu's, both with my own compile of GRUB SVN head and with 
Bean's grub2-efi compile that had mysteriously worked better 
for me in some ways.

linux /... video=...fb agp=off root=/dev/sda4 gpt
initrd /...
boot

+ loading the 50MB initrd worked fine (I have no idea why my 
self-compiled Linux .ko modules are 5x the size of Ubuntu's :-)
+ it booted fine, except the graphics and sound (I could 
tell because of listening to disk noises and pressing the 
power button on the login screen did a clean shutdown as 
normal for Ubuntu; maybe I should've checked ssh-ing)
- Linux failed at graphics both in console and X: Linux made 
a funny pattern on the screen that didn't change (though it 
was different the two times I tried booting through EFI).
- No sound when there probably should've been

maybe I'm still doing something wrong, I dunno :-) ... BIOS 
boot is still working great.  Although, I tried putting 
grub2-bios on a USB Flash drive's MBR[is that the right 
terminology? it is partitioned, not superfloppy], and when I 
tried booting from it on my MacBook, rEFIt told me that 
booting it failed and that it's probably because Apple's 
support for USB-boot is not very good.  So I don't think I 
got even as far as the point of discovering whether grub 
worked (it had mentioned an odd device.map(IIRC) to me when 
installing).

-Isaac


