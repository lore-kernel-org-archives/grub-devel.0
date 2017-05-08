Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d7iU3-0004g1-4O
	for mharc-grub-devel@gnu.org; Mon, 08 May 2017 09:13:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7iTw-0004fE-GX
	for grub-devel@gnu.org; Mon, 08 May 2017 09:13:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7iTu-0000iL-Jq
	for grub-devel@gnu.org; Mon, 08 May 2017 09:13:44 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:33442)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d7iTu-0000i2-D6
	for grub-devel@gnu.org; Mon, 08 May 2017 09:13:42 -0400
Received: by mail-yw0-x241.google.com with SMTP id 203so5033035ywe.0
	for <grub-devel@gnu.org>; Mon, 08 May 2017 06:13:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=7dF5kNqbUz2PsKqFDSz9aaUnqmyQcNZ4+qoeedmSJMw=;
	b=gCsSzmJP6TeDDwvcensWrDcVPvts90ApFwB8PrYGsbs/8BUz0cE9wiUIi6Qine2VVL
	c4efPbARb5I1RYyFlplAwuuC7VyS2l7omNInJCFFAMKOA8kQQI4PFd9KRy0pKvz89+aM
	Kpo875kczxQq9I1+RlMwCnUzMs15CQiQ5U78UHiDWrONyjQOP4yZWPUASEbPV1cMpxfP
	Bly+2U25EFtdS0hDdv9AtKVQ5v2l0NUgnDEs3BVVbZ/x7Zh4QvyJciobRGlrI5s2fZ2x
	Dse7TGxUelljxzsp6NxhLVqDRhOUbBzPctItWWbusrclcxtfsKsPEqAvFgiQUnz712r8
	jLOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=7dF5kNqbUz2PsKqFDSz9aaUnqmyQcNZ4+qoeedmSJMw=;
	b=AVkyZsmRQG8Dnld7BIemxDrzGJNNkDlAIMQjpnV6idEQoXPXtvtcjj0eTflF8mvvZi
	73SgXFflzO/cSST72tYqNblT0YhzyDuol3xDkSHEjdXMbrAOcUEu5xJzIwLJOu90Hfxh
	xQSV5kNH4DOsecohHoPvkJ1mwjOdVJsdABoRMvsWUY3Q7REQaX7ycPj6OQ7hwJE/Vc4P
	zZpovWkpeRomeAVEJYTqqouPZxYz5BMWhbE1cb/Fq62nrDi/1TFDpqFSU70NKo849feD
	YsxlMsiNBe2AhtRclDrKAfQVw298L2/YRtAmMcpopPMOPOls2wiOt2MhwR6WbYH1/Gg4
	q7JA==
X-Gm-Message-State: AN3rC/7fGBQdFqSZepLFdTQQBUfWcugCc489gYlvsYDlpX1eq5QIKJns
	HuOCGqUmi/Ra5FpwozSC8+/AMjqlmw==
X-Received: by 10.129.1.215 with SMTP id 206mr37617706ywb.315.1494249220348;
	Mon, 08 May 2017 06:13:40 -0700 (PDT)
MIME-Version: 1.0
References: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
In-Reply-To: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 08 May 2017 13:13:28 +0000
Message-ID: <CAEaD8JM7T8KPz1UFmJwsq7bNAKmAbWVYQFxpXTNZxzYz_6hr-w@mail.gmail.com>
Subject: Re: [PATCH] * grub-core/fs/udf.c: Add support for UUID
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali.rohar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1142933efc1f72054f030104
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Mon, 08 May 2017 13:13:49 -0000

--001a1142933efc1f72054f030104
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Apr 10, 2017, 23:17 Pali Roh=C3=A1r <pali.rohar@gmail.com> wrote:

> Use same algorithm as in libblkid from util-linux.
> ---
>  grub-core/fs/udf.c |  136
> ++++++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 131 insertions(+), 5 deletions(-)
>
> diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
> index 839bff8..a4baa4c 100644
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
> @@ -821,7 +858,7 @@ grub_udf_get_cluster_sector (grub_disk_t disk,
> grub_uint64_t *sec_per_lcn)
>  #endif
>
>  static char *
> -read_string (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)
> +read_string (const grub_uint8_t *raw, grub_size_t sz, char *outbuf, int
> normalize_utf8)
>
Normalize isn't the right word. And it's not utf-8 but latin1 (called
compressed utf-16 by udf docs).
Are you sure you handle utf-16 case correctly? What is the expected
behavior in those cases? Ideally you may want to just parse raw string in
caller

