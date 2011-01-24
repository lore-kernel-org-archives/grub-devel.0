Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhPqe-0002Cx-2L
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 12:05:00 -0500
Received: from [140.186.70.92] (port=58569 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhPqa-0001rx-05
	for grub-devel@gnu.org; Mon, 24 Jan 2011 12:04:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhPq7-00048u-SB
	for grub-devel@gnu.org; Mon, 24 Jan 2011 12:04:29 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:52818)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhPq7-00048b-HI
	for grub-devel@gnu.org; Mon, 24 Jan 2011 12:04:27 -0500
Received: by wyj26 with SMTP id 26so4657992wyj.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 09:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=ArIaCtFIbeH1Q9Wxzc/rCd2Dr1GSHz38VpT88xhK0NY=;
	b=n2iHvrJBWPsa9k8SD/uxiChezFQ8dd8k1OXK2Sk+1Okl3XAhc7vcJBeLcj/HW0+jXZ
	x990Q6CB0F36RzPhLmIXXeVevyzhGK/K20yKbC9RGnAYRTtGYw8tNZo/oJCwYqztvtaG
	2SoRKS1opC8i+sHI528k3Rtqg9RYAOUukPALU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=CeG2qc0PKkZjS/nN2BwrNzWR6IRZOCxHjn6CU6nuYfbyGEkzHq6svpPvDwsmwBIVYw
	VypJc+kzKwXZSxSe+u+otx7s64b0yS++k8PP/ecSJGcuWp1db0ScRJjoaft49fW9qaxw
	4s9EKUtUNKTQmyZNgFIftetlNZquFO5YOLhOM=
Received: by 10.216.166.67 with SMTP id f45mr423442wel.112.1295888666719;
	Mon, 24 Jan 2011 09:04:26 -0800 (PST)
Received: from debian.x201.phnet (gprs45.swisscom-mobile.ch [193.247.250.45])
	by mx.google.com with ESMTPS id 7sm6667942wet.24.2011.01.24.09.04.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 24 Jan 2011 09:04:25 -0800 (PST)
Message-ID: <4D3DB112.2000008@gmail.com>
Date: Mon, 24 Jan 2011 18:04:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
In-Reply-To: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCDECFDC2087F23AAAEA492B4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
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
X-List-Received-Date: Mon, 24 Jan 2011 17:04:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCDECFDC2087F23AAAEA492B4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/24/2011 04:43 PM, Alberich de megres wrote:
> Hi again!
>
> I'm trying to set up a theme on grub 1.99
> But i cannot get nothing more than the usual text baset menu.
>
> I tired setting GRUB_THEME,  set theme=3D"path_to_theme.txt", end some
> other but nothing happened.
>  =20
You need to activate gfxterm as well:
GRUB_TERMINAL_OUTPUT=3Dgfxterm
> Can anyone pointme how to load themes on grub?
>
> thanks!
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



--------------enigCDECFDC2087F23AAAEA492B4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk09sRIACgkQNak7dOguQgmU/AEAhnguyv/6d3aENh5qARJn5YdD
6CCGzjWOVkX5cZA1DtMA/ipqfJeBHlxxamcbRuvOsqtFbwpyMhmWU/ZFOfrOPYSp
=/g8K
-----END PGP SIGNATURE-----

--------------enigCDECFDC2087F23AAAEA492B4--

