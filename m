Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kluBy-0000Me-Vc
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2020 08:35:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51138)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kluBw-0000JW-S2
 for grub-devel@gnu.org; Sun, 06 Dec 2020 08:35:08 -0500
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:35237)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kluBu-0004ot-US
 for grub-devel@gnu.org; Sun, 06 Dec 2020 08:35:08 -0500
Received: from compute2.internal (compute2.nyi.internal [10.202.2.42])
 by mailout.west.internal (Postfix) with ESMTP id 121F6A64;
 Sun,  6 Dec 2020 08:35:05 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute2.internal (MEProxy); Sun, 06 Dec 2020 08:35:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=rYaYL1drHRUsFuQf/wNxSJrepUZ
 uMIqu8ZAncNsexTQ=; b=CUxlgqRSKXZgZGDO59hwhRHj/zugu7iS+h3vYqtX/ze
 6VP+icR/6GI+gPqkISOMicfjdFKeVC+TPXMSf/X08wNYFatEYN86yenXByuiQ+HV
 WW8ZY9ggBFDnBkAeUi4peaSyDjOflmEVx5UlWCjqnsevZtx3QB8BDYos7K/9RYHJ
 XUVBt0KbVcg3KRrCXAtpA/xMYYReu7+PljeSB4YC1+HuK3F9SjKIcr01CWFCPBub
 IhVl3izWcvkPMOugoAC3WhzIQWDLNWnCXz5fFOaTJww45yjAV1JlMWmjhKgDV0O+
 kVs2VFW9PCObT7d8JlNJ+W0Q+NoHYRSifV36gxbRshg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=rYaYL1
 drHRUsFuQf/wNxSJrepUZuMIqu8ZAncNsexTQ=; b=fgccjWtxnUpI39vlSKd2iN
 gAEKwb02c+4veM/800bbL3Qm9rsrm1I853CXVxCKjg7AJ+xSKJc/GVWq/OwihcNU
 6s2Ld6xlAgRZqZgqqgxVyvq7ZHJ2s/mWbAMuNgh4OyjaNLvzmov0B4i4pHTmCT2d
 JTh1MEF9JKedz3bIGYhWmtByL2IZ3VRGYuwcw473GoF3CZWd7JzEc0GINH7QwEux
 noZ/17UZnHeqyOswVwSKaxgPh+QXLzdLqyiRML2lSMD2Lnndm18VaFccjl2mS/Rs
 VL0Alc5igWM4YAmSLvoJYOst/8qUa+8g5siYvYcrM0Kw6w8YSiPaDj4Lw4hjDkOQ
 ==
X-ME-Sender: <xms:CN7MXyJRZq_BI4wUdKiE2ZkbQ1xDn6xcjbp-UqoGrWAReYfK1qlnLw>
 <xme:CN7MX6GYQkvWnY9WC02y0ti9FcfFYp48KO4wQwvmZ4sE4aITtGFJAYupZrs8jGtII
 H92dB8pJ8mWuBvW5g>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedujedrudejvddgheegucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddukeefrddujedruddutdenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:CN7MX_mXDNQjSLDpGK9h_ZrjiRFwaIcszQdbVUcGbV7cmxM8Q_MGjg>
 <xmx:CN7MX_JXHWOo4Cl3d_sZvs4UVH7VMUjtdsRGe9P-6FyR6w58kveVyA>
 <xmx:CN7MX4bnmI7FkmCpNJaCgUcS6uJZmvlwYFJVQTwm4a8KahwXFMXJyg>
 <xmx:CN7MX-3VCYyxcaxci-inbEnxNj6DakBONMtFihKEWlKXsppf6earbw>
Received: from vm-mail (x4db7116e.dyn.telefonica.de [77.183.17.110])
 by mail.messagingengine.com (Postfix) with ESMTPA id 8B3C524005D;
 Sun,  6 Dec 2020 08:35:03 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 32ec5a80
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 6 Dec 2020 13:35:01 +0000 (UTC)
Date: Sun, 6 Dec 2020 14:35:01 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v7 14/17] whitespace: convert 8 spaces to tabs
Message-ID: <X8zeBaAwaeiD7/0r@ncase>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <74eed4a62dd2acb631ce90efb0f3847ce12ff238.1607098915.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="svsN7djxsbxTu0yt"
Content-Disposition: inline
In-Reply-To: <74eed4a62dd2acb631ce90efb0f3847ce12ff238.1607098915.git.development@efficientek.com>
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
X-List-Received-Date: Sun, 06 Dec 2020 13:35:09 -0000


