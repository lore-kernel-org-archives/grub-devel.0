Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CwyyY-0003cG-R9
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2005 03:38:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CwyyW-0003bv-Tw
	for grub-devel@gnu.org; Fri, 04 Feb 2005 03:38:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CwyyV-0003bQ-Gt
	for grub-devel@gnu.org; Fri, 04 Feb 2005 03:38:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CwyyV-0003bG-Aa
	for grub-devel@gnu.org; Fri, 04 Feb 2005 03:37:59 -0500
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Cwyl1-0000n6-Eq
	for grub-devel@gnu.org; Fri, 04 Feb 2005 03:24:03 -0500
Received: (qmail 31189 invoked by uid 1000); 4 Feb 2005 08:23:55 -0000
Date: Fri, 4 Feb 2005 09:23:55 +0100
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050204082355.GE17995@schottelius.org>
References: <200501231528.59397.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="AsxXAMtlQ5JHofzM"
Content-Disposition: inline
In-Reply-To: <200501231528.59397.okuji@enbug.org>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.10
Subject: Re: config file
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
X-List-Received-Date: Fri, 04 Feb 2005 08:38:01 -0000


--AsxXAMtlQ5JHofzM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Yoshinori K. Okuji [Sun, Jan 23, 2005 at 03:28:59PM +0100]:
> [...]
> I'd like to redesign it in GRUB 2. One example is to write a boot entry=
=20
> like this:
>=20
> entry "GNU/Hurd" {
>   root=3D(hd0,0)
>   multiboot /boot/gnumach
>   module /boot/serverboot
>   ...
> }

Why re-invent the wheel?
I would propose the ini-samba-style:

----------------------------------------------------------------------

[global]

   timeout =3D 10
   hd0 =3D /dev/hda

[Linux 2.6]
   root =3D=20
   kernel =3D (hd0)/usr/src/linux/vmlinuz
   kernel_args =3D root=3D/dev/hda12
   password =3D my-sha1-hash

----------------------------------------------------------------------

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--AsxXAMtlQ5JHofzM
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iQIVAwUBQgMxGbOTBMvCUbrlAQLmew/+NTU2Wx7I7xfpM1ARZ0wnSv6/BGcCvPR4
hREmARHZv1RzBi1+zxEQ1KM6Y4xhEWnNsXyQuUY844MHASthNG6CAZrr8fbqdKG0
aJqgWkV0XtJ200vcj7W6D5hRH2i2lmjK9A58nW7XgM5Qji11b3NA+viRvcL8dVmt
yQbsmoug3eDLyQekpETk5Lwt9yGptZutL9w99h99wYK/x22X33z/h9iTggIzwfov
6Jr+Ou7RvIgoIFB4W84aK8bc+lNA4LhDOUir1fwrRHxQEKsla9sdU54qGDEKpWYa
taC36HPbndIRPBN2yeO7IB9eWc8o+0HtjVTo0bWteyBCWAXkw5dKwcw4Lye2AHu2
7knvbT2L+DF2Z/DiRl/ZYHv1I/IAhGqLh95G7kLTrgU6TIVOZg/SqSCyLMw76o75
u4fNFoFcdLruhjqhA++7MooamEN8TZf7x+YWi8Ejn0O9DCauiCY1gS2k3hbGjDxY
4NR5GV+g6q2Kdqrf5r2FyAnnmoIKUy3Fw4aHQFC8JKudsV0qEAuyEGqxDZlBiL3d
SOqH2bDUZ7Na2h0x66GTYnIj2EE9YAepopUDqzTU8WsiQcI3XTduxW84P6tcA3Q4
cL+8nLpIjPWN5CwyFoaYcTJkmAuusqVH6i0rcPCNoY5Bv/OkfYgAlL9VdoYV0B2i
zLDazIa2tBQ=
=/Gzk
-----END PGP SIGNATURE-----

--AsxXAMtlQ5JHofzM--


