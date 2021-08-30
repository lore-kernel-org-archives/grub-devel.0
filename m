Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKlZO-0005De-4J
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 13:59:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36514)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mKlZL-00057T-Q0
 for grub-devel@gnu.org; Mon, 30 Aug 2021 13:59:39 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:33465)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mKlZJ-00012A-JG
 for grub-devel@gnu.org; Mon, 30 Aug 2021 13:59:39 -0400
Received: from compute6.internal (compute6.nyi.internal [10.202.2.46])
 by mailout.nyi.internal (Postfix) with ESMTP id 25CF65C018D;
 Mon, 30 Aug 2021 13:59:37 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute6.internal (MEProxy); Mon, 30 Aug 2021 13:59:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=KpzPATZlTapxRNsz+U1UWwr5tx2
 YVzVgRdpkgm4rF2E=; b=KzvAXoi76T8z2YB2AwNlNCOzgPSPUFHw0UMyO2zjQva
 pQZBhPr6oHMQae/a+23NM64Km9kmmCM/KK/DgJhggTakKtL5SbE+TchIW7JSnIkW
 BLKlaEXVRadh4p4aUdFB9zVcJU+gb1dUFc/N0DtPfLGKIoszcQWiQLeHu3wI5anK
 jDdrBmNJFvl57XMAE0A+HM0LGMfszBb7BLW/Onq6nD0vKZJ3GPvMQDywHNh/iTYC
 FtRxWr0j/qqJ5ecuT77sxK844NwM3OS1hwHoSkR8Y+WJXpw90nc+K3kCxmyUuYzh
 qd67sS/mJwbwa859ucXPaJcG//QURuODdOMTaoqrB5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=KpzPAT
 ZlTapxRNsz+U1UWwr5tx2YVzVgRdpkgm4rF2E=; b=lJQnVRv1lYzP87EHMzSY7t
 9Us9yBNnPt8uuw2KxJzzR1BdfVlF8ICvouyf3V4KG4XCdzSLFnPRyyKktVSLJg9a
 pOAxpuqyY9G648LigRgAZ+WAZ8NKjsqy/c7lhTizNgNuIjPYj+G6FU1dItLWPUe4
 rFE0BvBTtLFAUY5bKo+NsQPnUKhO+rTov4UaQnJfdE19nEM3gkug5o45CSeFIxjU
 TeYdJu2DyIC57RG2Hp5ftIKh5q2m519vS2XMlRVkuFZ2hxGoK7kySIX6d+JpXT9U
 fKexYKh4AOPLNPs2uL5CBLeuBdkY7C/DWVL1lkRyoEnH8dxU/FyYWIeHT2CLyktw
 ==
X-ME-Sender: <xms:iBwtYWiycENfQleCNBIwNfgt3WFv1MLdOG2S64qKJegc5iJ525jg4g>
 <xme:iBwtYXCCG-fgy4uhFMBSNm7rnRYBMrK3fseRCnYBAiT2pyH6JdDsIRUryaA_Smf3O
 e1WbUBOM7VcHGLIKg>
X-ME-Received: <xmr:iBwtYeGBh3QXcaNtIyFK8-RFTsQE0G8BD16y4fU_dqgQ7OWzBGIlLCjlYfybeFg2uTKDYOm2fI9EQDD3wJmOvNK0B1oi_iEs4Ig4Ug4y8UgfKMH9ewWwj0o>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrudduledguddvtdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:iBwtYfTesXpYKVUujEP41sysrXdDT3sgX1sLgV3xSipPIuffuwIgiw>
 <xmx:iBwtYTzqPmmb9r96I7VjoaLEDM-BpR4s6oV8KKuq-gUcb_PzAUnU5Q>
 <xmx:iBwtYd4_cs6D8iv3DKTBzqLs0n_NkNpbr4dhiDpnPWWyq1KBzvNmXA>
 <xmx:iRwtYcpUAiuFABr8hONaJj4wS_5CSY06JeQBx2Ovrmojg0Tpb-cuTw>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Aug 2021 13:59:35 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 565ed87e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 30 Aug 2021 17:59:33 +0000 (UTC)
Date: Mon, 30 Aug 2021 20:02:26 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 3/3] cryptodisk: Move global variables into
 grub_cryptomount_args struct
Message-ID: <YS0dMlguPOgAqwwu@tanuki>
References: <cover.1629950544.git.development@efficientek.com>
 <f06dfae49b9f1038dc8685a53374d95382f452fa.1629950544.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="czTmnMwaVPUeivvb"
Content-Disposition: inline
In-Reply-To: <f06dfae49b9f1038dc8685a53374d95382f452fa.1629950544.git.development@efficientek.com>
Received-SPF: pass client-ip=66.111.4.27; envelope-from=ps@pks.im;
 helo=out3-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 30 Aug 2021 17:59:40 -0000


