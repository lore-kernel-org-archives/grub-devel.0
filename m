Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtNAN-0000tr-Cl
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2008 09:57:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtNAL-0000qy-3R
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:57:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtNAJ-0000o3-F6
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:57:24 -0400
Received: from [199.232.76.173] (port=54850 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtNAJ-0000ni-7y
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:57:23 -0400
Received: from igw3.br.ibm.com ([32.104.18.26]:52068)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1KtNAJ-0003AT-1A
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:57:23 -0400
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw3.br.ibm.com (Postfix) with ESMTP id 7D20139022C
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 11:56:27 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	m9ODuvsg2474094
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 10:56:57 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	m9ODvDj8017044
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 11:57:13 -0200
Received: from [9.18.200.108] ([9.18.200.108])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	m9ODv7b5016878
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 11:57:08 -0200
From: Manoel <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <001f01c935d9$b7095fb0$251c1f10$@com>
References: <002a01c9343a$241456b0$6c3d0410$@com>
	<1224675082.4106.0.camel@fz.local>
	<001f01c935d9$b7095fb0$251c1f10$@com>
Content-Type: text/plain; charset=utf-8
Date: Fri, 24 Oct 2008 11:57:15 -0200
Message-Id: <1224856636.7358.20.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Subject: Re: svn timed out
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
X-List-Received-Date: Fri, 24 Oct 2008 13:57:25 -0000


You should use this
svn co svn://svn.sv.gnu.org/grub/trunk/grub2=20


On Fri, 2008-10-24 at 14:09 +0100, Jos=C3=A9 Campos wrote:
> Hello,
>=20
> When i try to trunk svn version off grub2 I receive the following messa=
ge like bellow:
>=20
> ####
>=20
> [root@Apolo ~]# svn co svn://svn.savannah.gnu.org/grub/trunk/grub2
> svn: Can't connect to host 'svn.savannah.gnu.org': Connection timed out
>=20
> ####
>=20
> Can you help me.
>=20
> Thanks
>=20
> -----Mensagem original-----
> De: grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org [mailto:grub-devel=
-bounces+jjscampos=3Dgmail.com@gnu.org] Em nome de Felix Zielcke
> Enviada: quarta-feira, 22 de Outubro de 2008 12:31
> Para: The development of GRUB 2
> Assunto: Re: grub2 background_image difficulty
>=20
> Am Mittwoch, den 22.10.2008, 12:34 +0100 schrieb Jos=C3=A9 Campos:
> > I have both windows and linux(fedora core8) installed on.
> >=20
> >=20
> > I have also installed grub2(v1.96, source compiled by me) as the boot
> > loader.
>=20
> Hello,
>=20
> Don't use the 1.96 release from february but trunk SVN version.
> There were many bugfixes since then and I think even in the png module
> something was fixed in the last months.
>=20
--=20
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



