Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egoqT-0007eu-1M
	for mharc-grub-devel@gnu.org; Wed, 31 Jan 2018 04:38:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56651)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egoqN-0007an-LE
	for grub-devel@gnu.org; Wed, 31 Jan 2018 04:38:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egoqJ-0000fF-ML
	for grub-devel@gnu.org; Wed, 31 Jan 2018 04:38:15 -0500
Received: from relay5-d.mail.gandi.net ([2001:4b98:c:538::197]:34347)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1egoqJ-0000eU-FH
	for grub-devel@gnu.org; Wed, 31 Jan 2018 04:38:11 -0500
X-Originating-IP: 90.85.188.1
Received: from [10.0.2.15] (unknown [90.85.188.1])
	(Authenticated sender: michel@bouissou.net)
	by relay5-d.mail.gandi.net (Postfix) with ESMTPSA id EF60741C090;
	Wed, 31 Jan 2018 10:38:08 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <20180130180025.GB11729@router-fw-old.local.net-space.pl>
	<29547785772298108721@scdbackup.webframe.org>
From: Michel Bouissou <michel@bouissou.net>
Cc: Daniel Kiper <dkiper@net-space.pl>
Message-ID: <0036d2c3-10a3-578e-ec23-cb9d0cd5796d@bouissou.net>
Date: Wed, 31 Jan 2018 10:38:03 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <29547785772298108721@scdbackup.webframe.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Language: fr-FR
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4b98:c:538::197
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
X-List-Received-Date: Wed, 31 Jan 2018 09:38:19 -0000

Hello,

Le 30/01/2018 =C3=A0 20:15, Thomas Schmitt a =C3=A9crit=C2=A0:
> It also does not work when booting the ISO images which shall install
> the systems.
> E.g. debian-9.3.0-amd64-netinst.iso :
Yes. AFAIR I had tested all the latest (in december) standard
installation media for at least :
- Manjaro Cinnamon x64 (created either with dd or unetbootin)
- Mint Cinnamon x64 (created either with dd or unetbootin)
- Ubuntu 17.10
- Debian live
- Parted Magic (created with dd)
(and maybe a few more, see my first mails...)

- Manjaro Cinnamon after it being "normally" installed on a USB key
instead of an HD on another machine - and tested working.

None of them booted, all showed the same behaviour :
- The machine's UEFI BIOS displays the USB Key as =C2=AB Windows bootload=
er =C2=BB
(and the true on-HD Windows bootloader bears the same label)
- Selecting is causes the screen to go black with a cursor on the top
left and nothing else ever happens.

Now what works :
- rEFInd USB key (made with dd)
- Knoppix USB key (made with dd from DVD image)
- Tails USB key (both made with dd or from the Tails installer)
- Manjaro install key created with unetbootin THEN manually doctored to
remove grub and install syslinux instead.

- Plus the grub test keys you asked me to create and test in your
previous mails.

Interestingly, for "working" keys, the machines UEFI=C2=A0 displays the U=
SB
key brand / model instead of =C2=AB Windows bootloader =C2=BB

Even more interesting, keys that do NOT work do not work either when
chained to from rEFInd (inserting both keys, booting on rEFInd then
chaining to the other key), with the same symptoms - where keys that
work, also work when performing the same test.

As I side note I'm currently packing for a trip to India and will be
unable to perform any further tests from next week to the end of
february (and will have very little time left for doing so before leaving=
)

Have a nice day :)

=E0=A5=90

--=20
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C



