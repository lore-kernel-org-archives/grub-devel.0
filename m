Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HUmU1-0001Jc-9S
	for mharc-grub-devel@gnu.org; Fri, 23 Mar 2007 12:19:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HUmTz-0001Ir-DI
	for grub-devel@gnu.org; Fri, 23 Mar 2007 12:19:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HUmTv-0001Gm-Jg
	for grub-devel@gnu.org; Fri, 23 Mar 2007 12:19:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HUmTv-0001Gj-E9
	for grub-devel@gnu.org; Fri, 23 Mar 2007 11:19:11 -0500
Received: from 263.net.cn ([211.150.96.21] helo=smtp.263.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <colyli@263.net>) id 1HUmRz-0003hj-5S
	for grub-devel@gnu.org; Fri, 23 Mar 2007 12:17:11 -0400
Received: from smtp.263.net (unknown [127.0.0.1])
	by smtp.263.net (Postfix) with ESMTP id 9BCF6210026;
	Sat, 24 Mar 2007 00:16:57 +0800 (CST)
X-KSVirus-check: 0
X-ABS-CHECKED: 1
Received: from [192.168.0.100] (unknown [127.0.0.1])
	by smtp.263.net (Postfix) with ESMTP id 65A7515DF3C;
	Sat, 24 Mar 2007 00:16:57 +0800 (CST)
X-SENDER-IP: 221.222.207.122
X-LOGIN-NAME: colyli
Received: from [192.168.0.100] (unknown [221.222.207.122])
	by smtp.263.net (Postfix) whith ESMTP id 50706SVM4D;
	Sat, 24 Mar 2007 00:16:57 +0800 (CST)
From: colyli <colyli@263.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 24 Mar 2007 00:22:38 +0800
Message-Id: <1174666959.14781.4.camel@colyT43.site>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Linux 2.4-2.6
Cc: cquark@gmail.com
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Fri, 23 Mar 2007 16:19:15 -0000

Chen:

In grub command line, you can edit the configre (even mistaken), so
maybe it will not be worth to add an edit in grub.

An option to set the start address for grub to load multiboot module is
great. This option will make kernel guys (who use multiboot modules) to
initiate the kernel more easy. I remember a branch of grub for L4 kernel
supports this option, maybe it can be a reference if you are interested
in.

Best regards.

Coly


=E5=9C=A8 2007-03-23=E4=BA=94=E7=9A=84 23:46 +0800=EF=BC=8CWei Shen=E5=86=
=99=E9=81=93=EF=BC=9A
> Hi,=20
>=20
> I have two ideas and wonder whether they are welcome as SoC projects.
> =20
> 1) Simple file editing
> I think it is useful to add file edit function to Grub. Thus, if a
> config file which is required to boot the OS successfully is
> mistakenly written, we can still correct it in Grub and need not to
> reboot from the floppy or cdrom just for the correcting.=20
>=20
> I know it would greately increase the complexity of Grub to support a
> writable file system. However, if file writing does not change the
> block number of a file, things are much simpler. Since most config
> files are small (occupying only one block), I think the solution will
> work.=20
> =20
> 2) addr option for module command
> =20
> Add nn option: "addr =3D value" to the module command. If the addr
> option is specified, Grub will load the module to address value
> instead of the default address.
> =20
> Regards,
> =20
> Wei Shen
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



