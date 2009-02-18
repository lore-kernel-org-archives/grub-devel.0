Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZjTo-0005wS-S2
	for mharc-grub-devel@gnu.org; Wed, 18 Feb 2009 05:16:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZjTn-0005wK-J7
	for grub-devel@gnu.org; Wed, 18 Feb 2009 05:16:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZjTl-0005vo-Fj
	for grub-devel@gnu.org; Wed, 18 Feb 2009 05:16:34 -0500
Received: from [199.232.76.173] (port=42889 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZjTl-0005vi-8B
	for grub-devel@gnu.org; Wed, 18 Feb 2009 05:16:33 -0500
Received: from mail4-relais-sop.national.inria.fr ([192.134.164.105]:17708)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <emmanuel.jeanvoine@inria.fr>)
	id 1LZjTk-0001RD-Jc
	for grub-devel@gnu.org; Wed, 18 Feb 2009 05:16:33 -0500
X-IronPort-AV: E=Sophos;i="4.38,228,1233529200"; d="scan'208";a="35362095"
Received: from tostaky.saclay.inria.fr (HELO tostaky) ([193.55.250.213])
	by mail4-relais-sop.national.inria.fr with ESMTP/TLS/DHE-RSA-AES256-SHA;
	18 Feb 2009 11:16:30 +0100
Date: Wed, 18 Feb 2009 11:16:30 +0100
From: Emmanuel Jeanvoine <emmanuel.jeanvoine@inria.fr>
To: grub-devel@gnu.org
Message-ID: <20090218111630.51ec5c76@tostaky>
In-Reply-To: <499BC35D.8040001@gmail.com>
References: <20090218083526.3fe62c0b@tostaky>
	<499BC35D.8040001@gmail.com>
Organization: INRIA
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.9; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Booting Xen dom0 with Grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Feb 2009 10:16:35 -0000

Do you mean: at the bootime or once the system is booted ?

Regards,
Emmanuel

Le Wed, 18 Feb 2009 09:14:21 +0100,
phcoder <phcoder@gmail.com> a =C3=A9crit :

> Hello. multiboot implementation of grub2 isn't complete yet. This is
> one possible reason. Can you supply us with the output of displaymem
> under grub1 and of lsmmap under grub2
> Regards
> Vladimir 'phcoder' Serbinenko
> Emmanuel Jeanvoine wrote:
> > Hi all,
> >=20
> > I try to boot a Xen dom0 with grub2 on a Lenny box and it doesn't
> > work. After a few seconds of booting, the following message
> > appears : "Panic on CPU0:
> >  Cannot access memory beyond end of bootstrap direct-map area"
> >=20
> > I tried with Grub-legacy and all works fine.
> >=20
> > Here is the grub.cfg entry:
> > menuentry "Xen 3.2-1-i386 / Debian GNU/Linux, kernel
> > 2.6.26-1-xen-686" { set root=3D(hd0,1)
> > 	  multiboot /boot/xen-3.2-1-i386.gz
> > 	  module /boot/vmlinuz-2.6.26-1-686 root=3D/dev/hda1 ro
> > console=3Dtty0
> > 	   module /boot/initrd.img-2.6.26-1-686
> > }
> >=20
> >=20
> > Do you have an idea ?
> >=20
> > Thanks,
> >=20
> > Emmanuel Jeanvoine.
> >=20
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Emmanuel Jeanvoine

INRIA centre de recherche Saclay - =C3=8Ele-de-France
Parc Club Orsay Universit=C3=A9
4, rue Jacques Monod - B=C3=A2timent H
91893 ORSAY Cedex=20
Tel : +33 1 74 85 42 44
Fax : +33 1 60 19 65 52


