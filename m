Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwpmQ-00087z-HC
	for mharc-grub-devel@gnu.org; Tue, 26 Sep 2017 09:20:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44470)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwpmM-00087Z-Uf
	for grub-devel@gnu.org; Tue, 26 Sep 2017 09:20:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwpmI-0005vi-VF
	for grub-devel@gnu.org; Tue, 26 Sep 2017 09:20:02 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:44776)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dwpmI-0005uc-OJ
	for grub-devel@gnu.org; Tue, 26 Sep 2017 09:19:58 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwpmF-001D37-M4>; Tue, 26 Sep 2017 15:19:55 +0200
Received: from z92e7.pia.fu-berlin.de ([87.77.146.231] helo=[10.146.231.3])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwpmF-001sWb-Fh>; Tue, 26 Sep 2017 15:19:55 +0200
To: grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Maturity of GRUB on powerpc/ppc64?
Message-ID: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
Date: Tue, 26 Sep 2017 15:19:55 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.77.146.231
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
X-List-Received-Date: Tue, 26 Sep 2017 13:20:05 -0000

Hi!

On powerpc systems, Debian-Installer contains the following warning
when trying to set up GRUB as the default bootloader [1]:

  "grub-installer/grub_not_mature_on_this_platform ARCH $ARCH"

Does anyone know whether GRUB has matured on powerpc or is it still
considered experimental?

Adrian

> [1] https://anonscm.debian.org/git/d-i/grub-installer.git/tree/grub-installer#n310

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

