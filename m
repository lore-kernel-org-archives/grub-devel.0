Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3quT-00026Y-Uw
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 09:21:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3quQ-000258-Sl
	for grub-devel@gnu.org; Mon, 19 Apr 2010 09:21:06 -0400
Received: from [140.186.70.92] (port=33166 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3quN-0001u1-IZ
	for grub-devel@gnu.org; Mon, 19 Apr 2010 09:21:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1O3qlO-0003ie-4i
	for grub-devel@gnu.org; Mon, 19 Apr 2010 09:11:47 -0400
Received: from mail.gmx.net ([213.165.64.20]:42943)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1O3qlN-0003iU-Oc
	for grub-devel@gnu.org; Mon, 19 Apr 2010 09:11:46 -0400
Received: (qmail invoked by alias); 19 Apr 2010 13:11:43 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp069) with SMTP; 19 Apr 2010 15:11:43 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX1/h7awf+l7hEXesoZzjEXHYZOiUazcKdxoGj6kj8k
	MdTcpRnBn8yBxb
Date: Mon, 19 Apr 2010 15:11:00 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Message-Id: <106387797623730@192.168.2.69>
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.55000000000000004
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: GNU xorriso 0.5.4 released
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 13:21:07 -0000

Hi,

as this is mainly a GRUB inspired release, i spam
grub-devel by an announcement.

xorriso-0.5.4 offers the grub-mkisofs features
which are used by grub-mkrescue 1.98.

For general info about xorriso see
  http://www.gnu.org/software/xorriso/README_xorriso
  http://www.gnu.org/software/xorriso/xorriso_eng.html
  http://www.gnu.org/software/xorriso/man_1_xorriso.html


GNU xorriso (GPLv3+) can be built from
  ftp://ftp.gnu.org/gnu/xorriso/xorriso-0.5.4.tar.gz
by
  tar xzf .../xorriso-0.5.4.tar.gz
  cd xorriso-0.5.4
  ./configure && make
and optional
  make install

A GPLv2+ build based on three dynamic libraries
can be made from
  http://files.libburnia-project.org/releases/libisofs-0.6.30.tar.gz
  http://files.libburnia-project.org/releases/libburn-0.8.0.pl00.tar.gz
  http://files.libburnia-project.org/releases/libisoburn-0.5.4.pl00.tar.gz
as described on
  http://libburnia-project.org/wiki/Releases
(xorriso is part of libisoburn-*.tar.gz).
libisofs can be used by Brasero.
libburn and libisofs are dependencies of xfburn.


Post bug reports or requests to one of these mailing lists:
  mailto:bug-xorriso@gnu.org
  mailto:libburn-hackers@pykix.org
  mailto:cdwrite@other.debian.org
or directly to me:
  mailto:scdbackup@gmx.net


Have a nice day :)

Thomas



