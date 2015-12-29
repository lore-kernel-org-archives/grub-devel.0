Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aDxu8-0006S9-7W
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2015 12:17:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDxu5-0006Rs-Hk
	for grub-devel@gnu.org; Tue, 29 Dec 2015 12:17:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDxu4-00072h-Oz
	for grub-devel@gnu.org; Tue, 29 Dec 2015 12:17:45 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:33568)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aDxu4-00072T-If
	for grub-devel@gnu.org; Tue, 29 Dec 2015 12:17:44 -0500
Received: by mail-wm0-x233.google.com with SMTP id f206so43944318wmf.0
	for <grub-devel@gnu.org>; Tue, 29 Dec 2015 09:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=fmYU/XGUIkP8vAZJV6fAbtDB4Zbo3SleKYQsUFPuGhs=;
	b=KVLdpRMWieyrF+JaBapRx9O6HQHFQFZVMej4TZCfxqYValik74PQtnBTpPASP3fr4Z
	bnid4X0b+Dydc4Sk4S9UE4gB94ukXBBDAiTF6WXrF1tdd2Lfa7DOt7E3LINj6qj5W7cT
	aPGhpw0Whgo4UtX55U74MGSJQIiZvm05CWDACGYe7p9HBPc4J0eD++th0k9kgzVgvnyL
	KdjkEmc/ZUr6iGiRkz/76F4VfMDJdm6GxuJrUM9LAMspoIAd69hwb4pgj34tPB6pToAL
	3NcdSQeTyyu7d2TYZasffTtFNrVC053+6cKK223oCJEZy8nXLK1tyfv8PNDe2R2128UU
	j2rA==
X-Received: by 10.28.216.211 with SMTP id p202mr20869095wmg.84.1451409464053; 
	Tue, 29 Dec 2015 09:17:44 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c2b:b80:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c2b:b80:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	e62sm53820822wma.11.2015.12.29.09.17.42 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 29 Dec 2015 09:17:43 -0800 (PST)
Subject: Re: grub causing NVDIMMs to be treated as normal memory
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
	<56567CC3.3040405@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE55713@G9W0745.americas.hpqcorp.net>
	<56573973.9060806@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE56257@G9W0745.americas.hpqcorp.net>
	<5657D4CD.7060205@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE575A4@G9W0745.americas.hpqcorp.net>
	<5658399A.8020101@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <5682C031.7000200@gmail.com>
Date: Tue, 29 Dec 2015 18:17:37 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.4.0
MIME-Version: 1.0
In-Reply-To: <94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="rj5IWp6wneAg1eUPD9mpEEaAJjeOtFcoS"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Tue, 29 Dec 2015 17:17:46 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--rj5IWp6wneAg1eUPD9mpEEaAJjeOtFcoS
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 28.11.2015 07:41, Elliott, Robert (Persistent Memory) wrote:
> If you can define a standard meaning for 16 and 20, that'd be more
> useful than marking them as OEM defined.  There will always be a mix
> of software that interprets it as unusable vs. follows this new
> advice.
16 would be "RAM holding coreboot tables as defined in coreboot lbio.h"
20 would be E820 counterpart of EFI_RUNTIME_SERVICES_CODE


--rj5IWp6wneAg1eUPD9mpEEaAJjeOtFcoS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlaCwDEACgkQmBXlbbo5nOuMKQEAheVgmMHO1BkJshFfSbUcghep
DMUtuKu1sISmSmbEVoIA/A8QigBkCYr5x7/6uHbe05tVZ5X1rFZ8fmEnmLzesz64
=uNux
-----END PGP SIGNATURE-----

--rj5IWp6wneAg1eUPD9mpEEaAJjeOtFcoS--

