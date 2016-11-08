Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4EoS-0001BO-Jv
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2016 17:24:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c4EoR-0001B5-4A
	for grub-devel@gnu.org; Tue, 08 Nov 2016 17:24:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c4EoN-0003pM-6t
	for grub-devel@gnu.org; Tue, 08 Nov 2016 17:24:15 -0500
Received: from emh03.mail.saunalahti.fi ([62.142.5.109]:51489)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <aaro.koskinen@iki.fi>)
	id 1c4EoN-0003o2-0H
	for grub-devel@gnu.org; Tue, 08 Nov 2016 17:24:11 -0500
Received: from raspberrypi-2.musicnaut.iki.fi
	(85-76-21-130-nat.elisa-mobile.fi [85.76.21.130])
	by emh03.mail.saunalahti.fi (Postfix) with ESMTP id 713A6188839;
	Wed,  9 Nov 2016 00:23:59 +0200 (EET)
Date: Wed, 9 Nov 2016 00:23:59 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20161014 (1.7.1)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 62.142.5.109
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
X-List-Received-Date: Tue, 08 Nov 2016 22:24:16 -0000

Hi,

When upgrading from 2.00 to 2.02~beta3, I noticed that on powerpc it's
no longer possible to build with --disable-grub-mkfont: ./configure
forces it and complains about missing fontconfig etc.

However, when I delete those checks from the configure script, I'm able
to build and install a working bootloader for my G4 & G5 Macs (with the
same functionality as with 2.00, using either OF console or serial).

So I think those configure checks should be relaxed. I think it's overkill
to require fontconfig etc. stuff just to build a serial console bootloader
for G5 server.

A.

