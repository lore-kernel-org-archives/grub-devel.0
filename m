Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WYMPF-0006Xm-Cb
	for mharc-grub-devel@gnu.org; Thu, 10 Apr 2014 17:21:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54688)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WYMP4-00062m-BZ
	for grub-devel@gnu.org; Thu, 10 Apr 2014 17:21:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WYMOv-0002bc-0h
	for grub-devel@gnu.org; Thu, 10 Apr 2014 17:20:58 -0400
Received: from mail-ee0-x231.google.com ([2a00:1450:4013:c00::231]:50320)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WYMOu-0002bV-Pn
	for grub-devel@gnu.org; Thu, 10 Apr 2014 17:20:48 -0400
Received: by mail-ee0-f49.google.com with SMTP id c41so3474918eek.36
	for <grub-devel@gnu.org>; Thu, 10 Apr 2014 14:20:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=82BDZtd+1KfHzUb0xLYU/25opcuPzJBEhEXM9cdHAo0=;
	b=nO0yBz+9qwTyhsBpU+8t+W4Lgh0kX8A3rKT+yvbGOxoRcSrQ2OM2/cOaRms/N9gqgK
	t4sxo2PtMBx/JK98BSoY49HjioP8Plm5iF8WrqUbaVRppcquIZigFCFXYQgaYetymjYs
	o3m+u6d3kSJnoW+/8iAwoN7wtWJkF7eDTpi7ZBAcGxHidaJAkSicH4T9Mv6Wm5PADc5B
	z+qQtBAXRmrbSyHZtC1xY04iy8VcX3nqIHQ1YyAx63ke/Mw7V/sX+Rm/ITH4d1T/vRWr
	yLMxD1/zftDbhnfYd1IgtOWV2xD4KrMn2Pq4dhsRG+AHbQ/6qLSdjHE2weJ23/kndAqw
	1zQQ==
X-Received: by 10.15.33.136 with SMTP id c8mr3473759eev.111.1397164847527;
	Thu, 10 Apr 2014 14:20:47 -0700 (PDT)
Received: from [192.168.42.200] (29-236.197-178.cust.bluewin.ch.
	[178.197.236.29])
	by mx.google.com with ESMTPSA id a4sm12702626eep.12.2014.04.10.14.20.45
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 10 Apr 2014 14:20:46 -0700 (PDT)
Message-ID: <53470B1D.5090908@gmail.com>
Date: Thu, 10 Apr 2014 23:20:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.4.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Patch to compile grub2 with Apple compiler
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<534301C7.9060306@gmail.com>	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
	<FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>
In-Reply-To: <FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="uORt2LhXDtexS3i81JAdkaxQXaK8KuFaO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::231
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
X-List-Received-Date: Thu, 10 Apr 2014 21:21:07 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--uORt2LhXDtexS3i81JAdkaxQXaK8KuFaO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.04.2014 13:11, Yves Blusseau wrote:
> Is this patch ok ?
> Is yes can i commit it ?
>=20
Did you test it?
And no, patch is not ok. It's my patch with your name stuck on it. Never
ever put your name on someone else's patches it's plagiate.


--uORt2LhXDtexS3i81JAdkaxQXaK8KuFaO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNHCykACgkQmBXlbbo5nOvIgAD7BAlMWJHqHY/OpVZ3/HdINwDw
zD+czm5g/V8Zo2ig2DEA/3IF6Tm+Qfwz7SYFcxtxF8h52zfS/FTvvL0p8Em8WKxO
=T5JC
-----END PGP SIGNATURE-----

--uORt2LhXDtexS3i81JAdkaxQXaK8KuFaO--

