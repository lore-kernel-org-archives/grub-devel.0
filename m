Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4bHX-00032b-8W
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 14:10:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4bHN-0002xV-G1
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:10:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4bHF-0001qL-1V
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:10:01 -0500
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:65397)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W4bHE-0001qC-Pe
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:09:52 -0500
Received: by mail-lb0-f174.google.com with SMTP id l4so2278586lbv.19
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 11:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=sxUpYveShODSgs5zMKWy0lIWMxBnY5VzWFgzBsaFccY=;
	b=A2SDq9wd71hDHlp9Vtgh3fK3u0iY1whqYQp7pKx5CU9ofBn7mpwrqP4NmDWMtd28Bu
	R8ntfkrMvAQYTTIK0h2zgyvDJyeycTl3BVqWkfSGL2snmkl6Zc7i8FgxfsAJ5LaR3ogx
	J0eFVFczPyfhvgxbmmZ4sNVQD087xY/O+rzqU4NpZ4KNZ/LNlgZc9qKNYjjrxwDnQTOX
	WaA7CvCvhtuuxEYzvjJe6f22kTc+4u/mUxIwF9XOGuVcOHSI2i1ibS6cHwUv8yIUAcX9
	GKA/3Lw1oULqEy0wqqea1NlfyPRc6CGCwd14WZIPTNe9cFGWCc8fElo8rUAtlW90H1eB
	RmOw==
X-Received: by 10.112.198.36 with SMTP id iz4mr5076089lbc.14.1390072191773;
	Sat, 18 Jan 2014 11:09:51 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241])
	by mx.google.com with ESMTPSA id m3sm6071290lbp.13.2014.01.18.11.09.50
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 11:09:51 -0800 (PST)
Date: Sat, 18 Jan 2014 23:09:50 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] fix Mingw W64-32 cross compile failure due to printf
	redefinition in libintl.h
Message-ID: <20140118230950.7d285645@opensuse.site>
In-Reply-To: <52DAD0F3.9010101@gmail.com>
References: <1388253611-16848-1-git-send-email-arvidjaar@gmail.com>
	<1390061390-14156-1-git-send-email-arvidjaar@gmail.com>
	<52DAAAD5.5000807@gmail.com>
	<20140118230208.044b1e22@opensuse.site>
	<52DAD0F3.9010101@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/1vZ2ri+UvGWJmz8If=54jZh";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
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
X-List-Received-Date: Sat, 18 Jan 2014 19:10:10 -0000

--Sig_/1vZ2ri+UvGWJmz8If=54jZh
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 18 Jan 2014 20:07:31 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 18.01.2014 20:02, Andrey Borzenkov wrote:
> > +        fw.write (f.read ().replace ("(printf,f,a)", "(__printf__,f,a)=
").replace ("(printf,f,a)", "(__printf__,f,a)"))
> Why replace twice?
>=20

Somehow I though they had different number of arguments. Do not know
why. Sorry.

--Sig_/1vZ2ri+UvGWJmz8If=54jZh
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlLa0X4ACgkQR6LMutpd94wOLwCgnkruFl3OzX9Y/NW2LnPFfW7L
Jn0AoJK2CTIyqx+jaF4TZLEWQgJzhrsY
=6jol
-----END PGP SIGNATURE-----

--Sig_/1vZ2ri+UvGWJmz8If=54jZh--

