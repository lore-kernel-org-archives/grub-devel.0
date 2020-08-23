Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k9nP4-0003EC-Ag
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2020 06:39:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38882)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9nP2-0003DH-Q2
 for grub-devel@gnu.org; Sun, 23 Aug 2020 06:39:08 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:40769)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9nOz-00061y-IS
 for grub-devel@gnu.org; Sun, 23 Aug 2020 06:39:08 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 3EE8D5C00C0;
 Sun, 23 Aug 2020 06:39:04 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sun, 23 Aug 2020 06:39:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=gAf/PJITvN9ttNd+bkkzXPu5fP9
 Xr7lXRN1ZUq+PEKk=; b=VF6sNd7O62jf+VWayg0pypSW7f5GE1kqrBKXInMeuOc
 90Ow8Wb5n1beJzkPsoOglqYGlGla7W4L2wx2uKEw6ZB4+obn+p4w4QzGg0hC7l2K
 zDZw0pqeuAxRQ4MqiCNP5KwimhfVzqS36RoxUJU1yl/S+u1qWOlBpsM+LFebeF7+
 4l4T2tZTXALjN2AyGMwbUhhsy5XEuQZ2o86CfXS//nNi9sW0iMS/Il0eoh/dknop
 yebo9tyIZxAbWbNSic5p1LN5xY6mb2/BZ5eFeIaCbreYL0LnbzhPfQt5llz17p+p
 ngajL8NrIijgmOqkVcf5bbeYVrCGlc4mawyL2T7YqDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=gAf/PJ
 ITvN9ttNd+bkkzXPu5fP9Xr7lXRN1ZUq+PEKk=; b=SNBaVxGrJGZIeLs/5qRDXs
 iyoq7rjEXpW0fGH2CfXDoOnro0wP+PG+b5+pWVJkfqy258TDJfPbC0w2bT0JlJKo
 ug1itjWmJ4BNov2Yk9kM5Cyq9MaTFY+hRxAJhnyqPdcfw9wUgjxLpjiM9djrr+He
 koFFNstLn5tvl6iAAeYJ07I77dp1PosI2/gREUqibSQ8rY2rZC6f171/DYmiu5sV
 ywz7rfD6fsZKThw31GjFyI3LBAwQplg4hSRMbekrKzVVqz9tCqfC2hDIRCi/NzgM
 Hs4G0NArkeA3UjOKLzxs6G8G7ettLDUR1H255+DHYciQEK309InGDTtaGOJ0ok6w
 ==
X-ME-Sender: <xms:R0dCXwdFcusnEKG8VkD81ZrU4QjmbIFjbUJ6zwmR6d2cnjfneNYieQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudduiedgfeduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddukeefrdehkedrudelheenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:R0dCXyPKFebV3b6AWuZ5lZK9VXFba00Wo5zVM1GlBBLsW449vxUJFg>
 <xmx:R0dCXxjbhjQr_9G2HW37oCxdE7NcVInlsH6d6LoI2_h2TgP9XAt9Hg>
 <xmx:R0dCX19FRpXSKs209Tt3Ef6v2RwhVaf3RyP4FS1E5_qqk8seXjP4mw>
 <xmx:SEdCX17-LZVxECm77nlh7efIlRrUKYYxe63km9YrdOnypSPL7Fq85w>
Received: from vm-mail.pks.im (x4db73ac3.dyn.telefonica.de [77.183.58.195])
 by mail.messagingengine.com (Postfix) with ESMTPA id 33E093280059;
 Sun, 23 Aug 2020 06:39:03 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id bff9c2ec
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 23 Aug 2020 10:39:01 +0000 (UTC)
Date: Sun, 23 Aug 2020 12:39:03 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [CRYPTO-LUKS v1 03/19] cryptodisk: Incorrect calculation of
 start sector for grub_disk_read in grub_cryptodisk_read.
Message-ID: <20200823103903.GB100475@ncase.pks.im>
References: <cover.1596196383.git.development@efficientek.com>
 <87e472bcc95950cacefcf9ca60b1ae192d65b748.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mojUlQ0s9EVzWg2t"
