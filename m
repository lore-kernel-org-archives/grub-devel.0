Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pU7dK-0007lH-Q8
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 09:59:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1pU7dJ-0007kw-66
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:59:13 -0500
Received: from ionic.de ([145.239.234.145] helo=mail.ionic.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1pU7dG-0006xL-UU
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:59:12 -0500
Authentication-Results: root24.eu; spf=softfail (domain owner 
 discourages use of this host) smtp.mailfrom=ionic.de 
 (client-ip=185.102.219.38; helo=185.102.219.38.adsl.inet-telecom.org; 
 envelope-from=ionic@ionic.de; receiver=<UNKNOWN>)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ionic.de; s=default;
 t=1676905148; bh=txMcSBUhqXbq9y69Ku0pHPx9LuUMernfVvovXgm20TM=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=iscZPGRUGR52QxOfmJPT1GDAfmb0ojt508FI0z9Bn61itCAVIS6gj+2VP/v6s6JRb
 1EII0QLKNhkaDSIY8aMnyDT6XQ264Mrj3CVJZvJlmQbPdch01yLrSsyCfHh5rSwZA1
 +iw7abV6E2t7gZKcjfAlP0QTTzFyU4gMyuT/EL2c=
Received: from [172.22.111.213] (185.102.219.38.adsl.inet-telecom.org
 [185.102.219.38])
 by mail.ionic.de (Postfix) with ESMTPSA id 5FB3D1480EA9
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 15:59:08 +0100 (CET)
Message-ID: <f48a1253-25a0-cac1-d336-9a113d26bf83@ionic.de>
Date: Mon, 20 Feb 2023 15:59:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: Running bootstrap script fails on Debian unstable
Content-Language: en-US
To: grub-devel@gnu.org
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
From: Mihai Moldovan <ionic@ionic.de>
In-Reply-To: <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------4GNVqSWGb0JACX9CpJW8ULzy"
Received-SPF: pass client-ip=145.239.234.145; envelope-from=ionic@ionic.de;
 helo=mail.ionic.de
X-Spam_score_int: 11
X-Spam_score: 1.1
X-Spam_bar: +
X-Spam_report: (1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.09,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 20 Feb 2023 14:59:13 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------4GNVqSWGb0JACX9CpJW8ULzy
Content-Type: multipart/mixed; boundary="------------F0TdKMAQSeTb67Ee8c8u65HM";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: grub-devel@gnu.org
Message-ID: <f48a1253-25a0-cac1-d336-9a113d26bf83@ionic.de>
Subject: Re: Running bootstrap script fails on Debian unstable
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
In-Reply-To: <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>

--------------F0TdKMAQSeTb67Ee8c8u65HM
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

* On 2/20/23 15:26, John Paul Adrian Glaubitz wrote:
> [...]
>>
>> These are standard macros, so if autoconf cannot find them, something =
really
>> weird must be going on. You'll probably have to strace autoreconf to f=
igure out
>> what it's reading. Unfortunately, debugging autotools is a nightmare.
>=20
> Well, autoconf was changed in incompatible ways with version 2.70 and I=
 assume that
> this is the problem. See for example [1].

True, but I briefly looked up what changed and none of these core macros =
have
been removed or deprecated and the new, stricter quoting rules have also =
worked
before and grub has either been updated accordingly or almost almost used=

correct quoting from the beginning.

Given that those core macros are "possibly undefined", something else mus=
t be
going on. I'd check what autoreconf/autoconf reads.



Mihai

--------------F0TdKMAQSeTb67Ee8c8u65HM--

--------------4GNVqSWGb0JACX9CpJW8ULzy
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAmPzirsFAwAAAAAACgkQH9Yu2W4lOoeP
hhAA3y5Le/Fz4xJFwJu7oYaGCl6a++4FmAwSaGwoRJ4/q6N8LWoVTkpsyMSiFbVdn+bchnTFw7Sr
LiUOoERaZ1JLlDYReTEolHihvK6Zqjn//jF8fFBjaKrEIx/tVeLLsCbTThYNhG86bmvL3SaHbHI0
TRNHKxve9RjLWV8Glo15qTExAMYtHDVulvOokIqlQnCtsl09CPWwvMEHNXtF18nRBGKYA3ECO9Mu
l7Mm/e4VIDOVU34n72TdGbvT7NUkYVIp9KWKa9ocEUXhA3nHak6utz+mznWaG+jM62eP3lkerxRw
RubA6fxbvR8Oycr5hYh8CkGBIFfQEDIcVvTptNFZbi70Zh1x85jxYR+1UNVXo6DQzMEkxcIVUf0s
zXRfzyNHtY/8KrSgTQWHf9Sy0HXDDRedcy2QdBkB1p0Om079e2J15SG6hdyY6cGhWGlG7Dul09jK
kC12e1YFPptK4Q26Vby14jnLL8iOR70dUYext61V9hP0HVZz3RnZg2j5RAunUiJm/wZ7CrEKSEcv
zUSUzwPEFJBIkfAx2q8NxLI6Lw4WYOKtpFh6zCsiaFhx+pbk3HBkvpxT8j9eTXa8a4Ox2ia/Trc1
u9QL5ki2afb2DiqGnNwKbzt1QS7M1CpXeLZf2LZUtEQmfA9/mOAvR4IOvm0kI2helI0TiyksIJBJ
caY=
=M77V
-----END PGP SIGNATURE-----

--------------4GNVqSWGb0JACX9CpJW8ULzy--

