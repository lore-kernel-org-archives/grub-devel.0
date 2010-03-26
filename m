Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvBCw-0005ZD-FT
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 11:12:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvBCt-0005Y3-JH
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:12:19 -0400
Received: from [140.186.70.92] (port=33954 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvBCp-0005Sy-6c
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:12:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBCG-0006ys-Ph
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:11:41 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:52092)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBCG-0006ym-L5
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:11:40 -0400
Received: by bwz19 with SMTP id 19so278138bwz.26
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 08:11:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=4oL9p+fV1Mh0qvovkUnTS3+hfun7bb04luNfuJQ1uzk=;
	b=ZQIqKxqxbqoZzdCBgKRzibsnmiKBJ1aRUJOMtfowdjA4xf/CyevBfSQySuZz0a5PiJ
	eOJ3gXlcc9xcIYpyiaaYEYc2HJCm2+SKMhd+iXI2uaDsf7bViyETrz/BxT3fdby7x3oN
	Wt4DmWkFlolXMNc/3itI8RU9+zDx67U113t0c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=vXjRJGD0AiPlCJVUws7IBzx7/4DTUwBnE+q2xKlFDFZWw3JsxyWZLVnHzkelO/hcaF
	+LJ1A4QHJAxPjhPz2HsvcDqBPnKGoi6pvU6l+kBamBV8y8C4Puwg1ie4Ywy6LrCsy2p8
	GyYz4cVPBHAm9Wefgx9X+JEpI591d1ZApGFAI=
Received: by 10.204.130.72 with SMTP id r8mr1843383bks.25.1269616299290;
	Fri, 26 Mar 2010 08:11:39 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 16sm573950bwz.13.2010.03.26.08.11.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 26 Mar 2010 08:11:37 -0700 (PDT)
Message-ID: <4BACCE9E.2020504@gmail.com>
Date: Fri, 26 Mar 2010 16:11:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <BE86E58CC8204E068EBBEBF0F5AEA589@venomobile>
In-Reply-To: <BE86E58CC8204E068EBBEBF0F5AEA589@venomobile>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC3ACC0839A0977AD7EAB3E7C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: User input in grub2 module
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Mar 2010 15:12:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC3ACC0839A0977AD7EAB3E7C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

venom00 wrote:
> Hello, I'm making a GRUB2 module and I need to take user input (paramet=
ers
> are not good in my case), is there a sort of getc() or scanf()? Somethi=
ng
> like grub_scanf() maybe. I've been looking for it without results.
>
>  =20
grub_getkey, grub_checkkey, grub_password_get, grub_cmdline_get

> Thanks in advance,
> venom00
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC3ACC0839A0977AD7EAB3E7C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuszqUACgkQNak7dOguQgm/uwD/W/R9JxmKbKixMOiIuP9AWlZG
r44/XVyJqqQn9P2GrC0BAJQIxos6UNJ/9JqDOfiNBnEhVmQ4F0Mu3mq6xJBM/nWK
=S/uW
-----END PGP SIGNATURE-----

--------------enigC3ACC0839A0977AD7EAB3E7C--


