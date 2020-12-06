Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kluDY-00016y-0E
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2020 08:36:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51378)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kluDW-00016S-I1
 for grub-devel@gnu.org; Sun, 06 Dec 2020 08:36:46 -0500
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:52161)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kluDU-0005Pe-Mh
 for grub-devel@gnu.org; Sun, 06 Dec 2020 08:36:46 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 1928B989;
 Sun,  6 Dec 2020 08:36:43 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Sun, 06 Dec 2020 08:36:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=XwqgEuZjgcDHl3QJfqbskY+syf1
 5GFWeId7/Q0nvAeE=; b=mg8atrqKYpkqgY0zRCdFhXbgluo/tbbYD5flrOpBsjK
 mUOKDkOoXBTrQu5q7J1BOwcGVNN8h/ftu4cx/T4UymaMvYouQFhCelBJydDh8Z2J
 oeIGD2QNUZVlNWhT9UQGi0eXmUBjBzDdjGlojKHq9heIsPYUZQO5pIedP4hXWJtl
 2d+XofBEMzvUsbckmWfX6A99NxNIjo2mqXB0TlGwW8L3cNyF2WvusUut73n41QjF
 wfk1/gLcOZRnHPGuDor4SC2KnXCYJrena5aP9bEhWOEBEJ3pgcN6pvKT6t45uIOk
 MXndEizeNXZBtdLbbQju0ibupmc+AOSlVJp5FUj+7ww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=XwqgEu
 ZjgcDHl3QJfqbskY+syf15GFWeId7/Q0nvAeE=; b=ipDNK/HyKjvHfm+GEDIkd2
 VBj3Opsexbjft6Eq/Lx993Od26v0YzRtuCpj89esnERNoIO4xNHmbLkcsm14VYDr
 CMiXViNwjAD+fl1e5O9808r+jdWbw3txFSwcsAXZU1AakxOsNIb9utUsEMMEPiNZ
 mReSBc48OjDeJERwRmq+MMFSvefmI/0LVXfrcZCQJlIO192V4helIHZmZeHVNYv9
 3Eb9oIqmtEzlqt2aQoAKS2AHun3Iz4AEND6Gjgv4e+yL1QBNFrRHibq5dNmP07OB
 hoZmHlks7AW/eF4FIg4eZKaIBQAdwzPJufZ9qtSU7iXEClnCAio0vS1yGK64maOQ
 ==
X-ME-Sender: <xms:at7MX_de_TzFxRFZEE3TYgBO8GFfUBKVLA-cIOOAzGWtWeijsmY2VQ>
 <xme:at7MX1N13aBiCp7qGnZitiqsZ9ceeJD1x8QiLuGN9NJRxO8tzA0ponTXW727WgNsa
 gNmo5z2vUvJn3eGWA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedujedrudejvddgheehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddukeefrddujedruddutdenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:at7MX4jel48HIku4S15zN6PgANn4TfhLj7DMQm0Iru7GtMAfIBPlMw>
 <xmx:at7MXw9c2-_PD9GaYhPXKn-HApMHk6A7bj6Za-_V6cpg9KWjLxW7mw>
 <xmx:at7MX7twM1Fp8gGLartP4iAIx148IZ_6w92iydRh8a2CAJoCdaRynw>
 <xmx:at7MX0U69uPgFcLJfHWUY5UtuGmY3fY5TmzhZZlGBX3qb8Lu7I70ng>
Received: from vm-mail (x4db7116e.dyn.telefonica.de [77.183.17.110])
 by mail.messagingengine.com (Postfix) with ESMTPA id 9A18A1080063;
 Sun,  6 Dec 2020 08:36:41 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 6eca9727
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 6 Dec 2020 13:36:40 +0000 (UTC)
Date: Sun, 6 Dec 2020 14:36:39 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v7 16/17] misc: Add grub_log2ull macro for calculating
 log base 2 of 64-bit integers
Message-ID: <X8zeZ6GPLlFH22+J@ncase>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <3b4ccda1f6e50f63f99acff75159141ed9232410.1607098915.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="TvyzM4jXnz5LLrUe"
Content-Disposition: inline
In-Reply-To: <3b4ccda1f6e50f63f99acff75159141ed9232410.1607098915.git.development@efficientek.com>
Received-SPF: pass client-ip=64.147.123.24; envelope-from=ps@pks.im;
 helo=wout1-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 06 Dec 2020 13:36:47 -0000


--TvyzM4jXnz5LLrUe
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2020 at 10:43:45AM -0600, Glenn Washburn wrote:
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Patrick Steinhardt <ps@pks.im>

> ---
>  include/grub/misc.h | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index 780a34e90..73a514eb1 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -482,4 +482,7 @@ void EXPORT_FUNC(grub_real_boot_time) (const char *fi=
le,
>  #define grub_max(a, b) (((a) > (b)) ? (a) : (b))
>  #define grub_min(a, b) (((a) < (b)) ? (a) : (b))
> =20
> +#define grub_log2ull(n) (GRUB_TYPE_BITS (grub_uint64_t) \
> +                         - __builtin_clzll (n) - 1)
> +
>  #endif /* ! GRUB_MISC_HEADER */
> --=20
> 2.27.0
>=20

--TvyzM4jXnz5LLrUe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl/M3mYACgkQVbJhu7ck
PpSIWxAAqUT/I/d25DYCSp/cy12bokT+U8OHnCwgrtdcB9ACE3HnJR13JZWMqpiY
gjpH1zzb1deBKs37ZUyIWRDqDZ+ITbW9wQNe23QFRyQZD0cB8RD+f7gGsB9Tdsrn
YlFBW9pvHLLdkRZKJP+Pt0+Es2Xo+mIdB1zabWJmy80NEl5Q1HDg0C09BTh1WHBD
Yn+2i2RP95aiHgTpDqEC0plAeBX2hGw3tPo7J2TTYJcW9KQIjW2lMt7Q8aaPnQro
7+fDDIdM69w3a5KVqSJf1Ho6aCx3PMSc0VWzMOZV6kbtyKmtlsnjhPif7ETKmVyt
i2VIBx/kBk9owAEyTFig5TuOuJ0YdyhVcSGS72vH74i4Jyl2Sosesb8/EGjqIe+e
9TfTCPLdA+oDq/r1UwfX+dBjWZjqIiYC2zwOCzXXC8ANqM+34y4BVHWsD2AX2Nxb
a0X1/sO5kmIJ2Q8EacfIsOYPWeoqsEzLQ2FGUuADY25Pwx2gg3WSj4YrEygyF8O8
z7ogVgUe6GF2U3fcROpZcetE1a4lGjemiWW8CONN+ZPSOzzMrAj+h6wkgSYLc2gF
D29tFDtAUJdKVZSGvDk4PI/XF3mbHqCHB/PpeI2FAcpVOQZEJvasqMCuQ6YUhVN7
LjFVBGL2TN+yCB4owFJij/GXgAPiXJuUKXZbi4Aqelz5ecjSpng=
=rler
-----END PGP SIGNATURE-----

--TvyzM4jXnz5LLrUe--

