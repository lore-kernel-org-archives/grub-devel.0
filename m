Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1X6K-0000FO-Vt
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 11:37:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45428)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k1X6K-0000FA-1T
 for grub-devel@gnu.org; Fri, 31 Jul 2020 11:37:40 -0400
Received: from wout4-smtp.messagingengine.com ([64.147.123.20]:56571)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k1X6I-0000n2-Am
 for grub-devel@gnu.org; Fri, 31 Jul 2020 11:37:39 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id D5629F74;
 Fri, 31 Jul 2020 11:37:36 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Fri, 31 Jul 2020 11:37:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=8Idb5DuPmFfKX1rsSA91Ri3id2N
 tuWxkfUT7tj23sAI=; b=HfI6MDryiGN9SjnOqnabu1YG9n6Suak8oQE5u8esqq0
 5nz8M0NTlOgkykSyxL1fV97+C4UNBYzba7JXQ/52NBeWGb3+6Fj25kh5WcaEH33o
 SPhBVwABWQDUMdtaIeScYTrXr0A3hShfliidE225Z2w9PyagXffdQadvfGDajh9H
 Mu2v2IHr2FGW2cNI+RkEaj1UgUW3cA8qM9egNa3hSIwmtIIZ/dm47lQwzyoW0lCZ
 CWwnol5N55Ta/kIKDSFiZZhvimranKTPS8zgQpQYP+gshlNa323L5uCoYV53jtjU
 Eg9pKorEpvWuMGTllusr+6wzLJUqb0BMBumj2qkJ1Ig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=8Idb5D
 uPmFfKX1rsSA91Ri3id2NtuWxkfUT7tj23sAI=; b=kNlCsjzHEiBT1O/PCL0tPL
 ivF3YNTIEz5uqMXkpMqdSaB1CbaT/iZnfP3gIMbYBPg6VRKeHAk+bo2rYLTrX6rL
 lcmaOAsHDRNeqawG10MBuOvaKOCztkUbrkF4wNxU6j1Yrl5eYoGxavKMxCJc5O8F
 tTuQfve6r6CyvstWVHhu9AHkMJjl0Ota1TGqe19ksUop25PXmP1nb2U3RBk/2rPg
 CtplwGCKUu2WIp2cOiI4H/9jrcQBFrbQc9YoLpnGsZ8oI+Ev7kTF47tG0d3/cn/g
 0u4eCbcN84wHGW/l8FP9tZCJ/wR1DjpnXcUcHUnn682hVDY46fZammdb6l4qtnww
 ==
X-ME-Sender: <xms:wDokX0Q2EjFc94rbuq4poBxSSGn6duRgXrf4t5dav0j80j-_QpKFPg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrieekgdelvdcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 kfhppeejjedrudekfedrgedurddtnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrg
 hmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:wDokXxxPKIhjIhwI5tTg00eRRTcsjp3ku6SqLJiDX0OAjdxmaElWsw>
 <xmx:wDokXx0vbV3w6RgFJo_q6bNd0Y8L3jW73yIhJ17ZcS8dVF_DAMXIVA>
 <xmx:wDokX4CJcLkWgRVvFnavl32zuMHa_ck-Woi02NoRGATJ7eyi8i0rIw>
 <xmx:wDokX3fJJNnueqSKYBK38MPyvmW3ze0RrrzOZnIYX8g2XYmNDqvKUg>
Received: from vm-mail.pks.im (x4db72900.dyn.telefonica.de [77.183.41.0])
 by mail.messagingengine.com (Postfix) with ESMTPA id A3A883060840;
 Fri, 31 Jul 2020 11:37:35 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 770be77e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 31 Jul 2020 15:37:34 +0000 (UTC)
Date: Fri, 31 Jul 2020 17:37:46 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [CRYPTO-LUKS v1 15/19] cryptodisk,luks2: Add header line to
 procfs entry and crypto and source device names.
Message-ID: <20200731153746.GB11731@tanuki.pks.im>
References: <cover.1596196383.git.development@efficientek.com>
 <71fcd8e9e2d3b7b3ab3093d9a512a6045a058b30.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="qcHopEYAB45HaUaB"
Content-Disposition: inline
In-Reply-To: <71fcd8e9e2d3b7b3ab3093d9a512a6045a058b30.1596196383.git.development@efficientek.com>
Received-SPF: pass client-ip=64.147.123.20; envelope-from=ps@pks.im;
 helo=wout4-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/31 11:34:12
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 31 Jul 2020 15:37:40 -0000


--qcHopEYAB45HaUaB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jul 31, 2020 at 07:01:56AM -0500, Glenn Washburn wrote:
> A header line is added to luks_script for easier comprehension of fields =
by
> user. And the crypto disk name and source device names are added.
>=20
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
>=20
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 9399849b6..2c6e73b39 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -1206,35 +1206,48 @@ hex (grub_uint8_t val)
>  }
> =20
>  /* Open a file named NAME and initialize FILE.  */
> +#define STR(s) #s
> +#define MAX_ID_PRINT 10000
>  static char *
>  luks_script_get (grub_size_t *sz)
>  {
>    grub_cryptodisk_t i;
>    grub_size_t size =3D 0;
>    char *ptr, *ret;
> +  const char header[] =3D N_("<type> <devname> <source disk> <uuid> <sec=
tor "
> +			   "offset> <sector size> <cipher> <key> <options>\n");
> +  static char errmsg[] =3D N_("Can not list more than " STR(MAX_ID_PRINT)
> +			    " crypto devices.\n");

Not sure, but this seems like a backwards-incompatible change to me,
right? In case anybody has been looping over this list, he'll not know
to skip the first line.

Patrick

--qcHopEYAB45HaUaB
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl8kOskACgkQVbJhu7ck
PpRQvQ/9GktMJwObey9BvO2h33B1a8Ai2bGnnefCac5VfENSD+3NPcdZ8HatzV0l
X8frVA8+MVKv6WSJLkvZpfBKrO8ObzCM37YZyGXQ/CUbpNDFBYOymy0esyT/88jk
G4bt8YJus9vCop3mWE4LtvEQGxNuSa15K9w7oYXLU5flI/mmo8MTHeQ98gGA37aO
2AdVBK9LmBCrbnwe5LJprjcsBUiww8WD7DYXaAah1OWvPlD8/pMTJ06F15iRef1C
A6RNEMzoaEAQ2lyGKut2KIrdYsv792E4Eju9c445/SO4heEJ+0vgoKSycOy0Py25
M3HxqY39aHhue67PzkAkSVPbtY38RrCLDpST+YC2qxqFoFVLSu55ft2ANC0aaBYi
kDU3hQ5aDrpOWrdzH186GFYSSXiOS5Ez5ywNK/H4s6yASW+rf3fS+jvcg6VFut89
C2iLKuhUgbN8mF4/y4NgbkoLrBR7fE+ENSk94Trudmw0TrgU2j2Wif8o0P8yS93G
I8yWYZLexaQJ0tYopIYV9NrnEwKwIA7L1UjGIC/ODmeFp//khKd1uPTO61lG8st1
+QLNQ1wkTd/hbguO9wmRJNSgs8akgcJjh3/m/9TvkrfuTmYCOaCDkquXvHPr4fT/
jcbauoHQf7dGUvZgdAOEVnOXTITr30F/JNhbiOiuZDuoSs6zF0w=
=c2N1
-----END PGP SIGNATURE-----

--qcHopEYAB45HaUaB--

