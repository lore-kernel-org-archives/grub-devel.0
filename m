Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dxU8x-00081n-UF
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2017 04:26:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dxU8v-00081h-Tz
	for grub-devel@gnu.org; Thu, 28 Sep 2017 04:26:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dxU8s-0003FG-LQ
	for grub-devel@gnu.org; Thu, 28 Sep 2017 04:26:01 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:59728)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dxU8s-0003A3-Dh
	for grub-devel@gnu.org; Thu, 28 Sep 2017 04:25:58 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dxU8o-000ec7-P4>; Thu, 28 Sep 2017 10:25:54 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dxU8o-001ioN-I1>; Thu, 28 Sep 2017 10:25:54 +0200
To: grub-devel@gnu.org
Cc: debian-sparc <debian-sparc@lists.debian.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: State of the SPARC patches for GRUB
Message-ID: <86437299-ef04-916e-01f6-9e95299768ca@physik.fu-berlin.de>
Date: Thu, 28 Sep 2017 10:25:54 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.169.187.172
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Thu, 28 Sep 2017 08:26:03 -0000

Hi!

Last year, Eric Snowberg from Oracle posted a number of patches [1] to
improve SPARC support in GRUB. Unfortunately, most of the patches have
not been merged as of today, so that users on SPARC are still stuck on
SILO which is old and effectively unmaintained and lacks many of the
convenience features of GRUB.

Can anyone tell me what is currently preventing the patches from being
merged? Eric is maintaining an external git repository [2] where he
keeps rebasing the patches, so it shouldn't be too much of a problem to
get the patches merged.

We have already tested the patches in Debian in unofficial builds of
the GRUB package and GRUB works as expected on modern SPARC machines.

Would be great if we could finally get rid of SILO in Debian.

Thanks,
Adrian

> [1] http://lists.gnu.org/archive/html/grub-devel/2016-06/msg00028.html
> [2] https://github.com/esnowberg/grub2-sparc

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

