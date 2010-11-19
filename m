Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJYT1-0005VL-It
	for mharc-grub-devel@gnu.org; Fri, 19 Nov 2010 16:25:59 -0500
Received: from [140.186.70.92] (port=55437 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJYSx-0005UI-Le
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:25:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PJYSw-0005re-HH
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:25:55 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:64443)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PJYSw-0005rO-CJ
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:25:54 -0500
Received: by fxm20 with SMTP id 20so3093208fxm.0
	for <grub-devel@gnu.org>; Fri, 19 Nov 2010 13:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Lx/o8Rukq+wDHzD0mbPO3xHJB470GrLlmhyvsrmr8zc=;
	b=STd95+EGBWF40XDZ/zoq4J2PBUyPz/U3SvyhWwUq8F1qglQwe68CJRNA/91XGVMGNE
	9W0sScYRktEMWHBw0XZhy/4Tqo8lDMKhv+iHfLiaauCIzrt4BztJCHxBxHYxLe7r5xTl
	7lK/3LNnFkCsV4bjF1eko4clShHHt9bH5sFBk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=jAHFK9Z4gIP9HS8u2oyHbBlUDzhZoismKYTjuoDLIxMfGN1wLKw/UF+DeFUVVGG4u1
	/MDQenTRfSZtkuQYga28xd74Gtd9ot7SK7G7FMyxv7StC2laSbmhx/pOZdC2Tr/IFnPP
	llYv6ywFXWUKaMc8kZpkHpAKr2+cofbBBEYBk=
Received: by 10.223.83.141 with SMTP id f13mr2431070fal.17.1290201951992;
	Fri, 19 Nov 2010 13:25:51 -0800 (PST)
Received: from debian.bg45.phnet (vpn-global-dhcp1-247.ethz.ch
	[129.132.208.247])
	by mx.google.com with ESMTPS id g22sm675519faa.41.2010.11.19.13.25.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 19 Nov 2010 13:25:50 -0800 (PST)
Message-ID: <4CE6EB4E.5060603@gmail.com>
Date: Fri, 19 Nov 2010 22:25:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.15) Gecko/20101030 Icedove/3.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTingGQGZcjzXf3qZVUwzB=iCUE8q5P87d+2mdcDW@mail.gmail.com>
In-Reply-To: <AANLkTingGQGZcjzXf3qZVUwzB=iCUE8q5P87d+2mdcDW@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEFA998A20E6FAFFED1D97748"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Key remapping changed between 1.98 and trunk ?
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
X-List-Received-Date: Fri, 19 Nov 2010 21:25:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEFA998A20E6FAFFED1D97748
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/19/2010 10:13 PM, Metatech wrote:
> On Fri, 12 Nov 2010 18:26:15, metatech wrote :
>
>  =20
>> set F1=3Dctrl-x
>> With grub 1.98, this works fine, but with grub trunk, this does not wo=
rk.
>>    =20
> I narrowed down the revision where the problem was introduced :
> revision 2784 works fine, but revision 2794 does not work (revisions
> in between have compilation errors).
> I computed the diff between both revisions but it's so big that I
> could not figure out why it changed.
>  =20
Just read the bottom of the screen in question
> Hope this helps.
>
> metatech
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



--------------enigEFA998A20E6FAFFED1D97748
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzm604ACgkQNak7dOguQgnNPAD7Bn+KtskTuFEpQ+onwD10LKlq
0+BthI9sbgI9xxXSSj0BAKLy0kBe1/FIrfDn6sa8juaHbCSys07ADm/RyWt+cS9c
=2OBI
-----END PGP SIGNATURE-----

--------------enigEFA998A20E6FAFFED1D97748--

