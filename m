Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEV9y-00016r-UD
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 16:12:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEV9x-00016b-Qb
	for grub-devel@gnu.org; Thu, 03 Jul 2008 16:12:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEV9v-00016P-Vz
	for grub-devel@gnu.org; Thu, 03 Jul 2008 16:12:05 -0400
Received: from [199.232.76.173] (port=59918 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEV9v-00016M-Q7
	for grub-devel@gnu.org; Thu, 03 Jul 2008 16:12:03 -0400
Received: from rv-out-0708.google.com ([209.85.198.249]:58531)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KEV9v-0006H7-IL
	for grub-devel@gnu.org; Thu, 03 Jul 2008 16:12:03 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1103287rvb.6
	for <grub-devel@gnu.org>; Thu, 03 Jul 2008 13:11:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=ogQnMycNWUcNX6pW53RMohawZBXwD8J7Z0gillFRDyo=;
	b=w3HPdQoPHuhNk/575owzWaCPdRal80oYksdmwvnM17+7FQ6Ps5Lb7xq/qwVHdBVDH0
	rx8GcX+UdDCyVtQGQFFXAyDx+u+vrxCyFYpN0EgDVrB7EcgqAP79lvWLqwGopqdGG3oV
	5e38FAAXqGh/+g6L5fRcpG3kAwYGttA+kEcws=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=cNPmLQrV6qa0+udLftdUXJr2IOKIHFl3uZYUcXE6f5Ibb+O2dKknToaXSVrPqhGtSd
	TguAUaVO58BSAxbYKjB6nzftFAfhdSE8Af4/PHxXjv83C789tRzBBhXOLINlbmNLzm8v
	eynkqvbRUBjuvZzoQJDAn9b8vts5c7ghoR2IQ=
Received: by 10.115.90.1 with SMTP id s1mr1496798wal.51.1215115918959;
	Thu, 03 Jul 2008 13:11:58 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id e8sm2379839muf.0.2008.07.03.13.11.26
	(version=SSLv3 cipher=RC4-MD5); Thu, 03 Jul 2008 13:11:57 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807031259u45db8185k9964b1e7c5d02ac1@mail.gmail.com>
References: <ca0f59980807020639k4df0aa77r910560938b198284@mail.gmail.com>
	<486D2A85.304@isaac.cedarswampstudios.org>
	<ca0f59980807031259u45db8185k9964b1e7c5d02ac1@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-b3BVPKiY7/+Bt6hd/ojO"
Date: Thu, 03 Jul 2008 22:11:34 +0200
Message-Id: <1215115894.26019.1.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LZMA support in i386-pc kernel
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
X-List-Received-Date: Thu, 03 Jul 2008 20:12:06 -0000


--=-b3BVPKiY7/+Bt6hd/ojO
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El vie, 04-07-2008 a las 03:59 +0800, Bean escribi=C3=B3:
> On Fri, Jul 4, 2008 at 3:37 AM, Isaac Dupree
> <id@isaac.cedarswampstudios.org> wrote:
> > by the way, is LZMA decoding slow enough to be noticable on old machine=
s,
> > every boot time? (say, more than 1 second to decode core.img?)
>=20
> The code is highly optimized for size, speed may hurt a little bit.
> But anyway, today's machine should have no problem with it. Besides,
> the time spent to load font file or a true color splash image may well
> exceed it
Besides, on old machines there is also the possibility of using LZO - I
doubt someone would try to put a setup which required embedding
[biosdisk pc raid lvm ext2], which is what pushed core.img over the
limit, on a 80386.

--=-b3BVPKiY7/+Bt6hd/ojO
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG0ydqSl+Fbdeo72AQK0WhAAgWqaWGsH+fsHs7f5bvGoxJwPx2OeIq19
/NRdjqaHtqPfxmUFLhUntILGKTHtATWry1US3DYDbOuUu2DpXYB6jF+LUl1hbVPA
PKaDRMYGfngiYCeQR08w1VpHeySxc/dY46Hx6fNpZK6lyMpVRDdUZDnYgtnMupL3
24lphmhhmBv4xiAG+4rhZudIpA7qdc/S91ADsBCge1HHQazE6XHiXyQ6KhgKhj27
DRH8KlHEgN6ZNtJbrK68RiNyp+LPhynSqT4Vj2Gxv0IZLVvH0Y41eU4ntDgsgRrK
vZQ/PSst++amceijraaO/A39bP9yGGEEzL52a4Boa6gN7TzZksCZwFWBgz7wyKtp
JPs28D64t/BTvNupfdEyvWl3k2cHdSCnSLquR8d0zBjCIyDiUHlPNnXJvCDNuCRt
cJ2CagK75YAsuhzQucnCQzQyugQwK77wXJGElIhK40KIctzs5Hjwtlc7rTcRH5Ae
LtZehwzvshzYL76w/64eaUgtLczEUKcV9XAvYhWfmfciNAkz0EKX1lNTgknTlspd
WEImWqiPxoZExRDjz+RnKT3BY4ff+BLyxFFBgens3kVRvDXufTxwh2fpYyF3Lw72
tqtX99XKfV/GcQ+mYXS/Z7bwp0DT8p1DGZq4Ut+arJe+dp1i8fbciJPbWJwPLVWJ
HXtXbV4Lf/c=
=2Sv4
-----END PGP SIGNATURE-----

--=-b3BVPKiY7/+Bt6hd/ojO--



