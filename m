Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dekIj-0006lx-HG
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 11:50:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56556)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dekIa-0006f0-2z
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:50:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dekIU-0004XB-DG
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:50:32 -0400
Received: from mail-yw0-x231.google.com ([2607:f8b0:4002:c05::231]:35371)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dekIU-0004Wy-6w
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:50:26 -0400
Received: by mail-yw0-x231.google.com with SMTP id l82so5203726ywc.2
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 08:50:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=UtcZhpFpHGvLB4/7S2+OA0l4KOUOO8eRudbZU3riQFI=;
	b=knOPycshuDxhCZyFLUxfRlCplsJckP8iKPHrjZ2ydjpShTJC8Dkm0L44xA5Ci4ZlHg
	ChD1sDeIAfiM614AvMEVwG4zGSzKe9chaLrDOFHD1YuyIYHZAr0oNcMW36iPO2PlCZvI
	dOyUvm2RuVO2pUe4gXiPnrutIIVQiR8gmR7rKb8N7mUyJgOJTeMt6Bfr9I1tNwtNbH0A
	k0VwXd+Bp+34e3dyNvSJFocbnUskITGviuHaMAil0sX/uFHqp4bSMvFoNAG9c9mXOWjs
	hF9z/T35vgMLv5JME8OJiU3b2oz8hSCpo5l/2Awpyye/BHD6Z8UZtStiewTLNYLsvYkB
	TErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=UtcZhpFpHGvLB4/7S2+OA0l4KOUOO8eRudbZU3riQFI=;
	b=bqFnIbhBU7LDbOiGwCko0dGyIOGp7Ve7jsA54vxaLOhHFVHMATeNwzzHU7R5t0cjQG
	UR5JFjkq+PGRCdH7aCkX0AZMCfRCWEI1jB5ZmX2gs61giw72yAHjVdTjlD8dSeitd/u8
	dahnqj8Pd7AtAM+0SXzowcQ+t8x+Q9W0E3CANJF4YGguYgq4JB+jyk2mVDQYAG7opxtT
	wShlc6xhVoNpawQGKZ8EQYbsDt8GH6ZBjX48eUtO3yecLv1dAIdwa0Q0xqvdQ+Ns8td8
	OrAgA2WsuT3pHr1OP8dzUzafz1Jf24tHv0z+9hJ9VD6oCsBKuPFUj4bGMOHYxR4svd92
	0PWg==
X-Gm-Message-State: AHYfb5gZB1mioYuIoxNVunSzdelHgiO0utCQHH+SOMg7BlUAhH09c5Bn
	z/BnHOrOeHy8uZY7Gkvhf2cwCm1msWdu
X-Received: by 10.37.196.130 with SMTP id u124mr779784ybf.135.1502121025367;
	Mon, 07 Aug 2017 08:50:25 -0700 (PDT)
MIME-Version: 1.0
References: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
	<1498135336-12098-1-git-send-email-pali.rohar@gmail.com>
In-Reply-To: <1498135336-12098-1-git-send-email-pali.rohar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 15:50:14 +0000
Message-ID: <CAEaD8JPgb2G7dGZisWDJN5uFcno7Xt64SERrcXsKB5aCBX_KVQ@mail.gmail.com>
Subject: Re: [PATCH v2] * grub-core/fs/udf.c: Add support for UUID
To: =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali.rohar@gmail.com>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="94eb2c0541f0209d2205562bce02"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 15:50:38 -0000

--94eb2c0541f0209d2205562bce02
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed with few fixes. Thanks

Le Thu, Jun 22, 2017 =C3=A0 2:42 PM, Pali Roh=C3=A1r <pali.rohar@gmail.com>=
 a =C3=A9crit :

