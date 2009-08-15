Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McK8m-0000G8-Hw
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2009 10:21:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McK8k-0000G2-Eb
	for grub-devel@gnu.org; Sat, 15 Aug 2009 10:21:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McK8f-0000ET-0X
	for grub-devel@gnu.org; Sat, 15 Aug 2009 10:21:49 -0400
Received: from [199.232.76.173] (port=37213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McK8e-0000EF-SS
	for grub-devel@gnu.org; Sat, 15 Aug 2009 10:21:44 -0400
Received: from mail-ew0-f207.google.com ([209.85.219.207]:55749)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1McK8e-0008Iz-Fu
	for grub-devel@gnu.org; Sat, 15 Aug 2009 10:21:44 -0400
Received: by ewy3 with SMTP id 3so271290ewy.42
	for <grub-devel@gnu.org>; Sat, 15 Aug 2009 07:21:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=LEChGRQqO+7yzL25EE+9L3cFz9e5pXkc5tcLOUzV4z8=;
	b=DcEDxYkCffEsgRczzYv8a7Vfv9urorXnACWSH2cbPz92zofTiNEyQMJ/Nv5wAV53jm
	TyVsjmR7KNCxyfQAmAPXIHgGyVowpT15zOQt7HDpN90jRsMqCR0HE1DtPFgIrh1hZcx2
	SJaLu1VU04LMeLSwv998q7HTmM8YkYHDLWjYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=l6H8lCX52GMqhps39PoqnxQNF2EndfPqqEbDzACvv9QTg0ZCxiepSPswfhU6dWhLzU
	bwjkt9FvZM2wKJ7StlE5Cljftu94brhY5dGgmauB+QrkDlDBSfZvaVS2wHBFr2x2PU0H
	yk8k9qb/fQgjvmNfw6ll7L/BRXGXUtEq87acQ=
Received: by 10.210.33.17 with SMTP id g17mr792438ebg.79.1250346103066;
	Sat, 15 Aug 2009 07:21:43 -0700 (PDT)
Received: from ?192.168.1.102? ([89.141.11.145])
	by mx.google.com with ESMTPS id 5sm7027387eyf.8.2009.08.15.07.21.41
	(version=SSLv3 cipher=RC4-MD5); Sat, 15 Aug 2009 07:21:41 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908150712k6c90dd16m2ea5c68a35b9ab93@mail.gmail.com>
References: <d7ead6de0908150712k6c90dd16m2ea5c68a35b9ab93@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-Rd8xAm+gMC0uVljhCmGf"
Date: Sat, 15 Aug 2009 16:21:43 +0200
Message-Id: <1250346103.25294.7.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Disable debug messages in reiserfs.mod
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
X-List-Received-Date: Sat, 15 Aug 2009 14:21:51 -0000


--=-Rd8xAm+gMC0uVljhCmGf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El s=C3=A1b, 15-08-2009 a las 16:12 +0200, Vladimir 'phcoder' Serbinenko
escribi=C3=B3:
> Hello. Recently we had no bug-reports about ReiserFS and debug
> messages and disabling them saves 533 bytes. I find it important
> especially because core.img with reiserfs is currently the biggest
> among filesystems supported in mainstream
Completely removing debug messages from the compiled binaries should be
selectable as a GRUB-wide configure-time switch, defaulting to _include_
such strings. Furthermore, removing the possibility of enabling debug
messages at runtime from certain modules (reiserfs) but not others
(ext4? vbe? drivemap?) will present the user with an non-uniform
interface - confusing and maybe frustrating.

In my opinion, there are better, wiser ways of reducing the size of
core.img, such as the new object format proposed by Bean, so unless
there is some kind of "emergency" like "some recent patch brought a
common pc+biosdisk+reiserfs core.img over the size limit", I don't think
this patch would be a good decision.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-Rd8xAm+gMC0uVljhCmGf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKhsRyAAoJEKSl+Fbdeo72rlMQAI7UGi7J2Gf5+sbRGzXhUa4P
zqceepTpeOUIlN1aJQMfg9PhiJ9D46k3LWjJX6CTERk/YtKmZ9OqAi38incK8qVU
j1R/JHkqka/9uPOZbdQoZqAEIP5HYhc4nts8uLnPBAj++5IFRT0UUxTi4wVAxrk5
2XNj6qWePU113Ldo9lh6hqVl0qVHA6dlwGznsVycgEFdzmBB/MruDifq1/VYXXLS
7RVsUs4/LzUukfIHL0ieOxZYh7u8NHtPWR7/cXbia1o+OQDa9CwkoMHtEO5lIyUj
TcT2tR43+pG1L12f5Lh96iuXPTHk+kGC8IC1RdbkYnFN+hFYN8zXiCYGc51niMCy
+ommUPLlkwoLz0ywAFaB02uAG4BjI/2AmdnEi9tvshEhADFjP6qHKpYESdNhCYAW
5Ep7+A+n+kcxRZ8ceFk6/q68JIVkENQu2RYWPAtmSXtPKwRYoUlRnRHHCLKetW5C
k/Bs3erywgyXfAFvn9WKVce6dInlLGu+Bzx4YJYtDCZtgt1SmGirnMDoeDRrEoaD
rnl9KAsTHYRg0IBxJ5C80pma/xPqPVvTuB1aKBsD/WH9Cn9mXV6Pbi9pq6KgHXtl
fcfXbBo2SaaoaC7t+orkh5THVQcyomyl2tcQj6tN2T7GG/6rNjhxLyR96jCNxCCL
Cuxg7I1coErjkAMBUjet
=Pn79
-----END PGP SIGNATURE-----

--=-Rd8xAm+gMC0uVljhCmGf--



