Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVaTG-00022v-Ag
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2022 11:26:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41822)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oVaTE-00021f-8l
 for grub-devel@gnu.org; Tue, 06 Sep 2022 11:26:36 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:52471)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oVaTB-0005tV-Db
 for grub-devel@gnu.org; Tue, 06 Sep 2022 11:26:35 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.west.internal (Postfix) with ESMTP id D02AE32003C0;
 Tue,  6 Sep 2022 11:26:29 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute5.internal (MEProxy); Tue, 06 Sep 2022 11:26:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm2; t=1662477989; x=1662564389; bh=ysTYE21INZ
 WghjO3qj9iVeR7umHKeqRldgtrSDZumXE=; b=egsF0GUNqDDsY6hZi9d3GdUZRh
 Rs1aPDQttYHHod8Yo9lCOelppMZ+PVaUA2qFNaCqiUEV8F3nyAo/WJNvARtp07tz
 519YVmMDkbHRyZVVQRcCWcehIv4AL82/M836C8roOGWwGpPSs/PQwLjW0wKVl6Vt
 8iqGHLlAH4FIP9J2yi0HBfDKzqRsQ64mGQmjxlvWYFPUjY8yP92tESBJxru7Jtmk
 gdLXSMJhmKTiipdG/ZwXKmFPIqnou8fMc6Q6pqbZlWXbxfdNirgkmITIbgwbijEp
 xzBCOEugWkaN+W7tc9ZywNy6KfwYiCDNLRgR+fd5DWBPBIZLMmdOc0s0WaTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; t=1662477989; x=1662564389; bh=ysTYE21INZWghjO3qj9iVeR7umHK
 eqRldgtrSDZumXE=; b=ruiz+cBWhaGv9eisCDy3EylFZNBxgWiWby139eI8mtyz
 F+UQ7nLRPXDGTaP3V482/EfBS3CWJYpvYPsrJ7rNCDA32GKtmObG8Pn9PZ9kvT5r
 elLHu9ik14ntnSJim+26U4yo6RrM/N9uT3Mp3RwvoxsdyQpO5dYM0e3Fx92n6qPk
 JmWGYXxabd61cARizsRu3oxoJ5hDWmm5Iid/KF2Jp78mJYy4T0vI/hXfx1phLaF+
 5+KKH6cDVcv+Kz4gx0qPaHYWcn57AmVtPucME6PnaE2F8Wdzjf5hIJG2cyM0c7+R
 BDqKB7ZfgXQotbEzX17k82gs/+aioTsmoINjqTFR/w==
X-ME-Sender: <xms:pWYXY-_5jvZf8Rfo9Z3pZLEbeuVC8wzFg7IL4M_s2HhsBIEF9VG9GA>
 <xme:pWYXY-tAt2FI_cwRgiajn6EOYYmA7tehFz3EoSIhU7QFSbTwx8WBRVnzKYDzLvBfw
 jcVFqyAsEI65e3P8g>
X-ME-Received: <xmr:pWYXY0AeXtkQqC1PKcf_3d0ATk9gRUy7KE0xZ-UZXJ7UN46ytEIaT1MXIH3CYuIo1Wkfl7qYIQ-5yuiXRFuvNejIRpangy7u0s_0_2wQAT46gSo4kHnVnA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrvdelkedgkeelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepueektdevtdffveeljeetgfehheeigeekleduvdeffeeghefgledttdehjeelffet
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:pWYXY2fNI8QtS3eIYSGfwmoNMH8bR7YAmG-n9X7x_UyClMuHmEXu5Q>
 <xmx:pWYXYzPDAJesvEGZZVWTBqxjd1ZVI8m1EuQQrpCyJ807dbSwLx4kcg>
 <xmx:pWYXYwmLnaj3F0HjVN70j8Ort2GtrVKeRZfaGw_Z7KuCQBSWOSGJew>
 <xmx:pWYXY51-akkHBLDUkMACJXLwDBH35JtnuSebLPuCasCtbDd3tOX_dg>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 6 Sep 2022 11:26:28 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id b43ee617
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 6 Sep 2022 15:26:24 +0000 (UTC)
Date: Tue, 6 Sep 2022 17:28:40 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v6 2/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Message-ID: <YxdnKLGzZIHVer4s@tanuki>
References: <cover.1660950080.git.development@efficientek.com>
 <df54b07b0834ba4af1c4e2d4eb988b82ce75c02e.1660950080.git.development@efficientek.com>
 <YwxQ0Pg7DLCEvJo+@ncase>
 <20220830151236.4e8c12ca@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="cDX2BdaZLw4KwcOf"
