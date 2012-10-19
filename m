Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPHdC-0004xY-Cq
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 14:49:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44737)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@arm.com>) id 1TPHdA-0004xQ-BR
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:49:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@arm.com>) id 1TPHd8-0008Rn-VM
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:49:12 -0400
Received: from service88.mimecast.com ([195.130.217.12]:46610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@arm.com>) id 1TPHd8-0008RV-Mp
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:49:10 -0400
Received: from cam-owa1.Emea.Arm.com (fw-tnat.cambridge.arm.com
	[217.140.96.21]) by service87.mimecast.com;
	Fri, 19 Oct 2012 19:47:36 +0100
Received: from e200687 ([10.1.255.212]) by cam-owa1.Emea.Arm.com with
	Microsoft SMTPSVC(6.0.3790.0); Fri, 19 Oct 2012 19:47:36 +0100
From: "Leif Lindholm" <leif.lindholm@arm.com>
To: <grub-devel@gnu.org>
Subject: GRUB port for ARMv7-A U-Boot
Date: Fri, 19 Oct 2012 19:47:35 +0100
Message-ID: <000101cdae2a$3481be70$9d853b50$@lindholm@arm.com>
MIME-Version: 1.0
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: Ac2uKjQ/9wRD/FqORCKDQ1tN+9vM/Q==
Content-Language: en-gb
X-OriginalArrivalTime: 19 Oct 2012 18:47:36.0059 (UTC)
	FILETIME=[34C1D4B0:01CDAE2A]
X-MC-Unique: 112101919473600201
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 195.130.217.12
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Oct 2012 18:49:13 -0000

I have created a port of GRUB to the ARMv7-A architecture, running on top o=
f
the
U-Boot firmware. The "U-Boot API", created by Rafal Jaworowsky
<raj@semihalf.com>, provides the hardware abstraction layer. Console is
supported on serial port using the termios subsystem.

This port supports, and indeed relies on, flattened device trees (FDT) -
passed on from firmware, or loaded from a filesystem. My implementation use=
s
libfdt rather than trying to recycle the existing openfirmware code, and if
possible I would like to keep it that way, and have libfdt included in GRUB=
.

libfdt is dual-licensed, GPLv2+/BSD, and the copyright belongs to David
Gibson <dwg@au1.ibm.com>. I have a patch against the libfdt included in
http://jdl.com/software/dtc-v1.3.0.tgz that makes it build under GRUB.

The U-Boot API is released under GPLv2+ consists of 3 source files. They ar=
e
licensed under GPLv2+. The port also contains a crc32 checker I included
from the FreeBSD loader, copyright Gary S. Brown with the statement that
"You may use this program, or code or tables extracted from it, as desired
without restriction.". The crc32 checker is not strictly speaking required,
so could be removed if this poses any problems.

In addition to this, the port includes libgcc helper functions (aeabi_*)
taken from linux/arch/arm/lib, licensed under GPLv2+.

My intent is to set up a public repository on launchpad.net containing my
modifications on Monday. Do you have any opinions about how I should treat
the third-party software when I do this?

Regards,

Leif



