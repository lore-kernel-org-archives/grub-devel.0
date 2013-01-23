Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Txub5-0007Q0-Hv
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2013 02:18:11 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Txub0-0007OP-WE
	for grub-devel@gnu.org; Wed, 23 Jan 2013 02:18:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Txuaw-00009Y-GQ
	for grub-devel@gnu.org; Wed, 23 Jan 2013 02:18:06 -0500
Received: from mail-ee0-f54.google.com ([74.125.83.54]:51243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Txuaw-00009A-92
	for grub-devel@gnu.org; Wed, 23 Jan 2013 02:18:02 -0500
Received: by mail-ee0-f54.google.com with SMTP id c41so3764391eek.27
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 23:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=yf2oVzMPTNbTmmCww9AMTvUH2s6aiT3dYWH3cVm31D8=;
	b=LMq10Fgvaxq/QPuGeqG1ibfVkldYDqHhaVUtWnaTzJkQTXj/Cnck6WHn62naLPecEw
	CKOo5oWvh2Nk41amgtW8Lw0Mh+G2DIZIQao3m+4jBvyG9ghVb5TD7wu0OBEI8m1CbpLW
	xZCAmueelW9v47e1UJ0TehwL05iV9ttUq4aZyaNoLoWF1O5p6hDpqkJITH1jlzGNuanY
	roMElqh1gfFN6Jnw3Wo0Oks6296fdH4KauaH8GCEOnTrh3AQUarqtRm9HOdiU9iuSz5q
	bfKzy0X2726eBv2aeJxkzhxeRNRpSThgjHeoKApTPbjMwbhOOl52x3klMX9sJM876CFH
	xJeA==
X-Received: by 10.14.194.4 with SMTP id l4mr1163216een.42.1358925481385;
	Tue, 22 Jan 2013 23:18:01 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id t4sm10510848eel.0.2013.01.22.23.18.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 22 Jan 2013 23:18:00 -0800 (PST)
Message-ID: <50FF8EA7.1070409@gmail.com>
Date: Wed, 23 Jan 2013 08:17:59 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
In-Reply-To: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0D5FEE8E52632DB02A8C1D01"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.54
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
X-List-Received-Date: Wed, 23 Jan 2013 07:18:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0D5FEE8E52632DB02A8C1D01
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.01.2013 18:44, Paulo Flabiano Smorigo/Brazil/IBM wrote:

> +  grub_ieee1275_open (device, &dev_ihandle);

Please don't open another handle. This can cause lockdown on some
platforms. Use the already available framework.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig0D5FEE8E52632DB02A8C1D01
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD/jqcACgkQNak7dOguQgnvyQD/aQEHzy1tXARyE+E7cUY1yGv/
OjfM1B1iHzt7PVUIPnkA/23yPnZDFsfJfqK8edxy+7Z6FwrZLUzl75xb/2NByZ7R
=Cp5O
-----END PGP SIGNATURE-----

--------------enig0D5FEE8E52632DB02A8C1D01--

