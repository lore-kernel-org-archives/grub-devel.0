Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YFkkn-0002i7-9C
	for mharc-grub-devel@gnu.org; Mon, 26 Jan 2015 09:35:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54385)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1YFkki-0002hJ-6B
	for grub-devel@gnu.org; Mon, 26 Jan 2015 09:35:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1YFkke-0007BN-W5
	for grub-devel@gnu.org; Mon, 26 Jan 2015 09:34:56 -0500
Received: from smtp.citrix.com ([66.165.176.89]:47203)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1YFkke-0007BC-QO
	for grub-devel@gnu.org; Mon, 26 Jan 2015 09:34:52 -0500
X-IronPort-AV: E=Sophos;i="5.09,469,1418083200"; d="scan'208";a="220595002"
Received: from ukmail1.uk.xensource.com (10.80.16.128) by smtprelay.citrix.com
	(10.13.107.79) with Microsoft SMTP Server id 14.3.210.2;
	Mon, 26 Jan 2015 09:34:51 -0500
Received: from kaball.uk.xensource.com ([10.80.2.59])	by
	ukmail1.uk.xensource.com with esmtp (Exim 4.69)	(envelope-from
	<stefano.stabellini@eu.citrix.com>)	id 1YFkkd-00063X-1Q;
	Mon, 26 Jan 2015 14:34:51 +0000
Date: Mon, 26 Jan 2015 14:34:33 +0000
From: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
X-X-Sender: sstabellini@kaball.uk.xensource.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/5]arm64: Add multiboot support (via fdt) for Xen boot
In-Reply-To: <CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
Message-ID: <alpine.DEB.2.02.1501261434290.13428@kaball.uk.xensource.com>
References: <54931519.50905@linaro.org> <1420735118.19787.111.camel@citrix.com>
	<CADyBb7v9kyHJEGo_FMYdcaVG2i0-y-HbdHeQi+-XcSOpTZGSYQ@mail.gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="1342847746-2079495503-1422282636=:13428"
Content-ID: <alpine.DEB.2.02.1501261431110.13428@kaball.uk.xensource.com>
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>,
	Roy Franz <roy.franz@linaro.org>,
	linaro-uefi <linaro-uefi@lists.linaro.org>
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
X-List-Received-Date: Mon, 26 Jan 2015 14:35:00 -0000

--1342847746-2079495503-1422282636=:13428
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: QUOTED-PRINTABLE
Content-ID: <alpine.DEB.2.02.1501261431111.13428@kaball.uk.xensource.com>

Ping?

I think it would be great to have multiboot support in grub.
As a matter of fact without it grub cannot load xen on arm.


On Wed, 21 Jan 2015, Fu Wei wrote:
> Hi=C2=A0everybody,
> any suggestion for my patchset?
> if these patches look fine, can they be merged?
>=20
> Any feedback is welcome! :-)
> Great thanks !
>=20
> On 9 January 2015 at 00:38, Ian Campbell <Ian.Campbell@citrix.com> wrote:
>       On Fri, 2014-12-19 at 01:55 +0800, Fu Wei wrote:
>       > Signed-off-by: Fu Wei <fu.wei@linaro.org>
>       > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
>=20
>       I've tested the code at
>       git://git.linaro.org/people/fu.wei/grub.git#multiboot_xen_support_u=
pstream_v4.0
>       which I believe is the same as this posting on an AMD Seattle syste=
m
>       with a 40_custom containing:
>=20
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry 'Baremetal' {
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part=
_msdos
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod ext2
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set root=3D=
'hd0,msdos2'
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no=
-floppy --fs-uuid --set=3Droot d4178d5c-96a8-46ee-a304-0d87baa545cd
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux /boot=
/vmlinuz console=3DttyAMA0,115200n8 earlycon=3Dpl011,0xe1010000 root=3D/dev=
/sda2 rootwait
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry 'Xen' {
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part=
_msdos
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod ext2
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set root=3D=
'hd0,msdos2'
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 search --no=
-floppy --fs-uuid --set=3Droot d4178d5c-96a8-46ee-a304-0d87baa545cd
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 multiboot /=
boot/xen no-bootscrub console=3Ddtuart conswitch=3Dx dtuart=3D/smb/serial@e=
1010000 noreboot
>       sync_console dom0_mem=3D256M dom0_max_vcpus=3D1
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 module /boo=
t/vmlinuz-xen console=3Dhvc0 earlycon=3Dpl011,0xe1010000 root=3D/dev/sda2 r=
ootwait
>       =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>=20
>       (my system is too confused for 10_linux or 20_linux_xen right now, =
but I
>       believe this is representative of what they would emit)
>=20
>       The result was that I could boot both Baremetal and Xen via grub. S=
o:
>=20
>       Tested-by: Ian Campbell <ian.campbell@citrix.com>
>=20
>       I've not looked at the code (although I did review several older
>       iterations), would it be useful to the grub maintainers for me to d=
o so?
>=20
>       Ian.
>=20
>=20
>=20
>=20
> --
> Best regards,
>=20
> Fu Wei
> Software Engineer
> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> Ph: +86 21 61221326(direct)
> Ph: +86 186 2020 4684 (mobile)
> Room 1512, Regus One Corporate Avenue,Level 15,
> One Corporate Avenue,222 Hubin Road,Huangpu District,
> Shanghai,China 200021=C2=A0
>=20
>=20
--1342847746-2079495503-1422282636=:13428--

