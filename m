Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLjtL-00076K-QJ
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2010 17:29:55 -0400
Received: from [140.186.70.92] (port=55673 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLjtI-00075B-US
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:29:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLjtH-0003v3-I1
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:29:52 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:60929)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLjtH-0003up-Au
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:29:51 -0400
Received: by ewy6 with SMTP id 6so2508275ewy.32
	for <grub-devel@gnu.org>; Mon, 07 Jun 2010 14:29:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=AFnVllev/U/24kotDPPKJywTZH/OyM9RmLcyYdyeCVQ=;
	b=klI90MQxe7KY0zCJbOZvlLSXGInjhDzvZ1IjrC6dMD1JLZPZmzYBgcOJ6gjd331sQC
	d6TlcsYJec5RRlu7tO0YxLI5Nqsql+ZtRd27G29CkdjptdCHnxq78IvndrXUa/3TAEnr
	U8dzRDfY2rVWsgLMERrP/c+awJA89msekCbto=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=krJ9hdjORtoc2OjPlrZAKTdjl2Fkr+AIlwaCEkUc3EXT8zab8RZuqsDQCey95u5LdC
	ZtBKZ+SzC8VH6Xc5uBSXJsWlPm5cm6WiBTfd3NNMh3FRkEfnMRpBtbGNNzUFI7koUKiu
	N1jfsZuJR43mYVSP1RI2HJefL8BXoL7mVBxpI=
Received: by 10.213.14.20 with SMTP id e20mr1313427eba.21.1275946189364;
	Mon, 07 Jun 2010 14:29:49 -0700 (PDT)
Received: from debian.bg45.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id 15sm2900863ewy.12.2010.06.07.14.29.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Jun 2010 14:29:47 -0700 (PDT)
Message-ID: <4C0D64C2.7000703@gmail.com>
Date: Mon, 07 Jun 2010 23:29:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BF7D977.1020508@gmail.com>
In-Reply-To: <4BF7D977.1020508@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig446C04C31B631D5215B4F462"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] Unifont search in configure.ac
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Jun 2010 21:29:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig446C04C31B631D5215B4F462
Content-Type: multipart/alternative;
 boundary="------------090507090905060605050400"

This is a multi-part message in MIME format.
--------------090507090905060605050400
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On 05/22/2010 03:17 PM, Gr=C3=A9goire Sutre wrote:
> Hi,
>
> With the attached patch, unifont is searched by extension first (pcf
> being the preferred one), and then by directory.
>
> The first directory being searched is `.', which allows non-root users
> to install ascii.pf2 and unifont.pf2 by first downloading unifont in
> the build directory.
>
> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------090507090905060605050400
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <meta content=3D"text/html; charset=3DUTF-8" http-equiv=3D"Content-Type=
">
  <title></title>
</head>
<body bgcolor=3D"#ffffff" text=3D"#000000">
Go ahead<br>
On 05/22/2010 03:17 PM, Gr=C3=A9goire Sutre wrote:
<blockquote cite=3D"mid:4BF7D977.1020508@gmail.com" type=3D"cite">Hi,
  <br>
  <br>
With the attached patch, unifont is searched by extension first (pcf
  <br>
being the preferred one), and then by directory.
  <br>
  <br>
The first directory being searched is `.', which allows non-root users
  <br>
to install ascii.pf2 and unifont.pf2 by first downloading unifont in
  <br>
the build directory.
  <br>
  <br>
</blockquote>
<blockquote cite=3D"mid:4BF7D977.1020508@gmail.com" type=3D"cite">Gr=C3=A9=
goire
  <br>
  <pre wrap=3D"">
<fieldset class=3D"mimeAttachmentHeader"></fieldset>
_______________________________________________
Grub-devel mailing list
<a class=3D"moz-txt-link-abbreviated" href=3D"mailto:Grub-devel@gnu.org">=
Grub-devel@gnu.org</a>
<a class=3D"moz-txt-link-freetext" href=3D"http://lists.gnu.org/mailman/l=
istinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a>
  </pre>
</blockquote>
<br>
<br>
<pre class=3D"moz-signature" cols=3D"72">--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko
</pre>
</body>
</html>

--------------090507090905060605050400--

--------------enig446C04C31B631D5215B4F462
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwNZMkACgkQNak7dOguQgk+zQD/ZLDoH9q2uQbHa97F+EuXmuOQ
YEQKOjZSBtKsaJQq1DYA/igx6utzRJbpI8Ueh9Vzy3YoqTFf/EYnjPpUgvoiVbQe
=eyxi
-----END PGP SIGNATURE-----

--------------enig446C04C31B631D5215B4F462--