--svsN7djxsbxTu0yt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2020 at 10:43:43AM -0600, Glenn Washburn wrote:
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Patrick Steinhardt <ps@pks.im>

> ---
>  grub-core/disk/luks2.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index 499c9330b..2335ded77 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -282,8 +282,8 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks=
2_digest_t *d, grub_luks2_s
>      {
>        if (grub_json_getchild (&digest, &digests, i) ||
>  	  grub_json_getuint64 (&d->json_slot_key, &digest, NULL) ||
> -          grub_json_getchild (&digest, &digest, 0) ||
> -          luks2_parse_digest (d, &digest))
> +	  grub_json_getchild (&digest, &digest, 0) ||
> +	  luks2_parse_digest (d, &digest))
>  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest index=
 %"PRIuGRUB_SIZE, i);
> =20
>        if ((d->keyslots & (1 << k->json_slot_key)))
> @@ -301,7 +301,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks=
2_digest_t *d, grub_luks2_s
>        if (grub_json_getchild (&segment, &segments, i) ||
>  	  grub_json_getuint64 (&s->json_slot_key, &segment, NULL) ||
>  	  grub_json_getchild (&segment, &segment, 0) ||
> -          luks2_parse_segment (s, &segment))
> +	  luks2_parse_segment (s, &segment))
>  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment inde=
x %"PRIuGRUB_SIZE, i);
> =20
>        if ((d->segments & (1 << s->json_slot_key)))
> @@ -625,7 +625,7 @@ luks2_recover_key (grub_disk_t source,
>  	{
>  	  grub_dprintf ("luks2", "Ignoring keyslot \"%"PRIuGRUB_UINT64_T"\" due=
 to priority\n", keyslot.json_slot_key);
>  	  continue;
> -        }
> +	}
> =20
>        grub_dprintf ("luks2", "Trying keyslot \"%"PRIuGRUB_UINT64_T"\"\n"=
, keyslot.json_slot_key);
> =20
> --=20
> 2.27.0
>=20

--svsN7djxsbxTu0yt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl/M3gQACgkQVbJhu7ck
PpRqGQ/+JdoWqHcVWE+1e1ag+mICXq6DLk8Ws4puRJWpSKi6aYtU7bhHb0z54UHT
OzU+ISFKJFrDcvNY7BhfjDztkIRlRaDr1BZPy92pcqXmpXD6IRuNoVFjZ+k5dIUP
/5E3G0Co65FOfGrN4iAe9wqoqg+PtwWPSyuJ4H80uOzxC75mY3pF2UrciayVLh14
pFc2kJOuXCttcYgQyceH9JA9gPG6W9mSJR4F8jh+z+Ukyv0oE3LIlt0js60FFbeP
EZEHPk3iV+tjAaiWrBhxCs4mynXy8TOdyBgrLq91+aoH48zYzt+Z20kfT9w4f/SS
w1R29saD8bqVTQZnZoE+ncsc93EqX0ZBk39SOr9raEfdLIh/NZqubldo/WfItgr0
5MV1Dp903gIr1gzPyF2V9IK32VwfPHnR+XpvlUWE6rMuIFmOiq1LH+/OqUeEWJ/s
wZyC8wmBTeDGAyjGKUnCRZ70NUa9T8y7AuGnJ+wm2EQSzWZcfgSZguUPE8oPeJPt
WLhDQQR5dC+SX+0jKIumGIxm07TN6IvYn6TEAGeCHf1RCmIfp2UyPhR/g7Is7E3b
dF93Kil1rTA/vxLlLYA/XxXWD0+yXHiju1+0OZOTN2FMjTtnrkECVDDbZsOfT+7k
M9tuwJ8lTgKVwLrd6naCOiLVgm9F1VLmwir8Ojwsi7m7BH1Re8w=
=++qq
-----END PGP SIGNATURE-----

--svsN7djxsbxTu0yt--

