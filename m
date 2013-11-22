Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjndU-0004RX-5e
	for mharc-grub-devel@gnu.org; Fri, 22 Nov 2013 05:06:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjndM-0004R0-U0
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:06:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjndG-00008B-G5
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:06:44 -0500
Received: from mail-ea0-x234.google.com ([2a00:1450:4013:c01::234]:60537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjndG-000085-8I
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:06:38 -0500
Received: by mail-ea0-f180.google.com with SMTP id f15so409387eak.11
	for <grub-devel@gnu.org>; Fri, 22 Nov 2013 02:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=AMBViTeRTAnCjpEWwO305jHKg8+q7kGerdHwrpb9R40=;
	b=uz1d6sbaRaPvgxQU+uLoCWOGXkeIPCT6Du0qkOPW5d6R1V7bfw9tGi8MuLLuUd+g74
	7gmlbkcqWUsgPTo1vG7JnYpFBQTxMiUoPH9sJn0ebngwZn5nhPFaAjtY9zLBjjeg/b+w
	L9ZeqkwdZka1xMHHUfft/IqZ67svrb2GkOG4lqO+xAiFzM+wivLLKSokZiyuoBY8TQGu
	mJ8jCyY4Vfj72hHo2ZHeEVyWEICJo0TkygU8bNUZ1oBy64vTIzlkxLjE7gCV4qyWG13+
	TXsQbVXqF0QwKfYpmT7zpSA5GrB9r9igjF3SPnKBywcYw56y++HhWr3LUW8JBFGEAEXo
	CwXw==
X-Received: by 10.15.23.76 with SMTP id g52mr15846929eeu.2.1385114797525;
	Fri, 22 Nov 2013 02:06:37 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 44sm76950707eek.5.2013.11.22.02.06.35
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 22 Nov 2013 02:06:36 -0800 (PST)
Message-ID: <528F2CA2.6000908@gmail.com>
Date: Fri, 22 Nov 2013 11:06:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: jackie.huang@windriver.com
Subject: Re: [PATCH 2/2] grub-efi: allow compilation without large model
	support
References: <cover.1385113330.git.jackie.huang@windriver.com>
	<ad8e0d90b31413651a29270546493a6b3ce32865.1385113330.git.jackie.huang@windriver.com>
In-Reply-To: <ad8e0d90b31413651a29270546493a6b3ce32865.1385113330.git.jackie.huang@windriver.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2HODEQPSWVSJUTUVPSORQ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::234
Cc: The development of GRUB 2 <grub-devel@gnu.org>, dvhart@linux.intel.com,
	openembedded-core@lists.openembedded.org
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
X-List-Received-Date: Fri, 22 Nov 2013 10:06:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2HODEQPSWVSJUTUVPSORQ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.11.2013 11:00, jackie.huang@windriver.com wrote:
> +Upstream-Status: Inappropriate [compatibility]
Should be backport as I'm about to commit my patch upstream once I've
finished xen part and some documentation pertaining to introduced limits
(2GiB)


------enig2HODEQPSWVSJUTUVPSORQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKPLKoACgkQmBXlbbo5nOtEsQD/bRViFsdTy8e15dJpxQnDiN5k
Pgsy7bIeZlWvK+H0GEoA/1zlc5HUuN5fRf3xAPB3gUlDn88+bXk+Xt1o/ierxVPi
=mJq2
-----END PGP SIGNATURE-----

------enig2HODEQPSWVSJUTUVPSORQ--

