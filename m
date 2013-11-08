Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Veb5g-0006bb-5q
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2013 20:42:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1Veb5Y-0006aO-Uf
	for grub-devel@gnu.org; Thu, 07 Nov 2013 20:42:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1Veb5U-0000J4-KL
	for grub-devel@gnu.org; Thu, 07 Nov 2013 20:42:20 -0500
Received: from soto.provo.novell.com ([137.65.250.214]:43594)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1Veb5U-0000Go-8Y
	for grub-devel@gnu.org; Thu, 07 Nov 2013 20:42:16 -0500
Received: from INET-RELAY2-MTA by soto.provo.novell.com
	with Novell_GroupWise; Thu, 07 Nov 2013 18:42:13 -0700
Message-Id: <527CDC22020000300003662A@soto.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Thu, 07 Nov 2013 18:42:10 -0700
From: "Bamvor Jian Zhang" <bjzhang@suse.com>
To: <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
	<527B6FED0200003000071F7B@soto.provo.novell.com>
	<1383819345.26213.147.camel@kazak.uk.xensource.com>
In-Reply-To: <1383819345.26213.147.camel@kazak.uk.xensource.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 137.65.250.214
Cc: phcoder@gmail.com, xen-devel@lists.xen.org, grub-devel@gnu.org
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
X-List-Received-Date: Fri, 08 Nov 2013 01:42:26 -0000

> >>> Ian Campbell 2013-11-7 23:20 >>>
> On Wed, 2013-11-06 at 19:48 -0700, Bamvor Jian Zhang wrote:
> > >>>Ian Campbell wrote:=20
> > > On Wed, 2013-11-06 at 14:00 +0100, Vladimir =27=CF=86-coder/phcoder=
=27 Serbinenko=20
> > > wrote:=20
> > > > Hello, all. I=27ve ported grub2 to x86_64-xen and i386-xen (PAE =
only). How=20
> > > > big is the difference between ARM and i386 when seen as pv =
guest?=20
> > >=20
> > > Very. Xen on ARM uses hardware functionality for second stage =
paging, so=20
> > > there is far less porting to do.=20
> > >=20
> > > > I have an ARM here but it=27s a raspberry pi, so no support for =
xen. Are=20
> > > there=20
> > > > machines for under =24100 on which xen runs?=20
> > >=20
> > > The current platforms are listed on=20
> > > http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions. The =
one=20
> > > which is sub =24100 is the Allwinner sunxi based stuff. The native =
Linux=20
> > > support is community driven by the linux-sunxi.org folks and is=20
> > > progressing nicely.=20
> > >=20
> > > I=27ve got a cubieboard2 (A20 based, <=24100) which is a promising =
platform.
> > How about cubietruck? 2G memory plus 1G network is better than cb2. it =
is
> > about 90=24.
>=20
> Ah yes, I forgot about the truck.=20
>=20
> I suppose from Vladimir=27s point of view it would be rather new and
> therefore require more work on the basics to get it going to the point
> of doing grub development on it.
>=20
> > > I=27ve mostly been trying to get (native) SATA going, so my Xen
> > > experiments are a bit lightweight, but it does boot. Bamvor has =
reported
> > > success with using the MMC and documented it on the wiki. I think =
he=27s
> > > using an A31 based STB of some sort.
> > i use the NFS as root not the MMC, and the usb storage should work but =
no
> > lucky for me. i test these on A20 STB(mele A100 Dual, only 40=24=21=21)=

> > successful.
>=20
> Ah, I thought for some reason you had an A31 based thing?
yes, i had A31 STB. but the sd socket is broken, usb fel is not work.=20
i would try boot from internal flash in future.
there are lots of guys work on A20, it seems a better choice to do what =
I=20
want.


>=20
> Ian.
>=20
>=20
>=20
> _______________________________________________
> Xen-devel mailing list
> Xen-devel=40lists.xen.org
> http://lists.xen.org/xen-devel
>=20






