Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB6M8-000619-Lu
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 09:15:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB6M6-000614-K1
	for grub-devel@gnu.org; Sun, 09 May 2010 09:15:38 -0400
Received: from [140.186.70.92] (port=33492 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB6M4-00060w-B3
	for grub-devel@gnu.org; Sun, 09 May 2010 09:15:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6M1-0003uW-IH
	for grub-devel@gnu.org; Sun, 09 May 2010 09:15:36 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:63797)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB6M1-0003uO-6q
	for grub-devel@gnu.org; Sun, 09 May 2010 09:15:33 -0400
Received: by bwz4 with SMTP id 4so1360181bwz.26
	for <grub-devel@gnu.org>; Sun, 09 May 2010 06:15:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=KoRKKQIGIUnyr7D2lkoIxl1kmJ/LIPu8/1NOeJfWo28=;
	b=mtVp6uMEZR4ZAQDNWsydDmLQDJ04Fw83z2Qan9CpD3Zxhe5ZiGUYtujA+uUPxOxPVi
	Nid1TTHqiCwQVUdSTZ7ksGR6CXuwxasYRkp4FbuczGqSEdDXU7EuZZWkqhHGBRuujAZk
	67sFEm3CAEGNSSUgj33QnT/JepHnk/zfRuTFg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ZTi5fclQOk/rnCGnXtAGxozWFdCzvRoCgc2MbFt2UWYtMOCgOU8sbaDBPxqbi9CkLs
	3PCk+klOfKNQbXRz7k1sWgYMYQXEFXChMnyvdHOKP2SoODHDF/z5qKDwUXtG8PJUCvFG
	REM9XEUlACj8tOrjF9FAe2Rc41Vyziwt3KCFY=
Received: by 10.204.5.65 with SMTP id 1mr1536428bku.214.1273410931973;
	Sun, 09 May 2010 06:15:31 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id 13sm1242297bwz.15.2010.05.09.06.15.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 06:15:31 -0700 (PDT)
Message-ID: <4BE6B570.5020307@gmail.com>
Date: Sun, 09 May 2010 15:15:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <v2yd019d53c1005050356pb532a67ay9dd571e91d85767e@mail.gmail.com>
In-Reply-To: <v2yd019d53c1005050356pb532a67ay9dd571e91d85767e@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1A99419D83FB1D455F767700"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] continue command support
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
X-List-Received-Date: Sun, 09 May 2010 13:15:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1A99419D83FB1D455F767700
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch provides "continue [n]" command support for GRUB
> script.  It needs to be applied over my earlier break command patch.
>
>  =20
Can go into exp too
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1A99419D83FB1D455F767700
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmtXAACgkQNak7dOguQgkBlwD+PbftMhPEPQXkfNgaA9h/sKWV
X9Y4otrpXdzEVBTUvjEA/2DMtmQ2Vz3jQ/l0p/qv826DKzwAQv3KWz5PfN+VnLfJ
=KwZ+
-----END PGP SIGNATURE-----

--------------enig1A99419D83FB1D455F767700--


