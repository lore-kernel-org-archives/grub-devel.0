Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7Cg0-00075l-1F
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2008 12:35:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7Cfy-000757-CI
	for grub-devel@gnu.org; Mon, 01 Dec 2008 12:35:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7Cfw-00074o-OE
	for grub-devel@gnu.org; Mon, 01 Dec 2008 12:35:14 -0500
Received: from [199.232.76.173] (port=45533 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7Cfw-00074l-Lk
	for grub-devel@gnu.org; Mon, 01 Dec 2008 12:35:12 -0500
Received: from igw3.br.ibm.com ([32.104.18.26]:59768)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L7Cfv-00015E-RO
	for grub-devel@gnu.org; Mon, 01 Dec 2008 12:35:12 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw3.br.ibm.com (Postfix) with ESMTP id DA8B33901C9
	for <grub-devel@gnu.org>; Mon,  1 Dec 2008 15:32:06 -0200 (BRDT)
Received: from d24av02.br.ibm.com (d24av02.br.ibm.com [9.18.232.47])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mB1IYap82252850
	for <grub-devel@gnu.org>; Mon, 1 Dec 2008 15:34:36 -0300
Received: from d24av02.br.ibm.com (loopback [127.0.0.1])
	by d24av02.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mB1HZ14d011478
	for <grub-devel@gnu.org>; Mon, 1 Dec 2008 15:35:01 -0200
Received: from [9.8.11.141] ([9.8.11.141])
	by d24av02.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mB1HZ0dd011406; Mon, 1 Dec 2008 15:35:01 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49341876.6070003@nic.fi>
References: <1228150293.7686.9.camel@manoel-laptop> <49341876.6070003@nic.fi>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 01 Dec 2008 15:34:55 -0200
Message-Id: <1228152895.7686.18.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Cc: Paulo de Rezende Pinatti <ppinatti@linux.vnet.ibm.com>,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Hollis Blanchard <hollisb@us.ibm.com>
Subject: Re: [PATCH] --build-id= none in newer ld versions PowerPC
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
X-List-Received-Date: Mon, 01 Dec 2008 17:35:14 -0000

On Mon, 2008-12-01 at 19:01 +0200, Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote=
:
> Manoel Rebelo Abranches wrote:
> > This patch add --build-id=3Dnone option to newer ld versions when lin=
king
> > kernel.elf.
> > This prevents grub-mkelfimage to behave wrongly.
>=20
>=20
> >  if test "x$grub_cv_prog_ld_build_id_none" =3D xyes; then
> >    MODULE_LDFLAGS=3D"$MODULE_LDFLAGS -Wl,--build-id=3Dnone"
> > +  PPC_BUILD_ID_FLAG=3D"-Wl,--build-id=3Dnone"
> >  fi
> >  ])
>=20
> How about changing that to KERNEL_LDFLAGS? Then one could use it for
> other purposes if needed?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


There is already kernel_elf_LDFLAGS but its used for other architectures
too.
--=20
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



