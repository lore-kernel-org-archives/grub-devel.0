Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NdmSI-0001EF-Rd
	for mharc-grub-devel@gnu.org; Sat, 06 Feb 2010 10:20:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NdmSF-0001C7-1l
	for grub-devel@gnu.org; Sat, 06 Feb 2010 10:20:15 -0500
Received: from [199.232.76.173] (port=38589 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NdmSC-0001B1-Pt
	for grub-devel@gnu.org; Sat, 06 Feb 2010 10:20:12 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <phcoder@gmail.com>) id 1NdmSA-0004uR-1v
	for grub-devel@gnu.org; Sat, 06 Feb 2010 10:20:12 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:48006)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NdmS8-0004t4-05
	for grub-devel@gnu.org; Sat, 06 Feb 2010 10:20:09 -0500
Received: by ewy28 with SMTP id 28so842644ewy.8
	for <grub-devel@gnu.org>; Sat, 06 Feb 2010 07:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=5q4BVaIUnzEuoazjYXNnpWp7+Zwmp7xni+MwgdZqtxg=;
	b=CJNLiojXiCRmdGrQ0aYcsWV5KaXSma5+AQQc5Ptk/Dd2AuyJxyyEyRTjRQybIyR8Cn
	oRvNPFYbbltGKF0CTDRP0CctGFzOOv6ZmJg9qDXafmfEn0/w7haO3bjlTc0jz3jBrt3S
	+ltgxiLeiJeeUQqkWgmP98iX5XOMcUvmgwFgg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=KVNnzY14KLXT7q+4Jh863g1NAUKvBwQivtAQMdDSMZRMqpZLAWQDiNdsI7SDYB+3Ss
	v3Bm3oFvuWVyiwy+yVuAu3TOhd7/1+Vyjrpjsf5XKjvNZDw7RxcVFql/O/lpcNCberDu
	V+h0HNMf3bXTonqc7phalbxXU6sq0hlhQE+h0=
Received: by 10.213.100.203 with SMTP id z11mr803486ebn.51.1265469603048;
	Sat, 06 Feb 2010 07:20:03 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.96.116])
	by mx.google.com with ESMTPS id 15sm1755626ewy.12.2010.02.06.07.19.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 06 Feb 2010 07:20:00 -0800 (PST)
Message-ID: <4B6D8898.1090904@gmail.com>
Date: Sat, 06 Feb 2010 16:19:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B38ACD2.8030507@gmail.com> <20100108133805.GA4808@thorin>
In-Reply-To: <20100108133805.GA4808@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig50417EBB5D9EC7323759B6B8"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Search hinting support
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
X-List-Received-Date: Sat, 06 Feb 2010 15:20:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig50417EBB5D9EC7323759B6B8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> On Mon, Dec 28, 2009 at 02:04:18PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>  =20
>> -			   "NAME [VARIABLE]",
>> +			   "NAME [VARIABLE] [HINTS]",
>>    =20
>
> I think this can be done without an additional interface: root variable=

> already has the desired information.
>
>  =20
Root variable has just one value. In many cases it's usefu to specify
multiple possibilities


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig50417EBB5D9EC7323759B6B8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkttiJ4ACgkQNak7dOguQgnsMQD+IwIJJdc7dgqUnIwYKQkvzKJx
ZHQkcBJa/RnSyXXNUEMA/iUDT4qHFLWSaPmxf5TXHGugMqAXsrxhRfEZiKNvbk/3
=3FBU
-----END PGP SIGNATURE-----

--------------enig50417EBB5D9EC7323759B6B8--


