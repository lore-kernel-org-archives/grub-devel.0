Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dl6Q2-00023D-Sc
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2005 10:41:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dl6Q0-00020p-1Y
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:41:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dl6Py-0001zE-4c
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:41:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dl6Oo-0000gJ-Iy
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:40:18 -0400
Received: from [32.97.110.129] (helo=e31.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Dl6RH-0007lP-CE
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:42:51 -0400
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e31.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j5MEdcai028670
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 10:39:38 -0400
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j5MEdcBj293628
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:39:38 -0600
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	j5MEdbXS032445
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:39:37 -0600
Received: from [192.168.0.101] (sig-9-65-60-189.mts.ibm.com [9.65.60.189])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j5MEdbCt032401
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:39:37 -0600
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <a6265da205062206557e502bcf@mail.gmail.com>
References: <a6265da205062206557e502bcf@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <64c8c4afc49869212a63f132712abf68@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 22 Jun 2005 09:39:39 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: How to create boot CDROM with GRUB2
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
X-List-Received-Date: Wed, 22 Jun 2005 14:41:32 -0000

On Jun 22, 2005, at 8:55 AM, Dennis Clarke wrote:

> I went through the steps with configure and make and install into a
> prefix of ~/pkgs/local  with the end result being :
>
> dclarke@debian:~/pkgs/local$ find . -ls
> 195965    4 drwxr-xr-x   5 dclarke  users        4096 Jun 21 18:13 .
> 195966    4 drwxr-xr-x   3 dclarke  users        4096 Jun 21 18:10 
> ./share
> 195967    4 drwxr-xr-x   3 dclarke  users        4096 Jun 21 18:10 
> ./share/grub
> 195968    4 drwxr-xr-x   2 dclarke  users        4096 Jun 21 18:10
> ./share/grub/powerpc-ieee1275
> 195969    8 -rw-r--r--   1 dclarke  users        5892 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/_linux.mod
> 195970    4 -rw-r--r--   1 dclarke  users        1868 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/linux.mod
> 195974    8 -rw-r--r--   1 dclarke  users        6564 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/fat.mod
> 195975   12 -rw-r--r--   1 dclarke  users        8940 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/ufs.mod
> 195976    8 -rw-r--r--   1 dclarke  users        6500 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/ext2.mod
> 195977    8 -rw-r--r--   1 dclarke  users        6312 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/minix.mod
> 195978    8 -rw-r--r--   1 dclarke  users        7628 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/hfs.mod
> 195979    8 -rw-r--r--   1 dclarke  users        8116 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/jfs.mod
> 195980   36 -rw-r--r--   1 dclarke  users       36424 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/normal.mod
> 195981    4 -rw-r--r--   1 dclarke  users        1316 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/hello.mod
> 195982    4 -rw-r--r--   1 dclarke  users        3128 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/font.mod
> 195983    8 -rw-r--r--   1 dclarke  users        5540 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/ls.mod
> 195984    4 -rw-r--r--   1 dclarke  users        1400 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/boot.mod
> 195985    4 -rw-r--r--   1 dclarke  users        2252 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/cmp.mod
> 195986    4 -rw-r--r--   1 dclarke  users        2020 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/cat.mod
> 195987    4 -rw-r--r--   1 dclarke  users        2300 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/terminal.mod
> 195988    4 -rw-r--r--   1 dclarke  users        3124 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/fshelp.mod
> 195989    4 -rw-r--r--   1 dclarke  users        2876 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/amiga.mod
> 195990    4 -rw-r--r--   1 dclarke  users        2704 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/apple.mod
> 195991    4 -rw-r--r--   1 dclarke  users        4024 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/pc.mod
> 195992    4 -rw-r--r--   1 dclarke  users        1404 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/suspend.mod
> 195993    8 -rw-r--r--   1 dclarke  users        4300 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/loopback.mod
> 195994    4 -rw-r--r--   1 dclarke  users        2460 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/help.mod
> 195995    4 -rw-r--r--   1 dclarke  users        1276 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/reboot.mod
> 195996    4 -rw-r--r--   1 dclarke  users        1320 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/halt.mod
> 195997    4 -rw-r--r--   1 dclarke  users        2940 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/sun.mod
> 195998    4 -rw-r--r--   1 dclarke  users        1604 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/default.mod
> 195999    4 -rw-r--r--   1 dclarke  users        1596 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/timeout.mod
> 196000    4 -rw-r--r--   1 dclarke  users        1512 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/configfile.mod
> 196001    4 -rw-r--r--   1 dclarke  users         325 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/moddep.lst
> 196002    4 -rw-r--r--   1 dclarke  users         334 Jun 21 18:10
> ./share/grub/powerpc-ieee1275/command.lst
> 196003    4 drwxr-xr-x   2 dclarke  users        4096 Jun 21 18:10 
> ./bin
> 196004  456 -rwxr-xr-x   1 dclarke  users      462473 Jun 21 18:10
> ./bin/grub-emu
> 196005   76 -rwxr-xr-x   1 dclarke  users       71158 Jun 21 18:10
> ./bin/grub-mkimage
> 214585    4 drwxr-xr-x   2 dclarke  users        4096 Jun 21 18:10 
> ./sbin

Keep in mind that so far we have not been using "make install". That 
said, what is the problem you're pointing out here? That the "grubof" 
executable itself is missing?

(As more people start using this, we really need to rename "grubof" 
before we become stuck with that name forever.)

> dclarke@debian:~/pkgs/local$ uname -a
> Linux debian 2.6.8-pegasos #1 Wed Aug 18 16:40:30 CEST 2004 ppc 
> GNU/Linux
>
>
> My system is a PowerPC based unit with open firmware.  In fact it is a
> GENESI ODW unit thus : http://www.pegasosppc.com/odw.php
>
> There is no floppy device but I guess I could attach one somehow.
> What I need to do is install the GRUB2 bootloader on this unit but I
> would prefer to have it on a bootable CDROM  first.
>
> Is there any clear way to achieve this ?

Have you seen this page? If not, it should get you started: 
http://www.autistici.org/grub/moin.cgi/TestingOnPowerPC

> Dennis Clarke
> dclarke@blastwave.org

Do you intend for Open Solaris to use multiboot, or the Linux loader, 
or write a custom loader for it?

-Hollis



