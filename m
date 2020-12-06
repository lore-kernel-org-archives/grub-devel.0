Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klzq7-00089B-0X
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2020 14:36:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51148)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1klzq4-00086G-Uu
 for grub-devel@gnu.org; Sun, 06 Dec 2020 14:36:56 -0500
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:54917)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1klzq3-0006mX-DI
 for grub-devel@gnu.org; Sun, 06 Dec 2020 14:36:56 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id F197C5C01A5;
 Sun,  6 Dec 2020 14:36:54 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Sun, 06 Dec 2020 14:36:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=nsx454XL9erVHHbCb6T8GDkU726
 xZhJKqE4HSWfdGdY=; b=bWGRK50TplrzgdCmlHb0pskJlX06KdJKiZKmLkHvLTt
 nGzqrnxyi7sVkl5r/A2FPZZfqPSThpoPBEhEZu+3++Efet4dSfYD9cInKy3nnpa7
 ZXm1iEUy2uJECYc1qLDvvfzwIFFzkDcZiXpJcJ/F+h6SVgG7/j8G/W9bDeuE7Z2v
 S1QLgKXNSKBmLffsilp4ztZs1r2pudXW15ve7nmlstERv7xxu0g1G+/YMeUuTKD2
 EfIlkQ5ILzw8NYjQ5ZRWHTb46ue6cwjVvtsdlsBL0MmOh/15psn6vL/VWeLEk0Tv
 0bmHl+4TBOKRCkHecaojVQ1mEpQbmEVvRcicZXNrFOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=nsx454
 XL9erVHHbCb6T8GDkU726xZhJKqE4HSWfdGdY=; b=NAAXlJbWSV2snycVvckJ7G
 f/+sU8BCJM3rDTrBT2MVRrClm8NoaFOjIi23M2GrWyrUQUUyY2AnsmeU5yM4ebLF
 ys1pr8e8dGhbA+WvTkXv9J/Z9tbZbdqu1w6KEoYt8FE4sWQ3bynb+psqhTmkv5bX
 X+hl2SdzHgHsXs4eikRnXl2KTULcveHda27FIRehZptmK1j18garOsVIelwPiSDY
 SdFYyihW9ygNs9LDIMcgzuS6BETiyJ62JsAczVF7u5MrMaLrVwmasOy07yC30U7c
 SJFm0muUNXD9D0jBqPjHCqQroV7zfZUwsofbtxJdFtPSU3xHIZt/0ZVOHL9dX20g
 ==
X-ME-Sender: <xms:1jLNX2mfVgw-KVE-_38GTXhz5565cHAklA61hHNAQiRtIbQmmnYxRA>
 <xme:1jLNX91R3F7pDrJyOetip6zBYD_gMg42RJaRV3uljCsyFb43CiYCX3AiiG3FyPWPm
 1LhVqYNSibiIvOLwg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedujedrudejvddguddvlecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necukfhppeejjedrudekfedrudejrdduuddtnecuvehluhhsthgvrhfuihiivgepudenuc
 frrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:1jLNX0rBd2ro28pzFR2WIBcZBmlPOasMzl2FFaf-7WvQMCXlkfGi9A>
 <xmx:1jLNX6k0wY0AFQ2uhFU254_LajEUhiybQl6YEDrPgCPTHbM_U7G1gw>
 <xmx:1jLNX00Go0aIYbIBGcBUKusm3NJnLd8vma3FMf-8hrHemSOYE5qaWw>
 <xmx:1jLNX5_9eyiuZIs2O-SiZLc0GLgC9l2khHbG-u7mcGe0Nq2qTUkGUg>
Received: from vm-mail (x4db7116e.dyn.telefonica.de [77.183.17.110])
 by mail.messagingengine.com (Postfix) with ESMTPA id C5D3A24005A;
 Sun,  6 Dec 2020 14:36:53 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 5a5fa858
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 6 Dec 2020 19:36:53 +0000 (UTC)
Date: Sun, 6 Dec 2020 20:36:51 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v7 15/17] mips: Enable __clzdi2()
Message-ID: <X80y0z8nLNhqWN4K@ncase>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <51c2e9160d22f46dd9f40365774685f9712e3183.1607098915.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="5IwRN5Ig6EO+hhxe"
Content-Disposition: inline
In-Reply-To: <51c2e9160d22f46dd9f40365774685f9712e3183.1607098915.git.development@efficientek.com>
Received-SPF: pass client-ip=66.111.4.28; envelope-from=ps@pks.im;
 helo=out4-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Sun, 06 Dec 2020 19:36:57 -0000


