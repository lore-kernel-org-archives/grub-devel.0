Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhhI2-0001Dm-Ke
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 06:42:26 -0500
Received: from [140.186.70.92] (port=59196 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhhHy-00018I-Vo
	for grub-devel@gnu.org; Tue, 25 Jan 2011 06:42:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhhHv-00073B-Dn
	for grub-devel@gnu.org; Tue, 25 Jan 2011 06:42:22 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:56304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PhhHv-00072x-8k
	for grub-devel@gnu.org; Tue, 25 Jan 2011 06:42:19 -0500
Received: by wyj26 with SMTP id 26so5802177wyj.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 03:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=+suFJAc4y+o/G1iXcKqQbtAz0sTK/xRLeiA1VdL16a0=;
	b=WEDvlzaMI2NRkhkqfQ60DsGgcdCas0h/UKMNBy52iMqxftbgle0AaOjPGnt+lKTyMK
	2gMLUoS84YrcyN8n7FUP+XS9M9Efo/emh2HDkaNH2aWcgyGqoV1KGjtUZOpeS1meE3zZ
	mLD/2G3svUAZbvVLiW5B8YJlWTNW2oo3XN7wY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=NQPXvAl/LLW39Y4YfCwDZBRjQB0EmoQp9tLDYv6hbqwA/IyaqAX4j/rasBoP7fBBNh
	ZtfYJ7GDZypubT+XtZypgPBaPQIdDjNd7uJS+r+9sWM32d9n+yarYXvvoBlg/XFFa7ml
	BMofAQdRjft/Wy6OH7KiSg+bq4N/TNzL0ttqA=
Received: by 10.227.129.79 with SMTP id n15mr5688432wbs.134.1295955738195;
	Tue, 25 Jan 2011 03:42:18 -0800 (PST)
Received: from debian.x201.phnet (hpx-public-dock-196-dhcp.ethz.ch
	[82.130.83.196])
	by mx.google.com with ESMTPS id f52sm7112609wes.35.2011.01.25.03.42.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 25 Jan 2011 03:42:17 -0800 (PST)
Message-ID: <4D3EB711.2070906@gmail.com>
Date: Tue, 25 Jan 2011 12:42:09 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinL5ytCsD-a112pXuXSq6DS3O5zFn9Lof2j+jaW@mail.gmail.com>	<4D3D9345.7000204@gmail.com>	<AANLkTi=QLe3LTZD+aWb7ZscscknmwTsCYF93Z1xOKO2D@mail.gmail.com>	<4D3E766D.9050307@gmail.com>
	<AANLkTin+OJcpaPMz68HTB6r=RNRC0DhSvmUnF8UPj=VD@mail.gmail.com>
In-Reply-To: <AANLkTin+OJcpaPMz68HTB6r=RNRC0DhSvmUnF8UPj=VD@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0F5AB874903F6A8BEC0C2DDA"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding writing into raw file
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
X-List-Received-Date: Tue, 25 Jan 2011 11:42:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0F5AB874903F6A8BEC0C2DDA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/25/2011 11:34 AM, Gnanasekar Loganathan wrote:
>     if(grub_disk_write(disk, part_start, 0, SECTOR_SIZE, nvbuf) ) {
>  =20
Writes as well as reads are to partition, not to entire disk erand so
are the sector numbers

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0F5AB874903F6A8BEC0C2DDA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0+txEACgkQNak7dOguQglqhgD9E+v925Nzb+YRnstx2w8B1ddy
7mf9Hs+dB6/lupaCPYsBAIYZSdb+g/6qGMghn0xCoDK1lEOTP6NjRaQvvB33yjkF
=HKSw
-----END PGP SIGNATURE-----

--------------enig0F5AB874903F6A8BEC0C2DDA--

