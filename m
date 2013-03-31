Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMHKg-0006Me-KA
	for mharc-grub-devel@gnu.org; Sun, 31 Mar 2013 08:25:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58072)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMHKX-0006Ly-Kn
	for grub-devel@gnu.org; Sun, 31 Mar 2013 08:25:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMHKT-0003XW-0q
	for grub-devel@gnu.org; Sun, 31 Mar 2013 08:25:49 -0400
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:50806)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMHKS-0003XG-MG
	for grub-devel@gnu.org; Sun, 31 Mar 2013 08:25:44 -0400
Received: by mail-ea0-f178.google.com with SMTP id o10so745179eaj.23
	for <grub-devel@gnu.org>; Sun, 31 Mar 2013 05:25:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=IPE7aQkqcnQbkoyxwpqSXC8uiSi1CfIyjcpDpUw3VMs=;
	b=U48hpbGpTvR9VHuYGQHoKs7+F07JMXNJnvluh/aGF/XpmNC5bpBxLBiaQXc/KaDfuD
	u5U5Th2j26JeolQzPLRGvGn8P23s69RCUWBdSryJg1D9bqdw7k4nWDPWuP1tWWYNeITX
	S+rYGvPlZwhre8ccChXchWSibM/KRYLkJSCHoxTg2wBfkhdalWngBxw6fyYeobiY/qWn
	ZMWoY6Q4ETQhiV0iPwbSoJOohW4EF1c3n9Tn7tDrum/0hIGO2FDLe9lCLxZNUHxcOnHv
	AnwAzlB4qh705SelFoId+exT7SvNYacBaRCxhgr9KtEQPbYkaiSOPAtrE/oZhj/FD+Kf
	t69A==
X-Received: by 10.14.193.134 with SMTP id k6mr27067453een.37.1364732743849;
	Sun, 31 Mar 2013 05:25:43 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id 3sm15314953eej.6.2013.03.31.05.25.42
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 31 Mar 2013 05:25:43 -0700 (PDT)
Message-ID: <51582B3F.5030004@gmail.com>
Date: Sun, 31 Mar 2013 14:25:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub verify module failed to verify a signed file
References: <5BA5293F2AE26249A73BD98C735FBBD0043E8F1358@sxnghq01-v>
In-Reply-To: <5BA5293F2AE26249A73BD98C735FBBD0043E8F1358@sxnghq01-v>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBA5A222966CA0D3235D5279D"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Sun, 31 Mar 2013 12:25:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBA5A222966CA0D3235D5279D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Only DSA is supported for now and your key is RSA.


--------------enigBA5A222966CA0D3235D5279D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFYK0UACgkQNak7dOguQgnVewD+Pl4AIcgvbAbJNu7HqDXWTBpy
vdFCpyS1dS8Gg8EbC7EA/1W1LbGGsfKiQLTQk3gIaIh16OEZvfvcEjmzeqvOI882
=E0dJ
-----END PGP SIGNATURE-----

--------------enigBA5A222966CA0D3235D5279D--