--5IwRN5Ig6EO+hhxe
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2020 at 10:43:44AM -0600, Glenn Washburn wrote:
> This patch is similiar to commit 9dab2f51e (sparc: Enable __clzsi2() and
> __clzdi2()) but for MIPS target and __clzdi2 only, __clzsi2 was already
> enabled.
>=20
> Suggested-by: Daniel Kiper <dkiper@net-space.pl>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

I'm not going to give my Reviewed-by on this patch as I honestly ain't
got a clue if those are supported on MIPS. So I don't feel qualified to.

Patrick

> ---
>  grub-core/kern/compiler-rt.c | 2 +-
>  include/grub/compiler-rt.h   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> index a464200c6..2057c2e0c 100644
> --- a/grub-core/kern/compiler-rt.c
> +++ b/grub-core/kern/compiler-rt.c
> @@ -448,7 +448,7 @@ __clzsi2 (grub_uint32_t val)
>  }
>  #endif
> =20
> -#if defined(__riscv) || defined(__sparc__)
> +#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
>  int
>  __clzdi2 (grub_uint64_t val)
>  {
> diff --git a/include/grub/compiler-rt.h b/include/grub/compiler-rt.h
> index 7591980b4..17828b322 100644
> --- a/include/grub/compiler-rt.h
> +++ b/include/grub/compiler-rt.h
> @@ -115,7 +115,7 @@ int
>  EXPORT_FUNC (__clzsi2) (grub_uint32_t val);
>  #endif
> =20
> -#if defined(__riscv) || defined(__sparc__)
> +#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
>  int
>  EXPORT_FUNC (__clzdi2) (grub_uint64_t val);
>  #endif
> --=20
> 2.27.0
>=20

--5IwRN5Ig6EO+hhxe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl/NMtIACgkQVbJhu7ck
PpS98xAAlgCuR+DMb5exr9x5ui7r2xxhQQ/6y0OSGEawCCCpLaPOP6F69CinkmpQ
jC1R0DNspKKnwJQ5aOi+2Jl83CzeYWPGVf4JqqSCmNhKxVn2UPUqYiWaJx42FI9P
Z0EdZanYitOH8sYwWWw7Yd+J6YRWozfoDEzqfW5MPoZoUKx/dqdJF9GbWdKZbc95
ckvIHGCOJF/FhjIOPP4EpWquz76omqJlFpF5ZSSoQNUplffbdkrHZ7xc/5tRJhPt
F/pm4G2cgPbW/1WjibJ0uwX3OViP5O9A23vggeAty/iDQPB+eyLRB7/XQQ/B7IKB
DwygWSPh6vSuUy06NvoPojG1EWxeQUa6lbgWUnN6H7LKkvtVCuOrWrU18/xoLqzd
Wm5Tx6Sc13v5db07kj1SFBdEq7K4UJCEpurSQwWtgAYlQOnOiJlqbOXM9wY5Vu68
qTNwggeEpQCMP8JBF2p2xsQlFcMFBETCVvXqRV+eIDiqt+nqAB5no4NcXnXU7sV/
qyO1ObzMeoJy9KHo3cd6hR+jEZLeLD5JDFPxJm/P1ohC/4jQ2lFvKPlSARNqioyi
tqyR7S8xn8WKIzn/dHCGgi5iqVOl34uO6cTo7cTBRpOWi0pq/jncpbbmUpCoz7QM
Per3VEErs06ZsJ5bTZpdhW98+saYa+s6s5n/QvcSNjAa9NhSvZQ=
=p3kG
-----END PGP SIGNATURE-----

--5IwRN5Ig6EO+hhxe--