> Use same algorithm as in libblkid from util-linux v2.30.
>
> 1. Take first 16 bytes from UTF-8 encoded string of VolumeSetIdentifier
> 2. If all bytes are hexadecimal digits, convert to lowercase and use as
> UUID
> 3. If first 8 bytes are not all hexadecimal digits, convert those 8 bytes
>    to their hexadecimal representation, resulting in 16 bytes for UUID
> 4. Otherwise, compose UUID from two parts:
>    1. part: converted first 8 bytes (which are hexadecimal digits) to
> lowercase
>    2. part: encoded following 4 bytes to their hexadecimal representation
> (16 bytes)
>
> So UUID would always have 16 hexadecimal digits in lowercase variant.
>
> According to UDF specification, first 16 Unicode characters of
> VolumeSetIdentifier should be unique value and first 8 should be
> hexadecimal characters.
>
> In most cases all 16 characters are hexadecimal, but e.g. MS Windows
> format.exe set only first 8 as hexadecimal and remaining as fixed
> (non-unique) which violates specification.
> ---
> Changes since v1:
> * Fixed handling strings in 8 bit OSTA compressed Unicode format
> * Use xdigit instead of alnum
> * Compatibility with blkid from util-linux v2.30
> ---
>  grub-core/fs/udf.c |  121
> +++++++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 120 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
> index e7a4d4e..ce12a49 100644
> --- a/grub-core/fs/udf.c
> +++ b/grub-core/fs/udf.c
> @@ -321,6 +321,32 @@ struct grub_udf_partmap
>    };
>  } GRUB_PACKED;
>
> +struct grub_udf_pvd
> +{
> +  struct grub_udf_tag tag;
> +  grub_uint32_t seq_num;
> +  grub_uint32_t pvd_num;
> +  grub_uint8_t ident[32];
> +  grub_uint16_t vol_seq_num;
> +  grub_uint16_t max_vol_seq_num;
> +  grub_uint16_t interchange_level;
> +  grub_uint16_t max_interchange_level;
> +  grub_uint32_t charset_list;
> +  grub_uint32_t max_charset_list;
> +  grub_uint8_t volset_ident[128];
> +  struct grub_udf_charspec desc_charset;
> +  struct grub_udf_charspec expl_charset;
> +  struct grub_udf_extent_ad vol_abstract;
> +  struct grub_udf_extent_ad vol_copyright;
> +  struct grub_udf_regid app_ident;
> +  struct grub_udf_timestamp recording_time;
> +  struct grub_udf_regid imp_ident;
> +  grub_uint8_t imp_use[64];
> +  grub_uint32_t pred_vds_loc;
> +  grub_uint16_t flags;
> +  grub_uint8_t reserved[22];
> +} GRUB_PACKED;
> +
>  struct grub_udf_lvd
>  {
>    struct grub_udf_tag tag;
> @@ -348,6 +374,7 @@ struct grub_udf_aed
>  struct grub_udf_data
>  {
>    grub_disk_t disk;
> +  struct grub_udf_pvd pvd;
>    struct grub_udf_lvd lvd;
>    struct grub_udf_pd pds[GRUB_UDF_MAX_PDS];
>    struct grub_udf_partmap *pms[GRUB_UDF_MAX_PMS];
> @@ -692,7 +719,17 @@ grub_udf_mount (grub_disk_t disk)
>         }
>
>        tag.tag_ident =3D U16 (tag.tag_ident);
> -      if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PD)
> +      if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PVD)
> +       {
> +         if (grub_disk_read (disk, block << lbshift, 0,
> +                             sizeof (struct grub_udf_pvd),
> +                             &data->pvd))
> +           {
> +             grub_error (GRUB_ERR_BAD_FS, "not an UDF filesystem");
> +             goto fail;
> +           }
> +       }
> +      else if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PD)
>         {
>           if (data->npd >=3D GRUB_UDF_MAX_PDS)
>             {
> @@ -1225,6 +1262,87 @@ grub_udf_label (grub_device_t device, char **label=
)
>    return grub_errno;
>  }
>
> +static char *
> +gen_uuid_from_volset (char *volset_ident)
> +{
> +  grub_size_t i;
> +  grub_size_t len;
> +  grub_size_t nonhexpos;
> +  grub_uint8_t buf[17];
> +  char *uuid;
> +
> +  len =3D grub_strlen (volset_ident);
> +  if (len < 8)
> +    return NULL;
> +
> +  uuid =3D grub_malloc (17);
> +  if (!uuid)
> +    return NULL;
> +
> +  if (len > 16)
> +    len =3D 16;
> +
> +  grub_memset (buf, 0, sizeof (buf));
> +  grub_memcpy (buf, volset_ident, len);
> +
> +  nonhexpos =3D 16;
> +  for (i =3D 0; i < 16; ++i)
> +    {
> +      if (!grub_isxdigit (buf[i]))
> +        {
> +          nonhexpos =3D i;
> +          break;
> +        }
> +    }
> +
> +  if (nonhexpos < 8)
> +    {
> +      grub_snprintf (uuid, 17, "%02x%02x%02x%02x%02x%02x%02x%02x",
> +                    buf[0], buf[1], buf[2], buf[3],
> +                    buf[4], buf[5], buf[6], buf[7]);
> +    }
> +  else if (nonhexpos < 16)
> +    {
> +      for (i =3D 0; i < 8; ++i)
> +        uuid[i] =3D grub_tolower (buf[i]);
> +      grub_snprintf (uuid+8, 9, "%02x%02x%02x%02x",
> +                    buf[8], buf[9], buf[10], buf[11]);
> +    }
> +  else
> +    {
> +      for (i =3D 0; i < 16; ++i)
> +        uuid[i] =3D grub_tolower (buf[i]);
> +      uuid[16] =3D 0;
> +    }
> +
> +  return uuid;
> +}
> +
> +static grub_err_t
> +grub_udf_uuid (grub_device_t device, char **uuid)
> +{
> +  char *volset_ident;
> +  struct grub_udf_data *data;
> +  data =3D grub_udf_mount (device->disk);
> +
> +  if (data)
> +    {
> +      volset_ident =3D read_dstring (data->pvd.volset_ident, sizeof
> (data->pvd.volset_ident), 0);
> +      if (volset_ident)
> +        {
> +          *uuid =3D gen_uuid_from_volset (volset_ident);
> +          grub_free (volset_ident);
> +        }
> +      else
> +        *uuid =3D 0;
> +      grub_free (data);
> +    }
> +  else
> +    *uuid =3D 0;
> +
> +  return grub_errno;
> +}
> +
>  static struct grub_fs grub_udf_fs =3D {
>    .name =3D "udf",
>    .dir =3D grub_udf_dir,
> @@ -1232,6 +1350,7 @@ static struct grub_fs grub_udf_fs =3D {
>    .read =3D grub_udf_read,
>    .close =3D grub_udf_close,
>    .label =3D grub_udf_label,
> +  .uuid =3D grub_udf_uuid,
>  #ifdef GRUB_UTIL
>    .reserved_first_sector =3D 1,
>    .blocklist_install =3D 1,
> --
> 1.7.9.5
>
>

--94eb2c0541f0209d2205562bce02
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Committed with few fixes. Thanks</div><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr">Le=C2=A0Thu, Jun 22, 2017 =C3=A0=C2=A02:42 PM, =
Pali Roh=C3=A1r &lt;<a href=3D"mailto:pali.rohar@gmail.com">pali.rohar@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">U=
se same algorithm as in libblkid from util-linux v2.30.<br>
<br>
1. Take first 16 bytes from UTF-8 encoded string of VolumeSetIdentifier<br>
2. If all bytes are hexadecimal digits, convert to lowercase and use as UUI=
D<br>
3. If first 8 bytes are not all hexadecimal digits, convert those 8 bytes<b=
r>
=C2=A0 =C2=A0to their hexadecimal representation, resulting in 16 bytes for=
 UUID<br>
4. Otherwise, compose UUID from two parts:<br>
=C2=A0 =C2=A01. part: converted first 8 bytes (which are hexadecimal digits=
) to lowercase<br>
=C2=A0 =C2=A02. part: encoded following 4 bytes to their hexadecimal repres=
entation (16 bytes)<br>
<br>
So UUID would always have 16 hexadecimal digits in lowercase variant.<br>
<br>
According to UDF specification, first 16 Unicode characters of<br>
VolumeSetIdentifier should be unique value and first 8 should be<br>
hexadecimal characters.<br>
<br>
In most cases all 16 characters are hexadecimal, but e.g. MS Windows<br>
format.exe set only first 8 as hexadecimal and remaining as fixed<br>
(non-unique) which violates specification.<br>
---<br>
Changes since v1:<br>
* Fixed handling strings in 8 bit OSTA compressed Unicode format<br>
* Use xdigit instead of alnum<br>
* Compatibility with blkid from util-linux v2.30<br>
---<br>
=C2=A0grub-core/fs/udf.c |=C2=A0 121 ++++++++++++++++++++++++++++++++++++++=
+++++++++++++-<br>
=C2=A01 file changed, 120 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c<br>
index e7a4d4e..ce12a49 100644<br>
--- a/grub-core/fs/udf.c<br>
+++ b/grub-core/fs/udf.c<br>
@@ -321,6 +321,32 @@ struct grub_udf_partmap<br>
=C2=A0 =C2=A0};<br>
=C2=A0} GRUB_PACKED;<br>
<br>
+struct grub_udf_pvd<br>
+{<br>
+=C2=A0 struct grub_udf_tag tag;<br>
+=C2=A0 grub_uint32_t seq_num;<br>
+=C2=A0 grub_uint32_t pvd_num;<br>
+=C2=A0 grub_uint8_t ident[32];<br>
+=C2=A0 grub_uint16_t vol_seq_num;<br>
+=C2=A0 grub_uint16_t max_vol_seq_num;<br>
+=C2=A0 grub_uint16_t interchange_level;<br>
+=C2=A0 grub_uint16_t max_interchange_level;<br>
+=C2=A0 grub_uint32_t charset_list;<br>
+=C2=A0 grub_uint32_t max_charset_list;<br>
+=C2=A0 grub_uint8_t volset_ident[128];<br>
+=C2=A0 struct grub_udf_charspec desc_charset;<br>
+=C2=A0 struct grub_udf_charspec expl_charset;<br>
+=C2=A0 struct grub_udf_extent_ad vol_abstract;<br>
+=C2=A0 struct grub_udf_extent_ad vol_copyright;<br>
+=C2=A0 struct grub_udf_regid app_ident;<br>
+=C2=A0 struct grub_udf_timestamp recording_time;<br>
+=C2=A0 struct grub_udf_regid imp_ident;<br>
+=C2=A0 grub_uint8_t imp_use[64];<br>
+=C2=A0 grub_uint32_t pred_vds_loc;<br>
+=C2=A0 grub_uint16_t flags;<br>
+=C2=A0 grub_uint8_t reserved[22];<br>
+} GRUB_PACKED;<br>
+<br>
=C2=A0struct grub_udf_lvd<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_udf_tag tag;<br>
@@ -348,6 +374,7 @@ struct grub_udf_aed<br>
=C2=A0struct grub_udf_data<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_disk_t disk;<br>
+=C2=A0 struct grub_udf_pvd pvd;<br>
=C2=A0 =C2=A0struct grub_udf_lvd lvd;<br>
=C2=A0 =C2=A0struct grub_udf_pd pds[GRUB_UDF_MAX_PDS];<br>
=C2=A0 =C2=A0struct grub_udf_partmap *pms[GRUB_UDF_MAX_PMS];<br>
@@ -692,7 +719,17 @@ grub_udf_mount (grub_disk_t disk)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0tag.tag_ident =3D U16 (tag.tag_ident);<br>
-=C2=A0 =C2=A0 =C2=A0 if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PD)<br>
+=C2=A0 =C2=A0 =C2=A0 if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PVD)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (disk, block &lt;&lt;=
 lbshift, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (struct grub_udf_pvd),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;data-&gt;pvd))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_F=
