Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgawT-0008OD-Tt
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 08:57:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41843)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1VgawL-0008NQ-IK
	for grub-devel@gnu.org; Wed, 13 Nov 2013 08:57:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1VgawD-0002jV-LN
	for grub-devel@gnu.org; Wed, 13 Nov 2013 08:57:05 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:37134)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1VgawD-0002jD-E7
	for grub-devel@gnu.org; Wed, 13 Nov 2013 08:56:57 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by userp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id rADDur4f016407
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 13 Nov 2013 13:56:54 GMT
Received: from aserz7022.oracle.com (aserz7022.oracle.com [141.146.126.231])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	rADDuqUT008552
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Wed, 13 Nov 2013 13:56:53 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	rADDuqjb025743; Wed, 13 Nov 2013 13:56:52 GMT
Received: from phenom.dumpdata.com (/50.195.21.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 13 Nov 2013 05:56:51 -0800
Received: by phenom.dumpdata.com (Postfix, from userid 1000)
	id E2C571BF4A4; Wed, 13 Nov 2013 08:56:50 -0500 (EST)
Date: Wed, 13 Nov 2013 08:56:50 -0500
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: [PATCH] remove dependency on /boot/config-* in grub.d/20_linux_xen
Message-ID: <20131113135650.GA2647@phenom.dumpdata.com>
References: <20130715180006.GA2433@phenom.dumpdata.com>
	<527FEF3D.1050906@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <527FEF3D.1050906@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com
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
X-List-Received-Date: Wed, 13 Nov 2013 13:57:12 -0000

On Sun, Nov 10, 2013 at 09:40:29PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 15.07.2013 20:00, Konrad Rzeszutek Wilk wrote:
> > Hey,
> >=20
> > There is a discussion on the linux-kernel mailing list in which the
> > Linus states that "if you depend on any config file, you're broken
> > by definition" (https://lkml.org/lkml/2013/7/15/368).
> >=20
> Please try my grub_file branch:
> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/grub_file
> It should do what you want.
>=20

Oddly I get this after I installed it.

/sbin/grub-probe: error: failed to get canonical path of `'.

And I kind of fixed it by removing the 'set -e' at the start
of the file.

After that, and with me removing the /boot/config-3.12.0 file
it generates an proper entry in grub.cfg for the Xen payload!
Yeey!

The other thing I saw was that the 'root' option for Linux
ended up being 'root=3D' instead of the 'root=3DUUID=3Dblabla'.

See here:

if [ x"$grub_platform" !=3D xxen \(  x"$grub_cpu" =3D xi386 -o x"$grub_cp=
u" =3D xx86_64 -o x"$grub_platform" =3D x \) ]; then
menuentry 'Fedora GNU/Linux, with Xen hypervisor' --class fedora --class =
gnu-linux --class gnu --class os --class xen $menuentry_id_option 'xen-gn=
ulinux-simple-' {
	insmod part_msdos=20
	insmod ext2
	set root=3D'hd0,msdos1'
	if [ x$feature_platform_search_hint =3D xy ]; then
	  search --no-floppy --fs-uuid --set=3Droot --hint-bios=3Dhd0,msdos1 --h=
int-efi=3Dhd0,msdos1 --hint-baremetal=3Dahci0,msdos1  760e0266-1a60-4621-=
b332-0788cf687e33
	else
	  search --no-floppy --fs-uuid --set=3Droot 760e0266-1a60-4621-b332-0788=
cf687e33
	fi
	echo	'Loading Xen xen ...'
        if [ "$grub_platform" =3D "pc" -o "$grub_platform" =3D "" ]; then
            xen_rm_opts=3D
        else
            xen_rm_opts=3D"no-real-mode edd=3Doff"
        fi
	multiboot	/xen.gz placeholder guest_loglvl=3Dall com1=3D115200,8n1 conso=
le=3Dcom1,vga loglvl=3Dall iommu=3Dno-amd-iommu-perdev-intremap,verbose,d=
ebug,no-intremap  ${xen_rm_opts}
	echo	'Loading Linux 3.12.0 ...'
	module	/vmlinuz-3.12.0 placeholder root=3D ro rd.md=3D0 rd.lvm=3D0 rd.dm=
=3D0 rd.luks=3D0  loglevel=3D8 radeon.modeset=3D0 xen-pciback.hide=3D(05:=
00.*) console=3Dhvc0=20
	echo	'Loading initial ramdisk ...'
	module	/initramfs-3.12.0.img
}

