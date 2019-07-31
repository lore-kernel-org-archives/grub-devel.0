Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hsq4v-0001h5-Lj
	for mharc-grub-devel@gnu.org; Wed, 31 Jul 2019 10:59:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49146)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1hsq4t-0001gw-GZ
 for grub-devel@gnu.org; Wed, 31 Jul 2019 10:59:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1hsq4r-000455-Ud
 for grub-devel@gnu.org; Wed, 31 Jul 2019 10:59:43 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:53163)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1hsq4r-00043p-Qr
 for grub-devel@gnu.org; Wed, 31 Jul 2019 10:59:41 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id ADB1A460FBA; Wed, 31 Jul 2019 10:59:39 -0400 (EDT)
Date: Wed, 31 Jul 2019 10:59:39 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Can the grub2.02 improve the limit of initrd size in 64-bit
 system?
Message-ID: <20190731145939.ppxoyjlu7kk6jfhv@csclub.uwaterloo.ca>
References: <4cad5943.5a92.16c40c9326f.Coremail.zhang_uestc1@163.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4cad5943.5a92.16c40c9326f.Coremail.zhang_uestc1@163.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Jul 2019 14:59:44 -0000

On Tue, Jul 30, 2019 at 10:50:23AM +0800, =E7=94=B5=E5=AD=90=E7=A7=91=E6=8A=
=80=E5=A4=A7=E5=AD=A6-=E5=BC=A0=E6=97=AD=E9=9C=9E wrote:
> Hi All,
>=20
> environment : X86-64 , kernel 3.16.0(64-bit support),grub2.02
>=20
> I compile the grub2.02 by default. And the grub boots the linux kernel =
with 32-bit boot protocol.(Documents/X86/boot.txt)
>=20
> I want to use the initrd as big as possible, but it is limited as follo=
ws.
>=20
> But when I make a image-initrd that size is 1.75G(no compression), the =
grub can boot linux normal .
>=20
> It seems good for initrd size between 0x37feffff-0x3fffffff.But the gru=
b seems it is against that.
>=20
> So I have some questions:
>=20
> 1=E3=80=81Why it is necessary to make sure that ADDR_MAX does not excee=
d 0x3fffffff ? Has it a relationship about the 32-bit kernel?
>=20
> 2=E3=80=81Can I  set addr_max=3D0x3fFFFFFF when (grub_le_to_cpu16 (linu=
x_params.version) >=3D 0x0203?
>=20
> include/grub/i386/linux.h
>=20
> #define GRUB_LINUX_INITRD_MAX_ADDRESS   0x37FFFFFF

Interesting that on arm the address offset is allowed to be 32GB on 64bit
arm.  x86 does not appear to have any special handling for 64 bit yet.

So 32 bit arm requires kernel + initrd less than 512MB, 64 bit
arm requires kernel + inirrd less than 32GB.  If I read the code
correctly, booting x86 in efi mode the max initrd file allocation is 1GB
(0x3fffffff).  Seems the code is shared for 32 and 64 bit EFI and doesn't
allow anything more on 64 bit than 32 bit.  Of course no normal system
would ever need more so no point implementing it.

A 1GB ramdisk would be plenty to start a system that could then load more
ramdisks if it really wanted to.  Could any sensible use case exist for
loading an initrd that large?

--=20
Len Sorensen

