Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNfyx-0002AM-Ds
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 22:02:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNfyw-00028d-1V
	for grub-devel@gnu.org; Fri, 08 Feb 2008 22:02:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNfyt-00025T-FN
	for grub-devel@gnu.org; Fri, 08 Feb 2008 22:02:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNfyt-00025I-3G
	for grub-devel@gnu.org; Fri, 08 Feb 2008 22:02:19 -0500
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1JNfys-0007Fz-8t
	for grub-devel@gnu.org; Fri, 08 Feb 2008 22:02:18 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 97490A0D5923
	for <grub-devel@gnu.org>; Sat,  9 Feb 2008 04:02:16 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ChEI3b0FuvO0 for <grub-devel@gnu.org>;
	Sat,  9 Feb 2008 04:02:16 +0100 (CET)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 56F93A0D593C
	for <grub-devel@gnu.org>; Sat,  9 Feb 2008 04:02:15 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 209863AEA00; Sat,  9 Feb 2008 04:02:06 +0100 (CET)
Date: Sat, 9 Feb 2008 04:02:06 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20080209030205.GA12545@nubol.oskuro.net>
References: <20080208212900.GA30078@thorin> <20080209001716.GA19605@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080209001716.GA19605@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.24-1-686 i686)
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] manpages for everything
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
X-List-Received-Date: Sat, 09 Feb 2008 03:02:22 -0000

On Sat, Feb 09, 2008 at 01:17:16AM +0100, Robert Millan wrote:
> I think I missed --section here.  Possibly other options as well. --sou=
rce=3DFSF ?

Yes. For reference, I use this for GNU mailutils.

#!/bin/sh

## mangen.sh
## Copyright (C) 2004 Free Software Foundation, Inc.
##
## GNU Mailutils is free software; you can redistribute it and/or
## modify it under the terms of the GNU General Public License as
## published by the Free Software Foundation; either version 2, or (at
## your option) any later version.
##
## This program is distributed in the hope that it will be useful, but
## WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
## General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with this program; if not, write to the Free Software
## Foundation, Inc. 59 Temple Place, Suite 330, Boston, MA  02111-1307  U=
SA
##
## All mail utilities must be already installed!
## Requires `help2man'. Assume standard `/usr/local' by default.

set -e

if test -z "$1"; then
  prefix=3D"/usr/local"
else
  prefix=3D$1
fi

export LD_LIBRARY_PATH=3D"$prefix/lib"

help2man=3D"help2man"

bin1=3D"dotlock.mailutils frm.mailutils from.mailutils guimb mail mailuti=
ls-config messages.mailutils mimeview movemail.mailutils popauth readmsg.=
mailutils sieve"
sbin8=3D"comsatd imap4d pop3d"
libexec8=3D"mail.local mail.remote"

for program in $bin1; do
  echo "Creating $program.1..."
  desc=3D`$prefix/bin/$program --help | sed -n '2s/.*-- //p'`
  $help2man -N -i debian/mangen.inc -s 1 -S FSF -n "$desc" $prefix/bin/$p=
rogram >$program.1
done

for program in $sbin8; do
  desc=3D`$prefix/sbin/$program --help | sed -n '2s/.*-- //p'`
  echo "Creating $program.8..."
  $help2man -N -i debian/mangen.inc -s 8 -S FSF -n "$desc" $prefix/sbin/$=
program >$program.8
done

for program in $libexec8; do
  desc=3D`$prefix/lib/mailutils/$program --help | sed -n '2s/.*-- //p'`
  echo "Creating $program.8..."
  $help2man -N -i debian/mangen.inc -s 8mailutils -S FSF -n "$desc" $pref=
ix/lib/mailutils/$program >$program.8
done

exit 0

mangen.inc just includes the following, which doesn't apply to GRUB2:

[see also]
The complete GNU mailutils manual is not available in Debian systems
due to licensing reasons. You can find this manual online in the
GNU mailutils webpage:
.br
http://www.gnu.org/software/mailutils/manual/index.html.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