>  {
>    grub_uint16_t *utf16 =3D NULL;
>    grub_size_t utf16len =3D 0;
> @@ -832,6 +869,15 @@ read_string (const grub_uint8_t *raw, grub_size_t sz=
,
> char *outbuf)
>    if (raw[0] !=3D 8 && raw[0] !=3D 16)
>      return NULL;
>
> +  if (raw[0] =3D=3D 8 && !normalize_utf8)
> +    {
> +      if (!outbuf)
> +        outbuf =3D grub_strndup ((char *)raw + 1, sz - 1);
> +      else
> +        grub_memcpy (outbuf, raw + 1, sz - 1);
> +      return outbuf;
> +    }
> +
>    if (raw[0] =3D=3D 8)
>      {
>        unsigned i;
> @@ -923,7 +969,7 @@ grub_udf_iterate_dir (grub_fshelp_node_t dir,
>                   !=3D dirent.file_ident_length)
>                 return 0;
>
> -             filename =3D read_string (raw, dirent.file_ident_length, 0)=
;
> +             filename =3D read_string (raw, dirent.file_ident_length, 0,=
 1);
>               if (!filename)
>                 grub_print_error ();
>
> @@ -1009,7 +1055,7 @@ grub_udf_read_symlink (grub_fshelp_node_t node)
>           /* in 4 + n bytes. out, at most: 1 + 2 * n bytes.  */
>           if (optr !=3D out)
>             *optr++ =3D '/';
> -         if (!read_string (ptr + 4, s - 4, optr))
> +         if (!read_string (ptr + 4, s - 4, optr, 1))
>             goto fail;
>           optr +=3D grub_strlen (optr);
>           break;
> @@ -1197,7 +1243,7 @@ grub_udf_label (grub_device_t device, char **label)
>
>    if (data)
>      {
> -      *label =3D read_string (data->lvd.ident, sizeof (data->lvd.ident),=
 0);
> +      *label =3D read_string (data->lvd.ident, sizeof (data->lvd.ident),=
 0,
> 1);
>        grub_free (data);
>      }
>    else
> @@ -1206,6 +1252,85 @@ grub_udf_label (grub_device_t device, char **label=
)
>    return grub_errno;
>  }
>
> +static char *
> +gen_uuid_from_volset (char *volset_ident)
> +{
> +  grub_size_t i;
> +  grub_size_t len;
> +  grub_size_t binpos;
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
> +  binpos =3D 16;
> +  for (i =3D 0; i < len; ++i)
> +    {
> +      if (!grub_isalnum (buf[i]))
>
That looks real weird. What if first byte of UUID is 'a'? What if alnum
part contains non-English chars.
I have to admit I don't get what expected behaviour is. Can you elaborate
on this and enable UUID test in udf_test to check that UUID matches blkid?

> +        {
> +          binpos =3D i;
> +          break;
> +        }
> +    }
> +
> +  if (binpos < 8)
> +    {
> +      grub_snprintf (uuid, 17, "%02x%02x%02x%02x%02x%02x%02x%02x",
> +                    buf[0], buf[1], buf[2], buf[3],
> +                    buf[4], buf[5], buf[6], buf[7]);
> +    }
> +  else if (binpos < 16)
> +    {
> +      grub_memcpy (uuid, buf, 8);
> +      grub_snprintf (uuid+8, 9, "%02x%02x%02x%02x",
> +                    buf[8], buf[9], buf[10], buf[11]);
> +    }
> +  else
> +    {
> +      grub_memcpy (uuid, buf, 16);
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
> +      volset_ident =3D read_string (data->pvd.volset_ident, sizeof
> (data->pvd.volset_ident), 0, 0);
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
> @@ -1213,6 +1338,7 @@ static struct grub_fs grub_udf_fs =3D {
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1142933efc1f72054f030104
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, Apr 10, 2017, 2=
3:17 Pali Roh=C3=A1r &lt;<a href=3D"mailto:pali.rohar@gmail.com">pali.rohar=
@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Use same=
 algorithm as in libblkid from util-linux.<br>
---<br>
=C2=A0grub-core/fs/udf.c |=C2=A0 136 ++++++++++++++++++++++++++++++++++++++=
++++++++++++--<br>
=C2=A01 file changed, 131 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c<br>
index 839bff8..a4baa4c 100644<br>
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
@@ -821,7 +858,7 @@ grub_udf_get_cluster_sector (grub_disk_t disk, grub_uin=
t64_t *sec_per_lcn)<br>
=C2=A0#endif<br>
<br>
=C2=A0static char *<br>
-read_string (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)<br>
+read_string (const grub_uint8_t *raw, grub_size_t sz, char *outbuf, int no=
rmalize_utf8)<br></blockquote></div><div>Normalize isn&#39;t the right word=
. And it&#39;s not utf-8 but latin1 (called compressed utf-16 by udf docs).=
</div><div>Are you sure you handle utf-16 case correctly? What is the expec=
ted behavior in those cases? Ideally you may want to just parse raw string =
in caller</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint16_t *utf16 =3D NULL;<br>
=C2=A0 =C2=A0grub_size_t utf16len =3D 0;<br>
@@ -832,6 +869,15 @@ read_string (const grub_uint8_t *raw, grub_size_t sz, =
char *outbuf)<br>
=C2=A0 =C2=A0if (raw[0] !=3D 8 &amp;&amp; raw[0] !=3D 16)<br>
=C2=A0 =C2=A0 =C2=A0return NULL;<br>
<br>
+=C2=A0 if (raw[0] =3D=3D 8 &amp;&amp; !normalize_utf8)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!outbuf)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 outbuf =3D grub_strndup ((char *)raw + 1, sz -=
 1);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (outbuf, raw + 1, sz - 1);<br>
+=C2=A0 =C2=A0 =C2=A0 return outbuf;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (raw[0] =3D=3D 8)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned i;<br>
@@ -923,7 +969,7 @@ grub_udf_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D dirent.=
file_ident_length)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filename =3D read_string (=
raw, dirent.file_ident_length, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filename =3D read_string (=
raw, dirent.file_ident_length, 0, 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!filename)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ()=
;<br>
<br>
@@ -1009,7 +1055,7 @@ grub_udf_read_symlink (grub_fshelp_node_t node)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* in 4 + n bytes. out, at most: 1 + 2 *=
 n bytes.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (optr !=3D out)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *optr++ =3D &#39;/&#39;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!read_string (ptr + 4, s - 4, optr))=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!read_string (ptr + 4, s - 4, optr, =
1))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 optr +=3D grub_strlen (optr);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
@@ -1197,7 +1243,7 @@ grub_udf_label (grub_device_t device, char **label)<b=
r>
<br>
=C2=A0 =C2=A0if (data)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 *label =3D read_string (data-&gt;lvd.ident, sizeof (d=
ata-&gt;lvd.ident), 0);<br>
+=C2=A0 =C2=A0 =C2=A0 *label =3D read_string (data-&gt;lvd.ident, sizeof (d=
ata-&gt;lvd.ident), 0, 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (data);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else<br>
@@ -1206,6 +1252,85 @@ grub_udf_label (grub_device_t device, char **label)<=
br>
=C2=A0 =C2=A0return grub_errno;<br>
=C2=A0}<br>
<br>
+static char *<br>
+gen_uuid_from_volset (char *volset_ident)<br>
+{<br>
+=C2=A0 grub_size_t i;<br>
+=C2=A0 grub_size_t len;<br>
+=C2=A0 grub_size_t binpos;<br>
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
+=C2=A0 binpos =3D 16;<br>
+=C2=A0 for (i =3D 0; i &lt; len; ++i)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!grub_isalnum (buf[i]))<br></blockquote></div><di=
v>That looks real weird. What if first byte of UUID is &#39;a&#39;? What if=
 alnum part contains non-English chars.</div><div>I have to admit I don&#39=
;t get what expected behaviour is. Can you elaborate on this and enable UUI=
D test in udf_test to check that UUID matches blkid?</div><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 binpos =3D i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (binpos &lt; 8)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (uuid, 17, &quot;%02x%02x%02x%02x%02x%0=
2x%02x%02x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
0], buf[1], buf[2], buf[3],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
4], buf[5], buf[6], buf[7]);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else if (binpos &lt; 16)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_memcpy (uuid, buf, 8);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (uuid+8, 9, &quot;%02x%02x%02x%02x&quot=
;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[=
8], buf[9], buf[10], buf[11]);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_memcpy (uuid, buf, 16);<br>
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
+=C2=A0 =C2=A0 =C2=A0 volset_ident =3D read_string (data-&gt;pvd.volset_ide=
nt, sizeof (data-&gt;pvd.volset_ident), 0, 0);<br>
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
@@ -1213,6 +1338,7 @@ static struct grub_fs grub_udf_fs =3D {<br>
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
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1142933efc1f72054f030104--