--czTmnMwaVPUeivvb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Aug 26, 2021 at 12:08:52AM -0500, Glenn Washburn wrote:
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 26 +++++++++-----------------
>  include/grub/cryptodisk.h   |  3 +++
>  2 files changed, 12 insertions(+), 17 deletions(-)
>=20
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index b6cf1835d..00a671a59 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -984,9 +984,6 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
> =20
>  #endif
> =20
> -static int check_boot, have_it;
> -static char *search_uuid;
> -
>  static void
>  cryptodisk_close (grub_cryptodisk_t dev)
>  {
> @@ -1014,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> =20
>    FOR_CRYPTODISK_DEVS (cr)
>    {
> -    dev =3D cr->scan (source, search_uuid, check_boot);
> +    dev =3D cr->scan (source, cargs->search_uuid, cargs->check_boot);
>      if (grub_errno)
>        return grub_errno;
>      if (!dev)
> @@ -1051,7 +1048,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> =20
>      grub_cryptodisk_insert (dev, name, source);
> =20
> -    have_it =3D 1;
> +    cargs->found_uuid =3D 1;
> =20
>      goto cleanup;
>    }
> @@ -1093,7 +1090,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev,=
 const char *cheat)
> =20
>    FOR_CRYPTODISK_DEVS (cr)
>    {
> -    dev =3D cr->scan (source, search_uuid, check_boot);
> +    dev =3D cr->scan (source, NULL, 0);
>      if (grub_errno)
>        return grub_errno;
>      if (!dev)
> @@ -1137,7 +1134,7 @@ grub_cryptodisk_scan_device (const char *name,
>   =20
>    if (err)
>      grub_print_error ();
> -  return have_it && search_uuid ? 1 : 0;
> +  return (cargs->found_uuid && cargs->search_uuid) ? 1 : 0;
>  }
> =20
>  static grub_err_t
> @@ -1155,7 +1152,6 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, i=
nt argc, char **args)
>        cargs.key_len =3D grub_strlen(state[3].arg);
>      }
> =20
> -  have_it =3D 0;
>    if (state[0].set) /* uuid */
>      {
>        grub_cryptodisk_t dev;
> @@ -1168,21 +1164,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt,=
 int argc, char **args)
>  	  return GRUB_ERR_NONE;
>  	}
> =20
> -      check_boot =3D state[2].set;
> -      search_uuid =3D args[0];
> +      cargs.check_boot =3D state[2].set;
> +      cargs.search_uuid =3D args[0];
>        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> -      search_uuid =3D NULL;
> =20
> -      if (!have_it)
> +      if (!cargs.found_uuid)
>  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
>        return GRUB_ERR_NONE;
>      }
>    else if (state[1].set || (argc =3D=3D 0 && state[2].set)) /* -a|-b */
>      {
> -      search_uuid =3D NULL;
> -      check_boot =3D state[2].set;
> +      cargs.check_boot =3D state[2].set;
>        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> -      search_uuid =3D NULL;
>        return GRUB_ERR_NONE;
>      }
>    else
> @@ -1194,8 +1187,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, i=
nt argc, char **args)
>        char *disklast =3D NULL;
>        grub_size_t len;
> =20
> -      search_uuid =3D NULL;
> -      check_boot =3D state[2].set;
> +      cargs.check_boot =3D state[2].set;
>        diskname =3D args[0];
>        len =3D grub_strlen (diskname);
>        if (len && diskname[0] =3D=3D '(' && diskname[len - 1] =3D=3D ')')
> diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> index 1070140d9..11062f43a 100644
> --- a/include/grub/cryptodisk.h
> +++ b/include/grub/cryptodisk.h
> @@ -69,6 +69,9 @@ typedef gcry_err_code_t
> =20
>  struct grub_cryptomount_args
>  {
> +  grub_uint32_t check_boot : 1;
> +  grub_uint32_t found_uuid : 1;
> +  char *search_uuid;
>    grub_uint8_t *key_data;
>    grub_size_t key_len;
>  };

Aren't these parameters in a different scope than the key data? These
are only used for device discovery via `scan()`, while the other ones
are for decrypting the key. Do we want to split those up into two
different structs?

Patrick

--czTmnMwaVPUeivvb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEtHTEACgkQVbJhu7ck
PpRZhg//WwVWFQ8nKdVfS71IdR38HHx50drwbqGoAyJXdRceYz4xyZS3zubZw/QO
J7PK5Wi/MsUDI1TnifZSvde6XqSxwsql74qJF+JKj+wqS7iJQjut85Atp969zxL2
qJrtymrRZlJBCegkkM/ikj2OrdQn3y58eJN00QbmcyFvcPM2GA1aDK9nftFP8VYI
xUmv9XOa9Y4GqmrFfxcUhY90nRaEXOCH+5Y35OX3CdL/kraAMFoENHUClGwPxQNV
d3rXk65jIkL/ld7AntD1LlpvvYWQ8K3f1ZGYucmWGMU2+rNOfbvCtOtCRM4e1Mw/
u3tNvIa7WwyDxmRbuWB1ZE2Dipt5L7XopfnGO3LdHHwg+dxszssT4zyRwniaS9OX
tHWqYzNXWgF+GgKT8cwWPgKbrY60KS7NunPBWiSNYnUWYxO16njhAjuOWUntemKE
+m2Kr/hRwAKzee9h8i/5zBzGUXhZmSAIBlI0baywli9kEBtOlxGSj8LxrYBRM80+
/HuczXe1iQHEuf7K8+FPTEq/84EOPBMxgktKI6il/O0CVkfTlINGSsNoqKvL8/9E
PxfsMM4E2xw+6idekojFiG3nk4+PNMdav+eTWuujqUW6B+2vvmG1+/DitomZbyWo
gWh0SLJ1s4LbCH/OKZRcSjOFlFr2Xc4p+eUX6iwYZ4Ax78ojO7U=
=9eIf
-----END PGP SIGNATURE-----

--czTmnMwaVPUeivvb--

