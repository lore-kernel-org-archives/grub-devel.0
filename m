Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQJWO-0001NL-7I
	for mharc-grub-devel@gnu.org; Thu, 31 Dec 2009 06:48:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQJWL-0001N0-Ns
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:48:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQJWH-0001MY-6N
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:48:49 -0500
Received: from [199.232.76.173] (port=58883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQJWG-0001MV-V8
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:48:45 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:63777)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NQJWG-0005Dz-HA
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:48:44 -0500
Received: by fxm28 with SMTP id 28so4011709fxm.26
	for <grub-devel@gnu.org>; Thu, 31 Dec 2009 03:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=iFwZ5HOoiRqZMYavePs7G2/R7HEFKN8bs+dpYzQjAP0=;
	b=sREHDnxpRwofpRwOCEqwORfh6BuDbdoH4E0OOMDY4N5GHBuAaoT9BCYCv3adDbu3Ym
	y2kDCfTl+8cjQ36iMprlDRHn2P3768tBNudgEql6lnmL/C/zat2QrUv1DO9BkWUEpIhU
	J2325HKj9mzzcJt+xUFAjIcEjNOzNrsLNFlbQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=H1PuqG9yeq6Qo6+Qy2+20DPUd3jLcsli5XZj9J0D+753IOS1zxLm3nNbxAahRhmmfI
	wX6qXBobrs1Zc0Mo61bQ9bmodN5DNKJhRe5U990iGJjhKmrzbriXr0zmusMxnYl8irS3
	wYqOl471/YcSdib08aVFiUb6FfseNZ7Cx2sfg=
Received: by 10.87.21.11 with SMTP id y11mr25005040fgi.19.1262260123122;
	Thu, 31 Dec 2009 03:48:43 -0800 (PST)
Received: from debian.bg45.phnet (198-65.0-85.cust.bluewin.ch [85.0.65.198])
	by mx.google.com with ESMTPS id d6sm42118341fga.9.2009.12.31.03.48.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 31 Dec 2009 03:48:42 -0800 (PST)
Message-ID: <4B3C8F98.80705@gmail.com>
Date: Thu, 31 Dec 2009 12:48:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B3BCE86.2050005@labri.fr>
In-Reply-To: <4B3BCE86.2050005@labri.fr>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC0EDB295971723A7E27E8621"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handling of TARGET_IMG_LDFLAGS_AC in configure (bug
	#28335)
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
X-List-Received-Date: Thu, 31 Dec 2009 11:48:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC0EDB295971723A7E27E8621
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gr=C3=A9goire Sutre wrote:
> Hi,
>
> The following patch fixes bug report #28335.
>
> http://savannah.gnu.org/bugs/?28335
>
> The definitions and uses of TARGET_IMG_LDFLAGS_AC have been changed so
> that, in all cases, a number is supposed to be appended to it.
>
> In particular, in the case where a linker script if present (lines
> 311-314), the definition of TARGET_IMG_LDFLAGS_AC is now the same as
> the definition of TARGET_IMG_LDFLAGS.
Can anybody test the patch on cygwin and with Apple's toolchain?
>
> Best regards,
>
> Gr=C3=A9goire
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



--------------enigC0EDB295971723A7E27E8621
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAks8j5gACgkQNak7dOguQgkW1QEAnW27wwNnF1d7/zeHUCO4tqVH
5dd7xGJEkbUMj88s0zIA/20xp6haYvIHHAX0xkPaE4xSvf0fvDCn6CFvf9ZO+b9e
=jjZb
-----END PGP SIGNATURE-----

--------------enigC0EDB295971723A7E27E8621--


