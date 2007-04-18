Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1He7g4-0002Qc-9R
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2007 06:46:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1He7g2-0002QP-Ke
	for grub-devel@gnu.org; Wed, 18 Apr 2007 06:46:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1He7fz-0002Q4-S9
	for grub-devel@gnu.org; Wed, 18 Apr 2007 06:46:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1He7fz-0002Q1-LH
	for grub-devel@gnu.org; Wed, 18 Apr 2007 06:46:15 -0400
Received: from mxfep04.bredband.com ([195.54.107.79])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jrydberg@gnu.org>) id 1He7b9-00044z-NS
	for grub-devel@gnu.org; Wed, 18 Apr 2007 06:41:16 -0400
Received: from ironport2.bredband.com ([195.54.107.84] [195.54.107.84])
	by mxfep04.bredband.com with ESMTP id
	<20070418104109.YOTF2732.mxfep04.bredband.com@ironport2.bredband.com>
	for <grub-devel@gnu.org>; Wed, 18 Apr 2007 12:41:09 +0200
Received: from c-e8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.232])
	by ironport2.bredband.com with ESMTP; 18 Apr 2007 12:41:04 +0200
From: Johan Rydberg <jrydberg@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <000001c7811e$9f928490$030010ac@ozeki>
Date: Wed, 18 Apr 2007 12:48:31 +0200
In-Reply-To: <000001c7811e$9f928490$030010ac@ozeki> (Hitoshi Ozeki's message
	of "Wed, 18 Apr 2007 03:31:32 +0900")
Message-ID: <87hcreq7pc.fsf@gnu.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
X-detected-kernel: Solaris 8 (1)
Subject: Re: GRUB 1.95 cannot read the ufs filesystem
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
X-List-Received-Date: Wed, 18 Apr 2007 10:46:19 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

"Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp> writes:

> At first, When we use the 'strcmp' for the purpose of comparision C-strin=
gs,
> It requires to terminate with the NIL sentry('\0').
>
> ----begin-------------------------------
> grub_ufs_find_file (struct grub_ufs_data *data, const char *path)
> {
>   char fpath[grub_strlen (path)];  <-- not enough.
>   char *name =3D fpath;
>   char *next;
>   unsigned int pos =3D 0;
>   int dirino;
>=20=20=20
>   grub_strncpy (fpath, path, grub_strlen (path));   <--without NIL.
> ----end---------------------------------

It feels easier to just add +1 at both the location.  Can anyone else
comment on this, please?

> The '.label' should set to 0.
> On the original code, The 'label' function returns the invalid pointer,
> so the 'ls -l' command gets wrong.

Marco?

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBGJfeC3CqIy3K3X2ERAoRjAJ0Z5nuuyvZOOXsbZYRYI8AOZdppQwCg4lJC
XCrz+QQ3HXF9ehmw7pTL8XA=
=5l06
-----END PGP SIGNATURE-----
--=-=-=--


