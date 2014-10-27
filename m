Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XiaXr-0005ax-G9
	for mharc-grub-devel@gnu.org; Sun, 26 Oct 2014 23:00:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36660)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiaXj-0005UF-7L
	for grub-devel@gnu.org; Sun, 26 Oct 2014 23:00:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiaXd-0001NA-9s
	for grub-devel@gnu.org; Sun, 26 Oct 2014 23:00:27 -0400
Received: from [50.115.112.57] (port=41015 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiaXd-0001N4-3P
	for grub-devel@gnu.org; Sun, 26 Oct 2014 23:00:21 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:49584
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XiaXb-0044jZ-Cw
	for grub-devel@gnu.org; Sun, 26 Oct 2014 21:00:19 -0600
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
Subject: building grub2 on a Mac, possible bug
Message-Id: <F68DA301-E98C-48C7-BA53-4FB56B1801B2@colorremedies.com>
Date: Sun, 26 Oct 2014 21:00:18 -0600
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Mon, 27 Oct 2014 03:00:33 -0000

This is on a macbookpro9,2, running Fedora 20, and I've git cloned from =
git://git.savannah.gnu.org/grub.git and I'm in master branch.

$ ./configure
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type=85 x86_64-unknown-linux-gnu

The unknown seems suspicious. And at the end I see "GRUB2 will be =
compiled with following components:
Platform: i386-pc" which is also wrong.=20

If I use --with-platform=3Defi, then at the end I get "GRUB2 will be =
compiled with following components:
Platform: x86_64-efi" which is correct.

In the configure file I see this:
# Guess the platform if not specified.
if test "x$with_platform" =3D x; then
  case "$target_cpu"-"$target_vendor" in
    i386-apple) platform=3Defi ;;
    i386-*) platform=3Dpc ;;
    x86_64-apple) platform=3Defi ;;

I guess $target_vendor isn't getting set to apple and therefore platform =
doesn't get set to efi.


Chris Murphy=