Content-Disposition: inline
In-Reply-To: <20220830151236.4e8c12ca@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 06 Sep 2022 15:26:36 -0000


--cDX2BdaZLw4KwcOf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Aug 30, 2022 at 03:12:36PM -0500, Glenn Washburn wrote:
> On Mon, 29 Aug 2022 07:38:24 +0200
> Patrick Steinhardt <ps@pks.im> wrote:
>=20
> > On Fri, Aug 19, 2022 at 06:06:15PM -0500, Glenn Washburn wrote:
> > > A user can now specify UUID strings with dashes, instead of having to=
 remove
> > > dashes. This is backwards-compatability preserving and also fixes a s=
ource
> > > of user confusion over the inconsistency with how UUIDs are specified
> > > between file system UUIDs and cryptomount UUIDs. Since cryptsetup, the
> > > reference implementation for LUKS, displays and generates UUIDs with =
dashes
> > > there has been additional confusion when using the UUID strings from
> > > cryptsetup as exact input into GRUB does not find the expected crypto=
disk.
> > >=20
> > > A new function grub_uuidcasecmp is added that is general enough to be=
 used
> > > other places where UUIDs are being compared.
> > >=20
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  grub-core/disk/cryptodisk.c |  4 ++--
> > >  grub-core/disk/geli.c       |  2 +-
> > >  grub-core/disk/luks.c       | 21 ++++-----------------
> > >  grub-core/disk/luks2.c      | 15 ++++-----------
> > >  include/grub/misc.h         | 32 ++++++++++++++++++++++++++++++++
> > >  5 files changed, 43 insertions(+), 31 deletions(-)
> > >=20
> > > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > > index e89430812..a4cd8445f 100644
> > > --- a/grub-core/disk/cryptodisk.c
> > > +++ b/grub-core/disk/cryptodisk.c
> > > @@ -702,7 +702,7 @@ grub_cryptodisk_open (const char *name, grub_disk=
_t disk)
> > >    if (grub_memcmp (name, "cryptouuid/", sizeof ("cryptouuid/") - 1) =
=3D=3D 0)
> > >      {
> > >        for (dev =3D cryptodisk_list; dev !=3D NULL; dev =3D dev->next)
> > > -	if (grub_strcasecmp (name + sizeof ("cryptouuid/") - 1, dev->uuid) =
=3D=3D 0)
> > > +	if (grub_uuidcasecmp (name + sizeof ("cryptouuid/") - 1, dev->uuid,=
 sizeof (dev->uuid)) =3D=3D 0)
> > >  	  break;
> > >      }
> > >    else
> > > @@ -929,7 +929,7 @@ grub_cryptodisk_get_by_uuid (const char *uuid)
> > >  {
> > >    grub_cryptodisk_t dev;
> > >    for (dev =3D cryptodisk_list; dev !=3D NULL; dev =3D dev->next)
> > > -    if (grub_strcasecmp (dev->uuid, uuid) =3D=3D 0)
> > > +    if (grub_uuidcasecmp (dev->uuid, uuid, sizeof (dev->uuid)) =3D=
=3D 0)
> > >        return dev;
> > >    return NULL;
> > >  }
> > > diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> > > index e190066f9..722910d64 100644
> > > --- a/grub-core/disk/geli.c
> > > +++ b/grub-core/disk/geli.c
> > > @@ -305,7 +305,7 @@ geli_scan (grub_disk_t disk, grub_cryptomount_arg=
s_t cargs)
> > >        return NULL;
> > >      }
> > > =20
> > > -  if (cargs->search_uuid !=3D NULL && grub_strcasecmp (cargs->search=
_uuid, uuid) !=3D 0)
> > > +  if (cargs->search_uuid !=3D NULL && grub_uuidcasecmp (cargs->searc=
h_uuid, uuid, sizeof (uuid)) !=3D 0)
> > >      {
> > >        grub_dprintf ("geli", "%s !=3D %s\n", uuid, cargs->search_uuid=
);
> > >        return NULL;
> > > diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> > > index 7f837d52c..9e1e6a5d9 100644
> > > --- a/grub-core/disk/luks.c
> > > +++ b/grub-core/disk/luks.c
> > > @@ -66,10 +66,7 @@ static grub_cryptodisk_t
> > >  luks_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
> > >  {
> > >    grub_cryptodisk_t newdev;
> > > -  const char *iptr;
> > >    struct grub_luks_phdr header;
> > > -  char *optr;
> > > -  char uuid[sizeof (header.uuid) + 1];
> > >    char ciphername[sizeof (header.cipherName) + 1];
> > >    char ciphermode[sizeof (header.cipherMode) + 1];
> > >    char hashspec[sizeof (header.hashSpec) + 1];
> > > @@ -92,19 +89,9 @@ luks_scan (grub_disk_t disk, grub_cryptomount_args=
_t cargs)
> > >        || grub_be_to_cpu16 (header.version) !=3D 1)
> > >      return NULL;
> > > =20
> > > -  grub_memset (uuid, 0, sizeof (uuid));
> > > -  optr =3D uuid;
> > > -  for (iptr =3D header.uuid; iptr < &header.uuid[ARRAY_SIZE (header.=
uuid)];
> > > -       iptr++)
> > > +  if (cargs->search_uuid !=3D NULL && grub_uuidcasecmp (cargs->searc=
h_uuid, header.uuid, sizeof (header.uuid)) !=3D 0)
> > >      {
> > > -      if (*iptr !=3D '-')
> > > -	*optr++ =3D *iptr;
> > > -    }
> > > -  *optr =3D 0;
> > > -
> > > -  if (cargs->search_uuid !=3D NULL && grub_strcasecmp (cargs->search=
_uuid, uuid) !=3D 0)
> > > -    {
> > > -      grub_dprintf ("luks", "%s !=3D %s\n", uuid, cargs->search_uuid=
);
> > > +      grub_dprintf ("luks", "%s !=3D %s\n", header.uuid, cargs->sear=
ch_uuid);
> > >        return NULL;
> > >      }
> >=20
> > I haven't noticed this in my previous review round, but I think this is
> > wrong because `header.uuid` is never NUL-terminated. It is explicitly 40
> > characters long and read directly from disk, so there wouldn't be any
> > room for it to be NUL-terminated.
>=20
> Why not? UUIDs are 32 hex characters with typically 4 dashes, that
> makes 37 bytes needed including the NULL byte. In fact, I believe that
> cryptsetup always creates the uuid field NULL terminated. Also, the
> LUKS1 spec, and by extension LUKS2 spec, mandates NULL termination. The
> uuid field is specified as "char[]" and "char[], a string stored as null
> terminated sequence of 8-bit characters7".

Indeed, you're right. I've read through the spec again and it matches
your explanation. That also makes my remaining points moot.

> >=20
> > So we'd rather have to:
> >=20
> >     grub_dprintf ("luks2", "%.*s !=3D %s\n", header.uuid, sizeof (heade=
r.uuid),
> >                   cargs->search_uuid);
> >=20
> > Sorry for not catching this in my first round.
>=20
> This seems reasonable for what should be a very uncommon and non-spec
> compliant case of having a uuid field with no NULL byte. I originally
> had a patch before this that explicitly put a NULL byte at the end of
> header.uuid so this problem didn't exist. I dropped it because it was
> generally redundant as pointed out by Daniel, but I didn't take this
> case into account. Perhaps its worth merging that with this one for
> clarity.

This is not as important anymore given that my initial point was moot.
But it may still be sensible as defennse against corrupted headers.

Anyway, with or without that change:

Reviewed-by: Patrick Steinhardt <ps@pks.im>

Thanks!

Patrick

> >=20
> > > =20
> > > @@ -123,7 +110,7 @@ luks_scan (grub_disk_t disk, grub_cryptomount_arg=
s_t cargs)
> > >    newdev->source_disk =3D NULL;
> > >    newdev->log_sector_size =3D GRUB_LUKS1_LOG_SECTOR_SIZE;
> > >    newdev->total_sectors =3D grub_disk_native_sectors (disk) - newdev=
->offset_sectors;
> > > -  grub_memcpy (newdev->uuid, uuid, sizeof (uuid));
> > > +  grub_memcpy (newdev->uuid, header.uuid, sizeof (header.uuid));
> > >    newdev->modname =3D "luks";
> >=20
> > This should be fine though because `newdev->uuid` is initialized to
> > all-zeroes.
> >=20
> > >    /* Configure the hash used for the AF splitter and HMAC.  */
> > > @@ -143,7 +130,7 @@ luks_scan (grub_disk_t disk, grub_cryptomount_arg=
s_t cargs)
> > >        return NULL;
> > >      }
> > > =20
> > > -  COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >=3D sizeof (uuid));
> > > +  COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >=3D sizeof (header.uui=
d));
> > >    return newdev;
> > >  }
> >=20
> > This has an off-by-one bug now though: `sizeof(uuid)` is not the same as
> > `sizeof(header.uuid)`, but instead it was `sizeof(header.uuid)+1` to
> > account for the trailing NUL-byte. So we have to make this:
> >=20
> >     COMPILE_TIME_ASSERT (sizeof (newdev->uuid) > sizeof (header.uuid));
>=20
> I don't think this is needed per above.
>=20
> Please let me know if I've missed something and thanks for being
> cautious.=20
>=20
> Glenn
>=20
> >=20
> > > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > index 5b3b36c8a..1174c4c2b 100644
> > > --- a/grub-core/disk/luks2.c
> > > +++ b/grub-core/disk/luks2.c
> > > @@ -350,8 +350,6 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_ar=
gs_t cargs)
> > >  {
> > >    grub_cryptodisk_t cryptodisk;
> > >    grub_luks2_header_t header;
> > > -  char uuid[sizeof (header.uuid) + 1];
> > > -  grub_size_t i, j;
> > > =20
> > >    if (cargs->check_boot)
> > >      return NULL;
> > > @@ -362,14 +360,9 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_a=
rgs_t cargs)
> > >        return NULL;
> > >      }
> > > =20
> > > -  for (i =3D 0, j =3D 0; i < sizeof (header.uuid); i++)
> > > -    if (header.uuid[i] !=3D '-')
> > > -      uuid[j++] =3D header.uuid[i];
> > > -  uuid[j] =3D '\0';
> > > -
> > > -  if (cargs->search_uuid !=3D NULL && grub_strcasecmp (cargs->search=
_uuid, uuid) !=3D 0)
> > > +  if (cargs->search_uuid !=3D NULL && grub_uuidcasecmp (cargs->searc=
h_uuid, header.uuid, sizeof (header.uuid)) !=3D 0)
> > >      {
> > > -      grub_dprintf ("luks2", "%s !=3D %s\n", uuid, cargs->search_uui=
d);
> > > +      grub_dprintf ("luks2", "%s !=3D %s\n", header.uuid, cargs->sea=
rch_uuid);
> > >        return NULL;
> > >      }
> >=20
> > Same here.
> >=20
> > > @@ -377,8 +370,8 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_ar=
gs_t cargs)
> > >    if (!cryptodisk)
> > >      return NULL;
> > > =20
> > > -  COMPILE_TIME_ASSERT (sizeof (cryptodisk->uuid) >=3D sizeof (uuid));
> > > -  grub_memcpy (cryptodisk->uuid, uuid, sizeof (uuid));
> > > +  COMPILE_TIME_ASSERT (sizeof (cryptodisk->uuid) >=3D sizeof (header=
=2Euuid));
> > > +  grub_memcpy (cryptodisk->uuid, header.uuid, sizeof (header.uuid));
> >=20
> > And here.
> >=20
> > Patrick
> >=20
> > >    cryptodisk->modname =3D "luks2";
> > >    return cryptodisk;
> > > diff --git a/include/grub/misc.h b/include/grub/misc.h
> > > index 1c25c1767..76c5c7992 100644
> > > --- a/include/grub/misc.h
> > > +++ b/include/grub/misc.h
> > > @@ -244,6 +244,38 @@ grub_strncasecmp (const char *s1, const char *s2=
, grub_size_t n)
> > >      - (int) grub_tolower ((grub_uint8_t) *s2);
> > >  }
> > > =20
> > > +/*
> > > + * Do a case insensitive compare of two UUID strings by ignoring all=
 dashes.
> > > + * Note that the parameter n, is the number of significant character=
s to
> > > + * compare, where significant characters are any except the dash.
> > > + */
> > > +static inline int
> > > +grub_uuidcasecmp (const char *uuid1, const char *uuid2, grub_size_t =
n)
> > > +{
> > > +  if (n =3D=3D 0)
> > > +    return 0;
> > > +
> > > +  while (*uuid1 && *uuid2 && --n)
> > > +    {
> > > +      /* Skip forward to non-dash on both UUIDs. */
> > > +      while ('-' =3D=3D *uuid1)
> > > +        ++uuid1;
> > > +
> > > +      while ('-' =3D=3D *uuid2)
> > > +        ++uuid2;
> > > +
> > > +      if (grub_tolower ((grub_uint8_t) *uuid1)
> > > +	  !=3D grub_tolower ((grub_uint8_t) *uuid2))
> > > +	break;
> > > +
> > > +      uuid1++;
> > > +      uuid2++;
> > > +    }
> > > +
> > > +  return (int) grub_tolower ((grub_uint8_t) *uuid1)
> > > +    - (int) grub_tolower ((grub_uint8_t) *uuid2);
> > > +}
> > > +
> > >  /*
> > >   * Note that these differ from the C standard's definitions of strto=
l,
> > >   * strtoul(), and strtoull() by the addition of two const qualifiers=
 on the end
> > > --=20
> > > 2.34.1
> > >=20

--cDX2BdaZLw4KwcOf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmMXZycACgkQVbJhu7ck
PpQhRg//Yx1g4zRGQ5B62Rqwdn4u16NzsSvTVrSW6+3jXW5z6SDPVZVdi4eGBqK0
RkuzN+uabWkmbevdJlY94R/V1dtowwM9YYzIGu1VARhgJxVD2ac4gvj0wvTGr+uQ
46u3B+vGAbO/PB3jAZ6XcP1cTgY7fKOBaA7R3eh0D1FKLI4JC6YizXxklMSQtKrv
Wp2PdhJK3k4kROjO/gB4vb5DAyzJdu06mU0f9sP0kOLja6GLAsBsJZi6sQl6iRjI
d6/LzNdhh6YLFgaBMquA0cJ4Jsxx0ee77O+3jaDRVT0xH0FhMrvhm4m+kehK91zK
BmW1LPhyvZn1jwopmxfIlPMT23gvYT9s/4cex1JqT8h9MEK+lOdQwP7r1ngTt1+y
8SbQacpqLgJu6WUH0Fryys+TWFSu93sClv2xMa13RuWhHqkggVZwrwdCLC9XxtWs
VBasBpAac1pBwZEzjoV+q9ewbLCMH7IfZfwienJVLrMo5erbwMoOYTKCVkMJ3dx1
OLv3u5xhasasaT6mQ2AqstVYhpufRn0/DRPVWS2hJHnm1JFF4Uy+fxUFz/MncmW/
7cKUHkGJGLjGIckjyW75rV6wvOXYwW73UOSJgAY3arhXARXDPop3rR5gAWaQ1Phv
CinAhceIdcbWeNW8ywKytxvMbYnhECZJ1sH8//vvTTH2ONfLGFw=
=zoye
-----END PGP SIGNATURE-----

--cDX2BdaZLw4KwcOf--

