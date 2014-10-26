Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XiVhQ-0007wy-CE
	for mharc-grub-devel@gnu.org; Sun, 26 Oct 2014 17:50:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiVhH-0007tQ-A9
	for grub-devel@gnu.org; Sun, 26 Oct 2014 17:50:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiVh9-0002Ja-H1
	for grub-devel@gnu.org; Sun, 26 Oct 2014 17:49:59 -0400
Received: from [50.115.112.57] (port=47482 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XiVh9-0002JW-An
	for grub-devel@gnu.org; Sun, 26 Oct 2014 17:49:51 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:49274
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XiVh3-001uV4-3i; Sun, 26 Oct 2014 15:49:45 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: GRUB booting Mac OS X (xnu)
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141026095305.6a6adea9@opensuse.site>
Date: Sun, 26 Oct 2014 15:49:43 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <A86CFE4B-B909-4C7F-A85B-A844C5844BC8@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
	<B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
	<20141026095305.6a6adea9@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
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
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 26 Oct 2014 21:50:06 -0000


On Oct 26, 2014, at 12:53 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> The error message on your screenshot does not look like coming from
> grub2. Also magic it displays is rather amusing
>=20
> bor@opensuse:~/src/grub> echo -e '\x73\x69\x68\x54'=20
> sihT

It looks like it's coming from the Apple bootloader, not GRUB, and you =
can also see screen artifacts in that photo. So some memory or graphics =
state doesn't seem right.

However, if I use grub command exit, OS X boots! And it does this using =
the identical boot.efi I'm using with chainloader.

>=20
> Could you test with earlier versions?

I tested with a GRUB2 2.00 versions from Fedora 19 and 20 and posted =
those, and it still fails but differently. I uploaded two new photos for =
each showing their different failure messages.

Also weirdly, the GRUB ls command doesn't list files and tab won't =
autocomplete; whereas chainloader does tab autocomplete and I'm able to =
navigate to the boot.efi file.

And I also note that Recovery HD (Apple Boot partition type GUID) =
contains two bootloaders:

/System/Library/CoreServices/boot.efi
/com.apple.recovery.boot/boot.efi

Their sha256sums are identical though.


Chris Murphy=

