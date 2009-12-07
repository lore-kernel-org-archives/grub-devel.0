Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHloy-0000lQ-92
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 17:12:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHlou-0000fk-TG
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:12:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHlop-0000X2-FP
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:12:39 -0500
Received: from [199.232.76.173] (port=48260 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHlop-0000Wk-BS
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:12:35 -0500
Received: from mail-ew0-f215.google.com ([209.85.219.215]:40345)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NHlop-0003iw-99
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:12:35 -0500
Received: by ewy7 with SMTP id 7so6360160ewy.32
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 14:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=pkh2nfn9RYA+PHefQsagP6efWEbbjMTleKQBhIayNh0=;
	b=WGKvD1dLc5Fq/vGOm42NAS70/8vAxSTT2wQK1ZS23qBSlbE2ngF/jFhGP7VrDYSng6
	r6gr7tCFDbS1xtv986v6ekYGi8KLbiecbOY4zEL9LPsKqs97/oCmJ9CZVA3D1VNNylja
	oeAkIMMDxpzdbQs7zdCYXptKiFlqlFiNpMZ/0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=W/qVu4lD0+gADNsjl9By8JJohbchUOKmGamRgTSZnFi3qlgJxDQcPtPdCpg+1Pya5W
	heh1pZlhXcGQ1y13JwbuC4wX1jHTeT7tPKPJYlgk3mtIkzb0xalh6ySoyNewkh1GX5BF
	RCLRcWe1N8QQEEjy/uadvnuFtH5yaraO6xf8Q=
Received: by 10.213.2.84 with SMTP id 20mr7546338ebi.46.1260223954047;
	Mon, 07 Dec 2009 14:12:34 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 14sm3662611ewy.15.2009.12.07.14.12.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Dec 2009 14:12:33 -0800 (PST)
Message-ID: <4B1D7DC6.6070604@gmail.com>
Date: Mon, 07 Dec 2009 23:12:22 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B1D3D7E.5000909@gmail.com> <20091207192128.GG6439@riva.ucam.org>
	<4B1D6563.3000807@gmail.com>
In-Reply-To: <4B1D6563.3000807@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigAED386032D7C7354D05410AA"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Mon, 07 Dec 2009 22:12:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigAED386032D7C7354D05410AA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs wrote:
>
> I'm not sure GRUB uses or needs the output of config.rpath.  I was
> just suppressing a warning.
>
Just suppressing warning is a wrong approach. If warning is there it
usually means there is a reason for it. And the reason should be
corrected, we shouldn't just silence the warning. It's better to leave
the warning if you're unsure how to fix its reason.
> I think I could print out a message to ignore the spurious warning.
More output will only worse the situation.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigAED386032D7C7354D05410AA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksdfcwACgkQNak7dOguQgnOpgD/aEiBomeme1DkLYspOSgTTLmf
4Pb6n9ZK8OToY6s5BOgA/30OVURPyE71yPf6vzXotiOHRVR+RAVGZyyLGDn9/e9L
=z3jQ
-----END PGP SIGNATURE-----

--------------enigAED386032D7C7354D05410AA--


