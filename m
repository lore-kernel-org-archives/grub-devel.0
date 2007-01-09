Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H46PK-0005D8-Ka
	for mharc-grub-devel@gnu.org; Mon, 08 Jan 2007 21:08:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H46PI-0005CH-KY
	for grub-devel@gnu.org; Mon, 08 Jan 2007 21:08:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H46PH-0005Bp-TJ
	for grub-devel@gnu.org; Mon, 08 Jan 2007 21:08:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1H46PG-0005BG-Gx; Mon, 08 Jan 2007 21:08:06 -0500
Received: from [147.210.8.143] (helo=iona.labri.fr)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52)
	id 1H46PF-00051a-T0; Mon, 08 Jan 2007 21:08:06 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by iona.labri.fr (Postfix) with ESMTP id 67E6E101763;
	Tue,  9 Jan 2007 03:08:04 +0100 (CET)
X-Virus-Scanned: amavisd-new at labri.fr
Received: from iona.labri.fr ([127.0.0.1])
	by localhost (iona.labri.fr [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id CKOKecvDuGwo; Tue,  9 Jan 2007 03:08:02 +0100 (CET)
Received: from bouh.famille.thibault.fr (d83-177-225-44.cust.tele2.fr
	[83.177.225.44]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by iona.labri.fr (Postfix) with ESMTP id 70B73101769;
	Tue,  9 Jan 2007 03:08:02 +0100 (CET)
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.63)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1H46P8-0003d9-Qs; Tue, 09 Jan 2007 03:07:59 +0100
Date: Tue, 9 Jan 2007 03:07:58 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070109020758.GR7562@bouh.residence.ens-lyon.fr>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>,
	bug-hurd@gnu.org, Ognyan Kulev <ogi@fmi.uni-sofia.bg>,
	Eldon Koyle <esk@cc.usu.edu>,
	Arun Prasannan <csuead@warwickcompsoc.co.uk>,
	"&#317; ubom??r Kundr??k" <lkundrak@skosi.org>,
	Andrew Yates <andrew@andrewyates.net>
References: <20070103145533.GA7508@bouh.residence.ens-lyon.fr>
	<45A293E0.1060306@blenke.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <45A293E0.1060306@blenke.com>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
Cc: bug-hurd@gnu.org, Ognyan Kulev <ogi@fmi.uni-sofia.bg>, Eldon Koyle
	<esk@cc.usu.edu>, Arun Prasannan <csuead@warwickcompsoc.co.uk>, "&#317;
	ubom??r Kundr??k" <lkundrak@skosi.org>, Andrew Yates
	<andrew@andrewyates.net>
Subject: Re: Xen vs. GRUB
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
X-List-Received-Date: Tue, 09 Jan 2007 02:08:09 -0000

Hi,

Ian C. Blenke, le Mon 08 Jan 2007 13:56:32 -0500, a =E9crit :
> Xen PV domUs can boot from "pygrub". This is the method used by JailTim=
e=20
> and rPath to encapsulate kernels and initrd inside the disk images.
>=20
> So there is already such a "port". Just specify a bootloader in your xe=
n=20
> config:
>=20
>    bootloader=3D"/usr/lib/xen/bin/pygrub"
>=20
> and it's easy enough to override the config file with your own boot ent=
ry:
>=20
>    bootentry=3D"hda1:/boot/vmlinuz-xen,/boot/initrd-xen"

Mmm, how does the domU kernel get the store/console MFN/port and such
info that is usually in the xen boot_info structure?

Samuel


