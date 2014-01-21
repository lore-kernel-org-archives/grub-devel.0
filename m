Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5WUz-0000oq-9V
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUp-0000Us-8v
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUg-00073s-Ry
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:43 -0500
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:65377)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUg-00073c-Lm
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:34 -0500
Received: by mail-ee0-f41.google.com with SMTP id e49so3922977eek.0
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 00:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=RqjgTslkR6tg1e9pfVloc6/ElnFO2xEEFnqfiQgCIaU=;
	b=ju8ySxvB+YKHnhNZ0h6J/HtcPF50oocHqfhCvrFU2bYFZiuyzOM3B1Gz40HL7/jqjK
	+r/GHp7Oy94oV3/HX0qlyJml/tdTgZRfbCQ2yj2nEV53jkLCohibe1lqwc2l7ytZU5uT
	qEIDAJ5M/GzZABkqtvxzJdBdKO56MXYzmnC9+Ec8tc4RK98iFS/aOqCmf/zXk20xKweK
	zHZMXxzjebifE3awpGVJZ1vCbK4hdpqBEI3f/0pRBjZpZfU0m+h7Zq/rI8l6YkXD/8P6
	QTh/mgEzWZn6XtglVoiCDzgl7zsJmQXIXy7ja//BvWuToorBOG4aeoFWwrKqmKBMfpZH
	R5zQ==
X-Received: by 10.15.110.8 with SMTP id cg8mr22300231eeb.42.1390292133895;
	Tue, 21 Jan 2014 00:15:33 -0800 (PST)
Received: from [192.168.42.236] (83-224.197-178.cust.bluewin.ch.
	[178.197.224.83])
	by mx.google.com with ESMTPSA id 46sm11958239ees.4.2014.01.21.00.15.32
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 00:15:32 -0800 (PST)
Message-ID: <52DE2B3E.3060707@gmail.com>
Date: Tue, 21 Jan 2014 09:09:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>	<20131014092807.6917958c@opensuse.site>	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>	<525C4615.5080803@gmail.com>	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>	<20131016065045.51027e72@opensuse.site>	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>	<526DB36A.7090201@gmail.com>	<20131219201350.289470c7@opensuse.site>	<52B3376A.7030301@gmail.com>	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>	<52B4364F.9020900@gmail.com>	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>	<52B90B83.3090104@gmail.com>	<20140110222338.02c17964@opensuse.site>
	<CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
In-Reply-To: <CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="QM5vFRQdHr4BHXeDSIE3lNS2VpPqeFTFs"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Tue, 21 Jan 2014 08:15:52 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--QM5vFRQdHr4BHXeDSIE3lNS2VpPqeFTFs
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.01.2014 06:05, Michael Chang wrote:
>   --split --run=3D10_linux,20_linux_xen
You shouldn't assume that only files you installed are the ones
available. E.g. memtest adds its own config to /etc/grub.d. To disable
os-prober use GRUB_DISABLE_OS_PROBER


--QM5vFRQdHr4BHXeDSIE3lNS2VpPqeFTFs
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLeKz4ACgkQmBXlbbo5nOvMIQD+PktG1BUgZrxa8oMrC8H7U9nn
BQJzPWbGAjQLMyG+wHoA/3Xipd4iXWO8UXukP+IxJHanonPTSJIu/47aLEXgfHrF
=Y7Yd
-----END PGP SIGNATURE-----

--QM5vFRQdHr4BHXeDSIE3lNS2VpPqeFTFs--

