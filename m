Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ihl9T-0006ck-QT
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2007 08:04:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ihl9R-0006c2-Q9
	for grub-devel@gnu.org; Tue, 16 Oct 2007 08:03:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ihl9O-0006ab-8D
	for grub-devel@gnu.org; Tue, 16 Oct 2007 08:03:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ihl9O-0006aY-5v
	for grub-devel@gnu.org; Tue, 16 Oct 2007 08:03:54 -0400
Received: from mailout09.sul.t-online.de ([194.25.134.84]
	helo=mailout09.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1Ihl9N-00034G-KC
	for grub-devel@gnu.org; Tue, 16 Oct 2007 08:03:53 -0400
Received: from fwd32.aul.t-online.de by mailout09.sul.t-online.com with smtp 
	id 1Ihl9L-0003fd-07; Tue, 16 Oct 2007 14:03:51 +0200
Received: from localhost
	(Th9IkBZAghpaVLGKj6J0K-qvDz2jkeLcSHQmRiwyRxsvjTpE7rm58V9gbPMsaZLZbV@[172.20.101.250])
	by fwd32.aul.t-online.de
	with esmtp id 1Ihl95-0ez6x60; Tue, 16 Oct 2007 14:03:35 +0200
MIME-Version: 1.0
Date: Tue, 16 Oct 2007 14:03:35 +0200
To: grub-devel@gnu.org
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-0-8
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1Ihl95-0ez6x60@fwd32.aul.t-online.de>
X-ID: Th9IkBZAghpaVLGKj6J0K-qvDz2jkeLcSHQmRiwyRxsvjTpE7rm58V9gbPMsaZLZbV@t-dialin.net
X-TOI-MSGID: 610dec7e-4b29-4b24-baca-e8acdbe1f466
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Tue, 16 Oct 2007 12:03:58 -0000

Hi,

I would like to contribute my Cygwin port of grub2.

A patch vs. current CVS (cvs co -D "2007-10-16 UTC" ...) is available
here:
http://franke.dvrdns.org/cygwin/grub/grub2-20071016-cygwin.patch
A proposed changelog entry is located in the patch itself
(Changelog.cygwin).

A compiled version is here:
http://franke.dvrdns.org/cygwin/grub/grub2-20071016-cygwin.tar.bz2
(Caution: grub-setup/install only tested in a VM yet ;-)

Major changes:

- Option -N of Cygwin ld has no effect. This is handled by a linker
script detected by configure.

- Cygwin gas supports only PE format, not ELF. The ".previous" and
".type" directive have been removed and the loader changed accordingly.

- For Cygwin, ELF .mod files are produced by an extra objcopy step.
Unfortunately, objcopy has a bug when converting PE to ELF: The pc
relative relocation offsets are not adjusted. This is handled by an ugly
hack in the loader. I hope to find a fix for objcopy.

- The HAVE_ASM_USCORE case is now handled properly. It actually works to
load modules compiled on Linux by a kernel compiled on Cygwin and vice
versa.

- Added options "-t prefix" and "-t all" to grub-probe.

- grub-emu curses KEY_*s work now.

- Fixed 2 bugs in "(host)" filesystem, grub-emu now finds partitions.

- Two fixes in the memory map evaluation, added a primitive memory
existence test.


Open issues found during testing:

- Cygwin "prefix" detection does no work for path below /cygdrive/.

- update-grub does not work on Cygwin yet.

- A memtest86+ zImage (from grml 1.0) does not boot when loaded with
"linux" command. Same image works with "kernel" command from grub 0.97.

- "terminal gfxterm", "videotest" and "vbetest" do not work. Characters
are not visible. This could also be reproduced when compiled on Linux.


Thanks for any comment.

Cheers,

Christian





