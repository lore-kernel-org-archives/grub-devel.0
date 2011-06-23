Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZmMm-0000FJ-8X
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 12:02:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmMj-0000EO-QP
	for grub-devel@gnu.org; Thu, 23 Jun 2011 12:02:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmMh-0004wE-Vo
	for grub-devel@gnu.org; Thu, 23 Jun 2011 12:02:49 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:46335)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmMh-0004w2-NM
	for grub-devel@gnu.org; Thu, 23 Jun 2011 12:02:47 -0400
Received: by wwf22 with SMTP id 22so1665755wwf.30
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 09:02:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=LE+9U/po84tf1Tes+jSxNZ6n/grSd5IUtEfVpShtI2Q=;
	b=sTuqsHJFdixg8UGxWI6vsBslhpEfvpt1lIFX5tT8xnyAaiH+cZLJKjgAn1CmYLTPgk
	bT2qDckHc6b/fQCl+LbIp7kXAxTrbohZ/+KJRU7EA3QDI1DsL6EuwufgNDwVSl3NqphZ
	SFleet1N/pJI6s2ZPsPCxjKgo+dWz9vXcWTAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=CJyN3Kdxye4TorNz4NNcvOQ65yq/x56tIBW2zso4ttUNrZkdZnAthKuk63yZnIc1Ip
	o7k8pBXZQZhVkyWBq+wug69Rol/tiaSwtVfZhAGCz+CC7+BIOv7moDU0Ql3Y3FeOnK+n
	TXJ/ORK7OeRAvkSBePjcAfyIq+/O12zrj5ac8=
Received: by 10.216.61.21 with SMTP id v21mr3640628wec.4.1308844966458;
	Thu, 23 Jun 2011 09:02:46 -0700 (PDT)
Received: from debian.x201.phnet (183-81.62-81.cust.bluewin.ch [81.62.81.183])
	by mx.google.com with ESMTPS id
	fl19sm1339017wbb.15.2011.06.23.09.02.43
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 23 Jun 2011 09:02:44 -0700 (PDT)
Message-ID: <4E0363A1.2090507@gmail.com>
Date: Thu, 23 Jun 2011 18:02:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub2 EFI: Image loading from USB takes too long
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>	<4D9F38C9.3090203@gmail.com>	<BANLkTimtBiZAf6D8P5RC=Mbwa_KFDbW2zA@mail.gmail.com>	<4DA7EBF3.8090007@gmail.com>
	<403ECF28-B18C-48DC-855A-DB28FD81AE41@oracle.com>
	<4DA8A285.4060900@gmail.com>
In-Reply-To: <4DA8A285.4060900@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig94F578B91522438287383C85"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 23 Jun 2011 16:02:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig94F578B91522438287383C85
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.04.2011 21:54, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 15.04.2011 10:18, Seth Goldberg wrote:
>> This problem is present, at least, on ZFS.
> Could you test the attached patch then?
>
The branch in question has been merged into  mainline.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig94F578B91522438287383C85
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4DY6EACgkQNak7dOguQgl6uwEAg+SzP7ksMhUEi1kq+ePI/RbC
YkvtdRWui2aw5uovzasBAKPPtwwUd4UEp+EVOQbfiNq21zwzvmOUD5iI5LYxcDFP
=5QX1
-----END PGP SIGNATURE-----

--------------enig94F578B91522438287383C85--

