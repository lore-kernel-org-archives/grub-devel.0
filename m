Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqAfl-000828-CH
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 18:55:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqAfa-0007rQ-5A
	for grub-devel@gnu.org; Mon, 09 Dec 2013 18:55:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqAfO-0007tm-86
	for grub-devel@gnu.org; Mon, 09 Dec 2013 18:55:22 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:62103)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VqAfM-0007tO-RE
	for grub-devel@gnu.org; Mon, 09 Dec 2013 18:55:08 -0500
Received: by mail-ea0-f176.google.com with SMTP id h14so1884267eaj.35
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 15:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=PL9A3AdAQdOtKyei6gpOjh4xhJnWXjrTLfgNsLnATiw=;
	b=vSZhwJm1xB1nbHu2nQ/C49N36TkW8zBZlVxLK4KGivIQJQ5R+QsNPTHF7mnUyyts6a
	LDkiK/A9uGw7ERU9cOkwB6ZCSgFR0/57RimrZULQFZyd0bQJE3+dAJi9ZquQ7vvFnQcf
	N8ta/FkjZBMx1oF++A43Be5ct9vuKgoJWqmsUGJjk5lhF3TPLsT6hrGcE39O94gdObxp
	R4COGhXhbS1JpRxwrw9QVyMJ25VSnO4eZTTAmePa3q7+kw+xs27FcjafJ1jOcZivj/zT
	Y5tQot1gR78Klbh4vBsTM+tRWfw657pB4ATUNU72545WfwwL80bfBcWZsPtc3f0SMfAy
	Ov0w==
X-Received: by 10.14.37.131 with SMTP id y3mr13860543eea.1.1386633307942;
	Mon, 09 Dec 2013 15:55:07 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 4sm4579703eed.14.2013.12.09.15.55.06
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 15:55:07 -0800 (PST)
Message-ID: <52A6585A.3060608@gmail.com>
Date: Tue, 10 Dec 2013 00:55:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] improve formatting and content of target list in
	grub-probe help
References: <1386422824-20342-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1386422824-20342-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="bdQjhwpK6WdvOn2qHBUL54QV9lttN5KdW"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Mon, 09 Dec 2013 23:55:30 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--bdQjhwpK6WdvOn2qHBUL54QV9lttN5KdW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.12.2013 14:27, Andrey Borzenkov wrote:
> +	  ret =3D xasprintf ("%s\n%s %s [default=3D%s]", _("print TARGET"),
where does "print" come from?h


--bdQjhwpK6WdvOn2qHBUL54QV9lttN5KdW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKmWFoACgkQmBXlbbo5nOtQ6QD/RKMDeAmouDth4FSoj93/oimP
e2ncwZPAythTqIYzfxcA/AsxA9/xkOQji4hGeBw0Ttz2ZHEfLDcxGjB/i3lZy88M
=hG7a
-----END PGP SIGNATURE-----

--bdQjhwpK6WdvOn2qHBUL54QV9lttN5KdW--

