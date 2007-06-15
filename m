Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HzFO5-0004ts-Ky
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2007 13:15:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HzFO3-0004rW-DL
	for grub-devel@gnu.org; Fri, 15 Jun 2007 13:15:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HzFNz-0004oU-Ug
	for grub-devel@gnu.org; Fri, 15 Jun 2007 13:15:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HzFNz-0004oQ-Q9
	for grub-devel@gnu.org; Fri, 15 Jun 2007 13:14:59 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1HzFNy-00023M-EO
	for grub-devel@gnu.org; Fri, 15 Jun 2007 13:14:59 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.67)
	(envelope-from <stepan@openbios.org>)
	id 1HzFN6-0000YU-2t; Fri, 15 Jun 2007 19:14:04 +0200
Date: Fri, 15 Jun 2007 19:14:04 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070615171403.GA28272@coresystems.de>
References: <4672C095.6010902@bluebottle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4672C095.6010902@bluebottle.com>
X-Operating-System: Linux 2.6.22-rc2-git7-43-default on an x86_64
User-Agent: Mutt/1.5.15 (2007-04-06)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: Linux 2.6 (newer, 3)
Cc: Jay Estabrook <jay.estabrook@hp.com>, Nikita Schmidt <cetus@debian.org>
Subject: Re: Feature Request: Alpha-Linux support.. possible?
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
X-List-Received-Date: Fri, 15 Jun 2007 17:15:04 -0000

* Brian Evans <grknight2k@bluebottle.com> [070615 18:38]:
> The current DEC Alpha boot loaders MILO and aboot are unmaintained and
> frequently break with newer tool chains and kernels.

I have a machine for aboot, but I don't have a machine for MILO anymore.

MILO is still up and running on http://milo.coresystems.de/ but I had no
requests for changes in several years now.

> How hard would it be to add Alpha to Grub-2?

It'd probably be a lot easier to add support for SRM based systems than
for AlphaBIOS/ARCS based systems since those are using a 32bit PAL code,
effectively making the machine a 32bit machine on the BIOS level. The
workaround is to load 64bit PAL codes, such as those found in SRM or
MILO. The draw back is that you can not use BIOS callbacks anymore after
switching the PAL code so you have to provide your own SCSI drivers for
each controller. Hence MILO was married with the Linux kernel in a more
than unnatural way.

One possible scenario however:

1. Get the latest SRM PAL codes for all machines supported by MILO
   (MILOs PAL codes suck!)

2. Strip down MILO so it does not link against the kernel at all
   anymore. I know Nikita worked on that a long time ago and I 
   removed that stuff. I had to learn the hard way that this was a
   mistake

3. Patch Linload.exe/Loadlin.exe to load MILO plus a Kernel plus an
   initrd from the DOS partition. Jay, do you have the sources for the
   Ruffian loader? Is it still closed up? Could we change it and
   recompile it?

4. Have MILO start the Linux kernel from RAM loaded by 3.

5. Use kexec and whatever neat userspace utility to load the real Kernel
   from disk. Or just write the real kernel to the DOS partition and
   load it from there with no kexec in the game.

The big problem that kept me from trying that is that you need the
AlphaBIOS SDK (?) installed on a Windows box to patch
loadlin.exe/linload.exe and you need an (Alpha?) Windows box for that
which I did not have at the time.

> However, I do have an Alpha box to test with (read: break).
 
SRM? Alpha BIOS?

> Although the Alpha platform is no longer producing any new machines,
> many exist as servers or workstations and could be reused as Linux machines.

I want to revive mine, too, but I think I gave my Permedia2 card away by
accident and I dont have a supported card at the moment that would also
work in VMS :-( Guess Ebay is my friend.

Stefan


-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/


