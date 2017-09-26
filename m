Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwvLz-00067N-1r
	for mharc-grub-devel@gnu.org; Tue, 26 Sep 2017 15:17:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58336)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwvLq-00063E-RE
	for grub-devel@gnu.org; Tue, 26 Sep 2017 15:17:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwvLm-0006wm-P1
	for grub-devel@gnu.org; Tue, 26 Sep 2017 15:17:02 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:38965)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dwvLm-0006uc-46
	for grub-devel@gnu.org; Tue, 26 Sep 2017 15:16:58 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwvLi-003GZq-NB>; Tue, 26 Sep 2017 21:16:54 +0200
Received: from p57a9bbac.dip0.t-ipconnect.de ([87.169.187.172]
	helo=[192.168.178.65]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwvLi-002Qmw-Fc>; Tue, 26 Sep 2017 21:16:54 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <91b2d843-1c11-25ec-30ba-ad02b3aefdf8@physik.fu-berlin.de>
Date: Tue, 26 Sep 2017 21:16:54 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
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
X-List-Received-Date: Tue, 26 Sep 2017 19:17:09 -0000

Hi Frank!

On 09/26/2017 08:57 PM, Frank Scheiner wrote:
> Sorry, I'm a little occupied recently, but I was successful in installing and
> using Grub to boot my Xserve G4 on Debian Sid this weekend. Haven't tried on other
> G3 or G4 Power Macs yet, though.

Please try to perform some more testing. I'm especially interested in tests
on 32-bit hardware to make sure we don't break anything there.

> I'll describe details maybe later this week. In short, it works similar in general
> to what I described for the Power Mac G5 (11,2). On the Xserve G4 I used it
> without separate partition for `/boot` without an issue (the partition for
> `/` was formatted with EXT4 during the original Wheezy installation on this machine).

Ok. This basically needs to be performed by the grub-installer package in debian-installer.

> It cost me some time to find out what was the correct setting to activate the serial
> console. By default Grub uses a glass console, even if there is no graphics
> card installed. But this is usually not an issue for the workstations.

We had a similar discussion regarding this on SPARC as most SPARC machines
these days are pure servers without a video display. So, they have to be
configured to use a GRUB serial console. But it's not that difficult and
something we could add to the default configuration when installing on
these targets, possibly controlled by a command line option to debian-installer.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

