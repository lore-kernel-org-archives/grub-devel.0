Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SpyQQ-00076K-OE
	for mharc-grub-devel@gnu.org; Sat, 14 Jul 2012 05:14:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44429)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SpyQO-00076D-62
	for grub-devel@gnu.org; Sat, 14 Jul 2012 05:14:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SpyQN-0004jX-BE
	for grub-devel@gnu.org; Sat, 14 Jul 2012 05:14:04 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:40075)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SpyQN-0004jT-3x
	for grub-devel@gnu.org; Sat, 14 Jul 2012 05:14:03 -0400
Received: by weys10 with SMTP id s10so2130390wey.0
	for <grub-devel@gnu.org>; Sat, 14 Jul 2012 02:14:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=qfTcwDdeQ6BaOA3OlY/zVtuLm0pTANYaOBLv7Pmy/FY=;
	b=ARC5L17fKE3o/gZU8ddagFwrm8mWf5wFMRlS+yXnAejG42jEbJ2DqF3ucFbds6+8hi
	pXUt18ZAzplCJRxY8s1F4cfWs7j+o3nNzJ8fX/nfMT6SVwwWFrvJWtcl+7Hs2xiRGt2W
	cRRvd6L1SkgwvC5nsixBD/qMrmdhFCfTyTpVNfTjnHZ042zKcbjN7Z5xZxODgVUYK7P8
	LoLIfHNP3G9/uJ5+q1GxFIQk9ozfTsyRcP+kocfQDEz9OxIY/duD0p/fFPwRzWr3s2MH
	R6Co2qI9VOQKvtNuCw2NPPTdD3eHvCUJZ3OmXpXYxAvmKrFqnoBdLHy7tvbJn/CMK3ag
	j6Iw==
Received: by 10.180.93.68 with SMTP id cs4mr4111838wib.14.1342257241611;
	Sat, 14 Jul 2012 02:14:01 -0700 (PDT)
Received: from debian.x201.phnet (209-45.79-83.cust.bluewin.ch. [83.79.45.209])
	by mx.google.com with ESMTPS id h9sm8269390wiz.1.2012.07.14.02.14.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 14 Jul 2012 02:14:01 -0700 (PDT)
Message-ID: <50013858.6050301@gmail.com>
Date: Sat, 14 Jul 2012 11:14:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 4/5] Migrate PPC from Yaboot to Grub2
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
	<1341864150-9588-4-git-send-email-jslaby@suse.cz>
In-Reply-To: <1341864150-9588-4-git-send-email-jslaby@suse.cz>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig50B928FC650C79884BC9AB26"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sat, 14 Jul 2012 09:14:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig50B928FC650C79884BC9AB26
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.07.2012 22:02, Jiri Slaby wrote:

> From: Mark Hamzy <hamzy@us.ibm.com>
>=20
> Add configuration support for serial terminal consoles.  This will set =
the
> maximum screen size so that text is not overwritten.
>=20

This isn't needed with GRUB 2.00 since it automatically detects serial
console and uses 80x24 in this case.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig50B928FC650C79884BC9AB26
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlABOFgACgkQNak7dOguQgkhXQD/R7z1blpcuBzflEU4G7bdq43o
TaJKe/+4V7fU7Ux2/TwBAL2zN0TsAvNgsaluuT+RAY5Qu53jf1patOl/JVSsWQ8T
=mzIu
-----END PGP SIGNATURE-----

--------------enig50B928FC650C79884BC9AB26--

