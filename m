Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NwgSj-00065W-BB
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2010 14:46:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NwgSg-000652-UN
	for grub-devel@gnu.org; Tue, 30 Mar 2010 14:46:51 -0400
Received: from [140.186.70.92] (port=56936 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwgSf-00064d-JN
	for grub-devel@gnu.org; Tue, 30 Mar 2010 14:46:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <trustlix@linux.vnet.ibm.com>) id 1NwgSd-0000S3-Ry
	for grub-devel@gnu.org; Tue, 30 Mar 2010 14:46:49 -0400
Received: from e24smtp03.br.ibm.com ([32.104.18.24]:52160)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <trustlix@linux.vnet.ibm.com>) id 1NwgSd-0000Rg-Fg
	for grub-devel@gnu.org; Tue, 30 Mar 2010 14:46:47 -0400
Received: from mailhub1.br.ibm.com (mailhub1.br.ibm.com [9.18.232.109])
	by e24smtp03.br.ibm.com (8.14.3/8.13.1) with ESMTP id o2UIeK8M004887
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 15:40:20 -0300
Received: from d24av05.br.ibm.com (d24av05.br.ibm.com [9.18.232.44])
	by mailhub1.br.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	o2UIo2oQ618914
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 15:50:02 -0300
Received: from d24av05.br.ibm.com (loopback [127.0.0.1])
	by d24av05.br.ibm.com (8.14.3/8.13.1/NCO v10.0 AVout) with ESMTP id
	o2UIkgh6014542
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 15:46:42 -0300
Received: from trstlx.localnet ([9.78.145.21])
	by d24av05.br.ibm.com (8.14.3/8.13.1/NCO v10.0 AVin) with ESMTP id
	o2UIkfcS014531
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 15:46:42 -0300
From: Alex Zanetti de Lima <trustlix@linux.vnet.ibm.com>
Organization: IBM
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Tue, 30 Mar 2010 15:46:30 -0300
User-Agent: KMail/1.12.4 (Linux/2.6.29-gentoo-r5.trtlx; KDE/4.3.4; i686; ; )
References: <4BB0FB37.2060906@gmail.com>
	<a5d587fb1003300731g3f8ad93asb3516c8cf5517af2@mail.gmail.com>
	<4BB23431.3000007@gmail.com>
In-Reply-To: <4BB23431.3000007@gmail.com>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-Id: <201003301546.30857.trustlix@linux.vnet.ibm.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: GRUB and Google Summer of Code
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Mar 2010 18:46:51 -0000

On Tue 30 Mar 2010 (14:26) Vladimir '=CF=86-coder/phcoder' Serbinenko said=
=20
> Michal Suchanek wrote:
> > 2010/3/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
> >> -Some other hardware which may contain something bootable. We will
> >> probably have a network subsystem contributed by IBM before Summer so
> >
> > Is there some more information about this network  subsystem available?
>=20
> No, I don't know more details myself except that I provided few
> skeletons for it. When IBM is ready we'll  hear from them. Until
> thentrying to push would only have negative results

Hi, I'm one of the guys working with grub2 at IBM. That's my first mail to =
the=20
list :)

The default bootloader for PPC machines is still Yaboot (at least on RHEL a=
nd=20
SLES), and our main goal here at IBM is to contribute code to grub2 to make=
 it=20
Yaboot's replacement for PPC systems (specifically IBM POWER5, POWER6 and P=
OWER7=20
machines).

The most important feature that we were lacking in grub2, from a PPC=20
perspective, was netboot. We ported bootp/tftp support from yaboot to grub2=
, but=20
the implementation was PPC specific, relying upon OFW's obp-tftp package to=
=20
handle all network communication.

We discussed that with Vladimir, who pointed out the following drawbacks:
1) Current implementation was BOOTP/TFTP only. No support for other protoco=
ls.
2) Almost no shared code between architectures.
3) 100% dependent on OFW.

We are now working on a network infrastructure that could be shared by all=
=20
platforms, including protocols, device drivers, etc. Gpxe project is a good=
=20
start point, and most of things are being developed based on it.

Chances are that we'll have something working on x86 soon, and then we'll s=
tart=20
adding support for PPC (access to PCI bus via OFW, VIO, device drivers for =
some=20
very specific cards like ehea, etc).

So far Manoel Abranches is the only person (part-time) actually developing =
code=20
and he's doing that based on the skeletons created by Vladimir (am still ge=
tting=20
some approvals from IBM legal to contribute code...).

Cheers,
=2D-
Alex Zanetti de Lima (trustlix)

>=20
> > This sounds interesting.
>=20
> Yes, it does
>=20
> > Thanks
> >
> > Michal
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>=20


