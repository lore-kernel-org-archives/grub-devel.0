Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMy2E-0008EG-MZ
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 11:28:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44270)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMy2C-0008Dt-1u
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:28:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMy28-0006XF-PI
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:28:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40236)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gMy28-0006Oy-DG
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:28:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45228 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1879862AbeKNQ2h convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 14 Nov 2018 17:28:37 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 14 Nov 2018 17:28:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Christopher Lucas <christopher.lucas@rz.uni-freiburg.de>
Cc: grub-devel@gnu.org
Subject: Re: Network boot
Message-ID: <20181114162834.66lxzierdyv2dzpx@tomti.i.net-space.pl>
References: <8e87aaf2-6850-5320-e731-8580c3b0bed4@rz.uni-freiburg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <8e87aaf2-6850-5320-e731-8580c3b0bed4@rz.uni-freiburg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 14 Nov 2018 16:28:56 -0000

Hi Christopher,

Sorry for late reply but I am busy.

On Fri, Nov 02, 2018 at 12:32:09PM +0100, Christopher Lucas wrote:
> Hello,
>
> I've recently bought a 32-bit EFI Windows Tablet with 64-bit CPU. It =
doesn't
> have any Ethernet port so I'm using a USB-Ethernet adapter (rtl8153 c=
hipset
> works with IPXE). I've successfully installed Ubuntu 18.04 64-bit via
> bootia32.efi on it and it works perfectly fine. Using GRUB2 (32-bit) =
allowed
> me to also install Arch Linux 2018.10.01 64-bit (just a test). I adde=
d an
> menu entry via a custom file in /etc/grub.d.
>
> So as internet was saying, GRUB2 is capable of cross-archicture. Now,=
 I
> would like to network boot with GRUB2. The complex part of this, agai=
n, is
> booting a 64-bit image via 32-bit GRUB2. The server side is all setup=
 and
> working (because it's already in production and used consistently for
> network booting).
>
> No luck so far, I've been able, from my 32-bit EFI, to connect to my =
server
> using a 32-bit .efi file by compiling ipxe github project in 32-bit b=
ut
> could not load the kernel (Normal because I'm in 32-bit).
>
> CODE :
>
> menuentry "IPXE 32-bit"{
>
> =A0=A0=A0 chainloader i386.efi =3D> made with make bin-i386-efi/ncm--=
ecm.efi
>
> }
>
> From GRUB2 (32-bit), I've tried to load a 64-bit .efi file but I get =
a
> error: unknown error (assume that it's because of architecture).
>
> CODE :
>
> menuentry "IPXE 32-bit"{
>
> =A0=A0=A0 chainloader am64.efi =3D> made with make bin-x86_64-efi/ncm=
--ecm.efi
>
> }
>
> I've also used netboot.xyz but no luck there either. (relaunches EFI =
or
> freezes)
>
> So I come to you! Is there a way with a 32-bit GRUB2 to load a 64-bit=
 image
> that is located on my server? Help would be much appreciated. Hope I =
was
> clear enough.

Sorry, you cannot execute UEFI 32-bit PE binary on 64-bit UEFI platform=
 and
vice versa. And this is not related to GRUB2 itself. It is general rule=
=2E

Daniel

