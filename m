Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xduap-0007Zk-W2
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 01:24:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37064)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1Xds7H-0000xG-Js
	for grub-devel@gnu.org; Mon, 13 Oct 2014 22:45:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1Xds7B-0004Vr-Ti
	for grub-devel@gnu.org; Mon, 13 Oct 2014 22:45:39 -0400
Received: from web006.ispnoc.net ([178.21.20.23]:60724)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <info@gluglug.org.uk>) id 1Xds7B-0004Vl-Mz
	for grub-devel@gnu.org; Mon, 13 Oct 2014 22:45:33 -0400
Received: from 236.193.187.81.in-addr.arpa ([81.187.193.236]
	helo=[192.168.1.100])
	by web006.ispnoc.net with esmtpsa (TLSv1:DHE-RSA-AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <info@gluglug.org.uk>)
	id 1Xds6m-0006ud-CT
	for grub-devel@gnu.org; Tue, 14 Oct 2014 04:45:08 +0200
Message-ID: <543C8E49.9000303@gluglug.org.uk>
Date: Tue, 14 Oct 2014 03:45:29 +0100
From: The Gluglug <info@gluglug.org.uk>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:31.0) Gecko/20100101 Thunderbird/31.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: build issue with 631a820: missing initialiser
	[-Werror=missing-field-initializers]
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 178.21.20.23
X-Mailman-Approved-At: Tue, 14 Oct 2014 01:24:18 -0400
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
X-List-Received-Date: Tue, 14 Oct 2014 02:45:45 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Here is how I try to build GRUB (to be used as a coreboot payload):

git clone git://git.savannah.gnu.org/grub.git
cd grub
./autogen.sh
./configure --with-platform=coreboot
make

Usually this works, but recently I get this error:

loader/i386/pc/linux.c: In function ‘grub_cmd_initrd’:
loader/i386/pc/linux.c:391:10: error: missing initialiser
[-Werror=missing-field-initializers]
loader/i386/pc/linux.c:391:10: error: (near initialisation for
‘initrd_ctx.components’) [-Werror=missing-field-initializers]
cc1: all warnings being treated as errors
make[3]: *** [loader/i386/pc/linux16_module-linux.o] Error 1
make[3]: Leaving directory `/home/user/libreboot/grub/grub-core'
make[2]: *** [all] Error 2
make[2]: Leaving directory `/home/user/libreboot/grub/grub-core'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/home/user/libreboot/grub'
make: *** [all] Error 2

I tracked it down to commit 631a82003851ca68bfaf87e12be5c94e14cd2a91.
Short of reverting the commit, what is the best way to go about
solving this issue?


-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iQEcBAEBAgAGBQJUPI5IAAoJEP9Ft0z50c+Ug64IAMeQEmnQcj82JEBllTh1rAs7
2YT39SxdzUmQK2LG5Lq6yv7Soh3hgVhObHhokGrs8lEgzV4jVELkPnzIrLFG/Mqk
akOXQSUlM8ra7ZNwTW5ThlDETqQjkj98T2yL2sDXClBCm/u9FFzN6eybcM0jUIfd
pa8rW53B4snG5DOmcmjvo5VQX1Gr7WPYUGPiSuqfqlqePhsiUkea6jzMmkTwhukW
oqeyFmNrZ3VIzobhy/4wKmD104/IzLeyaaMBlWOLl4qc9/HSLJhR5i62BaqC2GAS
jEjDfO0uvrE7C24St902lBezCPxyB11lhZEU18uy/KA1BY08C2Ie0qmHPmvaGls=
=mk/h
-----END PGP SIGNATURE-----