S, &quot;not an UDF filesystem&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (tag.tag_ident =3D=3D GRUB_UDF_TAG_IDENT_PD)<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data-&gt;npd &gt;=3D GRUB_UDF_MAX_PD=
S)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -1225,6 +1262,87 @@ grub_udf_label (grub_device_t device, char **label)<=
br>
=C2=A0 =C2=A0return grub_errno;<br>
=C2=A0}<br>
<br>
+static char *<br>
+gen_uuid_from_volset (char *volset_ident)<br>
+{<br>
+=C2=A0 grub_size_t i;<br>
+=C2=A0 grub_size_t len;<br>
+=C2=A0 grub_size_t nonhexpos;<br>
+=C2=A0 grub_uint8_t buf[17];<br>
+=C2=A0 char *uuid;<br>
+<br>
+=C2=A0 len =3D grub_strlen (volset_ident);<br>
+=C2=A0 if (len &lt; 8)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 uuid =3D grub_malloc (17);<br>
+=C2=A0 if (!uuid)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 if (len &gt; 16)<br>
+=C2=A0 =C2=A0 len =3D 16;<br>
+<br>
+=C2=A0 grub_memset (buf, 0, sizeof (buf));<br>
+=C2=A0 grub_memcpy (buf, volset_ident, len);<br>
+<br>
+=C2=A0 nonhexpos =3D 16;<br>
+=C2=A0 for (i =3D 0; i &lt; 16; ++i)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!grub_isxdigit (buf[i]))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 nonhexpos =3D i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (nonhexpos &lt; 8)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (uuid, 17, &quot;%02x%02x%02x%02x%02x%0=
2x%02x%02x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
0], buf[1], buf[2], buf[3],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
4], buf[5], buf[6], buf[7]);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else if (nonhexpos &lt; 16)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; 8; ++i)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 uuid[i] =3D grub_tolower (buf[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (uuid+8, 9, &quot;%02x%02x%02x%02x&quot=
;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
8], buf[9], buf[10], buf[11]);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; 16; ++i)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 uuid[i] =3D grub_tolower (buf[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 uuid[16] =3D 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return uuid;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_udf_uuid (grub_device_t device, char **uuid)<br>
+{<br>
+=C2=A0 char *volset_ident;<br>
+=C2=A0 struct grub_udf_data *data;<br>
+=C2=A0 data =3D grub_udf_mount (device-&gt;disk);<br>
+<br>
+=C2=A0 if (data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 volset_ident =3D read_dstring (data-&gt;pvd.volset_id=
ent, sizeof (data-&gt;pvd.volset_ident), 0);<br>
+=C2=A0 =C2=A0 =C2=A0 if (volset_ident)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *uuid =3D gen_uuid_from_volset (volset_=
ident);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (volset_ident);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *uuid =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (data);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 *uuid =3D 0;<br>
+<br>
+=C2=A0 return grub_errno;<br>
+}<br>
+<br>
=C2=A0static struct grub_fs grub_udf_fs =3D {<br>
=C2=A0 =C2=A0.name =3D &quot;udf&quot;,<br>
=C2=A0 =C2=A0.dir =3D grub_udf_dir,<br>
@@ -1232,6 +1350,7 @@ static struct grub_fs grub_udf_fs =3D {<br>
=C2=A0 =C2=A0.read =3D grub_udf_read,<br>
=C2=A0 =C2=A0.close =3D grub_udf_close,<br>
=C2=A0 =C2=A0.label =3D grub_udf_label,<br>
+=C2=A0 .uuid =3D grub_udf_uuid,<br>
=C2=A0#ifdef GRUB_UTIL<br>
=C2=A0 =C2=A0.reserved_first_sector =3D 1,<br>
=C2=A0 =C2=A0.blocklist_install =3D 1,<br>
--<br>
1.7.9.5<br>
<br>
</blockquote></div>

--94eb2c0541f0209d2205562bce02--

