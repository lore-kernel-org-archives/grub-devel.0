Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnXZa-0002cX-5G
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 12:46:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55655)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnXZQ-0002cH-5S
	for grub-devel@gnu.org; Mon, 02 Dec 2013 12:46:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnXZH-0007HO-Nc
	for grub-devel@gnu.org; Mon, 02 Dec 2013 12:46:08 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:42534)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnXZH-0007Gx-94
	for grub-devel@gnu.org; Mon, 02 Dec 2013 12:45:59 -0500
Received: by mail-ea0-f181.google.com with SMTP id m10so9444412eaj.12
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 09:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=QPj6PitllVfD2/yCZ+seBGK9aGY688kzjE5OjV/D6Tk=;
	b=FiExK4/xn6RoI8g9YkoUe4djfmJmRayfFmDQ3H21eI650TKiJzeXW8C5v69OvprWVe
	OHIXc+5+DfhT+cU7Amr7NbWouJTXVRS0KDB7S+yRk4sMVnBGZh/ubJlhKBxe9GMoQ3nI
	z23VN3sYdhswE8/jWMB2mB+N9pUIH4Cpnn+jbVsfGqRtA5A1DhD3Uanc6BWSNySkfIpr
	nsWnaBlctNlpg6l7ktlM+abAqlIiedFaaOqxi5qicM5plu5aGg4EHHTL6v2y4BTKYrFU
	kyIK3v0oobljj5yyHSlXOlA4Z5wk+CUEFl2/VpjfY0hqwPL109I7QHH3Bt+ndwq93sOB
	ZgTw==
X-Received: by 10.14.220.129 with SMTP id o1mr709589eep.85.1386006358374;
	Mon, 02 Dec 2013 09:45:58 -0800 (PST)
Received: from [192.168.42.154] (39-225.197-178.cust.bluewin.ch.
	[178.197.225.39]) by mx.google.com with ESMTPSA id
	b41sm49885418eef.16.2013.12.02.09.45.55 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Dec 2013 09:45:57 -0800 (PST)
Message-ID: <529CC74C.2060903@gmail.com>
Date: Mon, 02 Dec 2013 18:45:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH, RFC, RFT] ARM relocation fixes
References: <529AD1E8.8010305@gmail.com>
	<20131202105330.GA24997@rocoto.smurfnet.nu>
	<529C6820.9090902@gmail.com>
	<20131202112846.GC24997@rocoto.smurfnet.nu>
	<529C7305.5070002@gmail.com>
	<20131202133051.GE24997@rocoto.smurfnet.nu>
In-Reply-To: <20131202133051.GE24997@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2IFVKETHDFDRWDIUXURGL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Mon, 02 Dec 2013 17:46:16 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2IFVKETHDFDRWDIUXURGL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.12.2013 14:30, Leif Lindholm wrote:
> My default ARMv7 UEFI build fails to grub-install with
> /work/local/grub/uefi/sbin/grub-install: error: bl/b.w targettting ARM.=

This is a problem because of asm functions which are always ARM and gcc
uses bl to jump to them from thumb that an't be satisified. I wonder if
it's better to add veneers to mkimage or to add explicit thumb interwork
to all asm functions like I did in my other patch. In my local build
I've cheated by decraling all those functions with __attribute__
((long_call)) but it's probably not right solution so I didn't commit it.=



------enig2IFVKETHDFDRWDIUXURGL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKcx0wACgkQmBXlbbo5nOsQaAD/XfO6jqgT1w8Wj5TD8ouWAGTG
V8BaebmgUdRmOBKGWVsA/Rgz4r7C8kpqURdKz6OdfAsmWWhRdU+ta0b/inWzHEXj
=moN/
-----END PGP SIGNATURE-----

------enig2IFVKETHDFDRWDIUXURGL--

