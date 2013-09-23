Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VO5YD-0006rt-SE
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 08:47:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO5Y3-0006qN-W4
	for grub-devel@gnu.org; Mon, 23 Sep 2013 08:47:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO5Xv-0001ED-Ix
	for grub-devel@gnu.org; Mon, 23 Sep 2013 08:47:31 -0400
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:58880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO5Xv-0001E3-BJ
	for grub-devel@gnu.org; Mon, 23 Sep 2013 08:47:23 -0400
Received: by mail-ee0-f42.google.com with SMTP id b45so1744071eek.1
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 05:47:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=OuponHpbu5ukBz5WCsABfCDSLWw4xdNtHYjyC63yzE0=;
	b=dhCnC21RtggM2OflrJZzHh2C9NwhzOPUs55MVa+t12ROQczzdTpD2iVWdkgNVoDFqU
	Bk2+lvCC+rA+Qp/VVjvHdtFxADc6RuiKy168Pr2jWGbHlKcmSnSHZ1YY0ys4yh3opSBX
	J3RZlSkMWIQHyHYzvN/GBieXutauqLKj/OJ9AMlb+36zMuZ9It6x+Zp2cjXB8eKBCPlr
	M3pjcXySCo6AFABuHe1OvfGinJfnWZj9ZsyrvnOKSsz2VVI/SzTZToQVHGejNppeAJTD
	XK9ECp1t2HFqgtALRAN5TmsLu1t3v85hIOpSuaEXOs0M8yu1gdXs4/YCB05MA03gmc77
	gbZw==
X-Received: by 10.14.183.2 with SMTP id p2mr5014636eem.44.1379940442462;
	Mon, 23 Sep 2013 05:47:22 -0700 (PDT)
Received: from [192.168.42.121] (246-236.197-178.cust.bluewin.ch.
	[178.197.236.246])
	by mx.google.com with ESMTPSA id i1sm41831353eeg.0.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Sep 2013 05:47:21 -0700 (PDT)
Message-ID: <52403845.9060005@gmail.com>
Date: Mon, 23 Sep 2013 14:47:01 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Re: Missing USB devices.
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C35E@corpappl747.corp.saab.se>
	<522231B0.8080106@volny.cz> <5222327B.7090103@volny.cz>
	<52225C41.2080509@volny.cz>
In-Reply-To: <52225C41.2080509@volny.cz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2FOKJPPCDFOCJCOLOMAHP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Mon, 23 Sep 2013 12:47:40 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2FOKJPPCDFOCJCOLOMAHP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 31.08.2013 23:12, Ale=C5=A1 Nesrsta wrote:
> -	  grub_boot_time ("Ownership of EHCI port taken");
> +	  grub_boot_time ("Ownership of EHCI controller taken");
This has to be after SMI_EN is written as writes to SMI_EN may cause SMI
which would take time and may cause trouble. Other than this go ahead
for the patch


------enig2FOKJPPCDFOCJCOLOMAHP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJAOEUACgkQNak7dOguQgn27gD/cQhDf27RL7d3I9cmqLcZA3Ht
ExarYKiRI/IlWv4oB6QA/1fhGQPdysn5d2Dt3UJARnC4WR3AN/Pd05Qik62clNW+
=QCnT
-----END PGP SIGNATURE-----

------enig2FOKJPPCDFOCJCOLOMAHP--

