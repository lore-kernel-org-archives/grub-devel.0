Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ti0vM-0000QI-74
	for mharc-grub-devel@gnu.org; Mon, 10 Dec 2012 05:49:24 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52877)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti0vD-0000Ob-FR
	for grub-devel@gnu.org; Mon, 10 Dec 2012 05:49:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti0v7-0007lM-CJ
	for grub-devel@gnu.org; Mon, 10 Dec 2012 05:49:15 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:52824)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti0v7-0007lG-5U
	for grub-devel@gnu.org; Mon, 10 Dec 2012 05:49:09 -0500
Received: by mail-ee0-f41.google.com with SMTP id d41so1622487eek.0
	for <grub-devel@gnu.org>; Mon, 10 Dec 2012 02:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=ZJnN8Ith8KgnGW2IFghOmxy7zAsncUQHLGuRKLhDQrc=;
	b=Z0BqHtsWK9Xk0M+gyv6F7rIWtH97V1gqrQF3MYZwymFRC9L5oYMQwkaOOrwqI6ApMP
	77ZQcmER255bqF4F/ExR+89Dq8QJ3V7FW3Qfp83TkMsD4epviW2hvEMkr+E2wQMkJbqj
	HIgrvSSjfjfBPvCU/3vg6UXW22/zXjUAtZG0BRki10yXrrTcmeQbx+w3YnxGE8nkuIGt
	Vx9pAiMW/ySkh76bcUFgjumY2O+nOtOyzzjlujDq1wcjmQGclAddmDxN/frRsQ3lfZX6
	QlVWq87Bzsl+YRRy8nA8Pio3adCDy2bto2WCwIINn4m2WL+UO6HdJztFBNzD/UCgymln
	HLKw==
Received: by 10.14.203.2 with SMTP id e2mr47694353eeo.20.1355136547620;
	Mon, 10 Dec 2012 02:49:07 -0800 (PST)
Received: from debian.x201.phnet (111-233.197-178.cust.bluewin.ch.
	[178.197.233.111])
	by mx.google.com with ESMTPS id k4sm36465468eep.15.2012.12.10.02.49.05
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 10 Dec 2012 02:49:06 -0800 (PST)
Message-ID: <50C5BE1C.70406@gmail.com>
Date: Mon, 10 Dec 2012 11:49:00 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Bug found and fixed. Patch is attached to the letter.
References: <35653092.JOf9b5DjjV@icedphoenix>
In-Reply-To: <35653092.JOf9b5DjjV@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFE4353A601C25423AC663AE5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Mon, 10 Dec 2012 10:49:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFE4353A601C25423AC663AE5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.12.2012 17:51, Vladimir Testov wrote:

> Hello!
>=20
> I was playing with grub-mkfont utility, trying to make console font wit=
h=20
> selected size (10 actually).
> And there were too much space between strings. (Also, I had to keep utf=
-8=20
> symbols that are not ascii)
> So I faced that -c\--asce option of grub-mkfont does not work at all. T=
his=20
> patch fixes the problem.
> Now `grub-mkconfig -s 10 -c 9 -d 2 -a -o ... ...` makes the font I need=
=2E
>=20

Committed, thanks.

> Hope it will be useful.
>=20
> And hope it will be added to upstream (as well as my previous patch).
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigFE4353A601C25423AC663AE5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlDFvhwACgkQNak7dOguQgnedAEApMq05eD1ukVtnjLDzLXuxmoN
JG4ffeh6g+SIt2pqn3gBAJoL7vnatRodoOLOvznZpAaZ6BZEBb/eNchOtytjtKqY
=Wel3
-----END PGP SIGNATURE-----

--------------enigFE4353A601C25423AC663AE5--

