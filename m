Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLuxV-0003KC-9E
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2011 06:55:45 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58707)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLuxR-0003JF-PJ
	for grub-devel@gnu.org; Thu, 03 Nov 2011 06:55:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLuxQ-000451-Ld
	for grub-devel@gnu.org; Thu, 03 Nov 2011 06:55:41 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:39415)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLuxQ-00044w-Gj
	for grub-devel@gnu.org; Thu, 03 Nov 2011 06:55:40 -0400
Received: by wwf27 with SMTP id 27so425572wwf.0
	for <grub-devel@gnu.org>; Thu, 03 Nov 2011 03:55:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=q/7kOh8IIO9yXytPn3LZa6pBGTQKtdluZKA5DrkDFA0=;
	b=f6y21f0BeVEWryYkRKAF5KPCfyILMYB/AzVauvl+IvaxuYjwFJMsTGBXxkFNldCcR7
	XTNqDgPTdysyb3+7/ZiS7FAtDaouztb/qN/yT+whOM0aRNUapRuCSIYmfpFCO0kDgeDP
	S/w78gh/EyAKGPN2IMlEhswf7eDZMhHg4QaLA=
Received: by 10.216.159.146 with SMTP id s18mr7246559wek.93.1320317739564;
	Thu, 03 Nov 2011 03:55:39 -0700 (PDT)
Received: from debian.x201.phnet (gprs13.swisscom-mobile.ch. [193.247.250.13])
	by mx.google.com with ESMTPS id
	a27sm9425817wbp.16.2011.11.03.03.55.37
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 03 Nov 2011 03:55:38 -0700 (PDT)
Message-ID: <4EB27328.4090804@gmail.com>
Date: Thu, 03 Nov 2011 11:55:36 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: luks testing and source deb pkg
References: <4EB0792D.6060701@canonical.com>	<CACB1AetBp9qjqaMWL3fpYeX-XaO3gFMJCOmauBHQH1=3B0OKWw@mail.gmail.com>	<4EB18C9B.7020407@ubuntu.com>
	<CACB1AevF1npM7KMDfP+QmwpvWXw-976pnvj5r+6noCduCQqE9w@mail.gmail.com>
In-Reply-To: <CACB1AevF1npM7KMDfP+QmwpvWXw-976pnvj5r+6noCduCQqE9w@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig57408FF1D6169CD09E662337"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Thu, 03 Nov 2011 10:55:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig57408FF1D6169CD09E662337
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.11.2011 07:47, Lukas Anzinger wrote:
> Do you mean the core.img created from the latest revision without any
> modifications?
No, I mean to send to me a LUKS image with which GRUB2 doesn't work.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig57408FF1D6169CD09E662337
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ycygACgkQNak7dOguQgnEuQD/QG5Za6o05gU0/E9JBmi1URoX
CaqSwpiEZox/Sy/yZAcBAJjW78bmHi1t2PCx6xIpzwfOMuzXFlvGqTcyy6AypoU6
=Bqdo
-----END PGP SIGNATURE-----

--------------enig57408FF1D6169CD09E662337--

