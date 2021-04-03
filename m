Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lSoV6-0001eq-5w
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2021 18:12:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33180)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1lSoV4-0001ek-VG
 for grub-devel@gnu.org; Sat, 03 Apr 2021 18:12:15 -0400
Received: from ionic.de ([87.98.244.45]:35105 helo=mail.ionic.de)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <ionic@ionic.de>) id 1lSoV1-0003EM-Vo
 for grub-devel@gnu.org; Sat, 03 Apr 2021 18:12:14 -0400
Authentication-Results: root24.eu; spf=softfail (domain owner 
 discourages use of this host) smtp.mailfrom=ionic.de 
 (client-ip=217.92.117.31; helo=home.ionic.de; 
 envelope-from=ionic@ionic.de; receiver=<UNKNOWN>)
Received: from [192.168.0.46] (home.ionic.de [217.92.117.31])
 by mail.ionic.de (Postfix) with ESMTPSA id 576CA4F0009B
 for <grub-devel@gnu.org>; Sat,  3 Apr 2021 22:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ionic.de; s=default;
 t=1617487923; bh=wcHDlbu9d6e3DQRuAmh7EwrosfRQoHrvTrRh3VhN7+E=;
 h=To:References:From:Subject:Date:In-Reply-To:From;
 b=IoO7U70YjGHPiu9WHG09JwrEEZ0P6Ap5jC70VKz+iImahxa5rJIBUcl5vLNehj8Yk
 Te6M9dNTTFJaaX5IuqFo1DWjVMEafly0bcUoYSf92snUQ2f/bGGaMGx9VETeOvHV5o
 rVBw/zJtf/HYKi31m1F11mTSOwyovHzaacCEGGDQ=
To: grub-devel@gnu.org
References: <20210403133333.25955-1-rosen644835@gmail.com>
From: Mihai Moldovan <ionic@ionic.de>
Subject: Re: [PATCH 0/1] PRI* translation issues.
Message-ID: <6e0264a8-68b7-d9a5-29f9-a3a0f83c6d46@ionic.de>
Date: Sun, 4 Apr 2021 00:12:02 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
MIME-Version: 1.0
In-Reply-To: <20210403133333.25955-1-rosen644835@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="R5ta1nlaKzxs1O36LWlPy602imUQqBEbT"
Received-SPF: pass client-ip=87.98.244.45; envelope-from=ionic@ionic.de;
 helo=mail.ionic.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 03 Apr 2021 22:12:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--R5ta1nlaKzxs1O36LWlPy602imUQqBEbT
Content-Type: multipart/mixed; boundary="Gu5g6emDuxwchIyQDJ77YUQayVzFribhk";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: grub-devel@gnu.org
Message-ID: <6e0264a8-68b7-d9a5-29f9-a3a0f83c6d46@ionic.de>
Subject: Re: [PATCH 0/1] PRI* translation issues.
References: <20210403133333.25955-1-rosen644835@gmail.com>
In-Reply-To: <20210403133333.25955-1-rosen644835@gmail.com>

--Gu5g6emDuxwchIyQDJ77YUQayVzFribhk
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

* On 4/3/21 3:33 PM, Miguel =C3=81ngel Arruga Vivas wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
> I have some doubts regarding this acryonym:
>=20
>> Could you add your SOB here?
>=20
> I added a description of the change there too instead of only making
> the reference to the manual, but certainly I don't know what SOB means
> in this context, sorry. :-(

SOB means Signed-Off-By. See the -s flag to git-commit(1).


Mihai


--Gu5g6emDuxwchIyQDJ77YUQayVzFribhk--

--R5ta1nlaKzxs1O36LWlPy602imUQqBEbT
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAmBo6DIFAwAAAAAACgkQH9Yu2W4lOofA
wg/+NflRflALFnwuNVDzkzUEfVZvIot+YVbwsWHLef35Y/Nt2Aep3d73hTihweU2v8FJjTnYqsGb
KzbAT24R0Afz1GRgM6WBx59RQv+jh5dxHywMVyocPNl30LIOiBTgimn7XRM4Hfh78gMoxjEUY3Qh
Mtth98bzpZwwi9Mgf2AgPIMq+CCTknA/ATxHSwKov86XdRuazljR5V0rlvq/ui70Hr50aJmsZjQg
3hHX2YNJvpf0rUDf/iYa+PZA2w9DB5Sqyhln6nTiUaQsePjss+fYFrz61LUZtQbKdW/7/UgDoCCk
TPSKqdtHqxJ7y7eFI0Mxhly44Z98K0rmDIXoY9txwHI6Ahf5ZIGpnjSzPbeCbNgMolpRxIsv8w7A
79xDuDLmQy+X8sRA7vM+urEP58FIuPZtdw3PSdWJvx230ckEEp7xOmlZHZpkRwziLd04AQ1+0UEz
SsN12+8toY06c/OlE+ZIjXItihXvbVeSrOmfa4NvfUSWZne93xvtT3hLaZBQWwdzdjCgt2bMPSF6
DJMQHzJpcGtfcsR/D2Ah+5nRq0Z4fGLtfdWyQhEH28MpXD75Wqg35is0+4er8Qio6fYAL59Zl3m+
DnwOAojglJKPHwgwh0nKEWZClcXZnkPA1qzVFwjejSfUXWR6A4ozS+4WLUcMJyD//mHCFlYi7mpr
t2k=
=X7bV
-----END PGP SIGNATURE-----

--R5ta1nlaKzxs1O36LWlPy602imUQqBEbT--

