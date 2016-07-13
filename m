Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bNK12-0004BV-E2
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2016 09:15:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43771)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ludo@gnu.org>) id 1bNJfa-0002Ss-IU
	for grub-devel@gnu.org; Wed, 13 Jul 2016 08:53:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ludo@gnu.org>) id 1bNJfU-0004bo-DV
	for grub-devel@gnu.org; Wed, 13 Jul 2016 08:53:42 -0400
Received: from fencepost.gnu.org ([2001:4830:134:3::e]:53660)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <ludo@gnu.org>)
	id 1bNJfN-0004aB-KP; Wed, 13 Jul 2016 08:53:29 -0400
Received: from reverse-83.fdn.fr ([80.67.176.83]:59080 helo=pluto)
	by fencepost.gnu.org with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.82) (envelope-from <ludo@gnu.org>)
	id 1bNJfL-0005ZZ-3v; Wed, 13 Jul 2016 08:53:28 -0400
From: ludo@gnu.org (Ludovic =?utf-8?Q?Court=C3=A8s?=)
To: grub-devel@gnu.org
Cc: Jan Nieuwenhuizen <janneke@gnu.org>
Subject: video_checksum.c test failure
X-URL: http://www.fdn.fr/~lcourtes/
X-Revolutionary-Date: 26 Messidor an 224 de la =?utf-8?Q?R=C3=A9volution?=
X-PGP-Key-ID: 0x090B11993D9AEBB5
X-PGP-Key: http://www.fdn.fr/~lcourtes/ludovic.asc
X-PGP-Fingerprint: 3CE4 6455 8A84 FDC6 9DB4  0CFB 090B 1199 3D9A EBB5
X-OS: x86_64-unknown-linux-gnu
Date: Wed, 13 Jul 2016 14:53:25 +0200
Message-ID: <87oa61lmwq.fsf@gnu.org>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/24.5 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4830:134:3::e
X-Mailman-Approved-At: Wed, 13 Jul 2016 09:15:50 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Jul 2016 12:53:45 -0000

Hello!

With 2.02~beta3 we=E2=80=99re experiencing the same test failure as describ=
ed at
<https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00242.html>.
This is in an environment that contains a bunch of UTF-8 locales and has
LC_ALL=3Den_US.utf8, FWIW.

Any idea about what could be missing from our build environment, or
additional info we could provide to investigate?

Thanks,
Ludo=E2=80=99.