Content-Disposition: inline
In-Reply-To: <87e472bcc95950cacefcf9ca60b1ae192d65b748.1596196383.git.development@efficientek.com>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/23 06:20:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Sun, 23 Aug 2020 10:39:09 -0000


--mojUlQ0s9EVzWg2t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jul 31, 2020 at 07:01:44AM -0500, Glenn Washburn wrote:
> Here dev is a grub_cryptodisk_t and dev->offset is offset in sectors of s=
ize
> native to the cryptodisk device. The sector is correctly transformed into
> native grub sector size, but then added to dev->offset which is not
> transformed. It would be nice if the type system would help us with this.
>=20
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index d8f66e9ef..2791a4870 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -757,8 +757,8 @@ grub_cryptodisk_read (grub_disk_t disk, grub_disk_add=
r_t sector,
>  		size, sector, dev->offset);
> =20
>    err =3D grub_disk_read (dev->source_disk,
> -			(sector << (disk->log_sector_size
> -				   - GRUB_DISK_SECTOR_BITS)) + dev->offset, 0,
> +			((sector + dev->offset) << (disk->log_sector_size
> +						   - GRUB_DISK_SECTOR_BITS)), 0,
>  			size << disk->log_sector_size, buf);
>    if (err)
>      {

So for LUKS2, we initialize `crypt->offset` with `crypt->offset =3D
grub_divmod64 (segment.offset, segment.sector_size, NULL)` where
`segment.offset` is the offset in bytes and `segment.sector_size` is the
sector size. So yup, it's in sectors.

For LUKS1, we do `newdev->offset =3D grub_be_to_cpu32
(header.payloadOffset)`, which also is in sectors of 512 bytes.

So the fix does seem correct to me, but I think it's incomplete as we'd
have to do the same for `grub_cryptodisk_write`.

Out of curiosity: did you test these changes? The offset should always
be a positive number, except with a detached header. So wouldn't we
always have hit this bug if this behaviour was indeed wrong?

Patrick

--mojUlQ0s9EVzWg2t
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9CR0YACgkQVbJhu7ck
PpR8tg//ZwrWM0B/Um+27uP0mfWEYhKp9a1evLFQWt27NSaAOe2usX/nFLmXsrZu
8MHIzxEMUUfqA0itkJQQf6k1xLSlPeWR4uKudIOfJMCda1FrVQPBdioO6xAdrBxS
IWWnQXcCqPIbHs++gYlgolZLF9O4HA1Lx4/ikSFRH/SGDv+0aQj1dEMyF+WAtWCq
8mLEoe9D7AGnCQ/HlAAWcLyefUCz2iEUvmW9WBK1Z1Zvsa2+GyW1WWIgCh6j4Ckn
KjLXX/nnNVdSsqZ5yS0x4tEJISIrQMqh20H371lnDJeaAnsrd/K7TDOae4UgGrAP
NNKECYptGDd8k7TkJ73EoMwylyJFS2UbA4FEC0PdWUoWOe7q3/xqVp+U23MP20xJ
AyevAka01mNiaM694x35SlCFf+yTrwKsMfK3avDFVzv3BwPPkNPiNBLD6rT/XD49
TXXypCyAAqKxVw8YCJ5Xbkbec2qlLdyhZzU+QJxJI617OhuqBdvOfn2rhZe2IDIl
/A3R1VNO0RPzJEGUwNjI649Elab7sX2NqVHId/qQ1UfRxYx7D3hgB0XzVZOVEFWd
fBcSkAh7SF8xyVbHW8ltNYR7THIrhFLqnFue2V2opi4oEjgPWo1rQzFaPh3M2BUg
5+1h/Hom7r7nSOLl+upxOcmBinEq8d90pY7fXQcxBMj+25f/HP8=
=COtV
-----END PGP SIGNATURE-----

--mojUlQ0s9EVzWg2t--

