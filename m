Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnU86-0000F8-65
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 11:42:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42529)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU82-000080-63
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:42:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU7v-0003mE-8z
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:42:26 -0400
Received: from mail-wg0-x22d.google.com ([2a00:1450:400c:c00::22d]:33192)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnU7u-0003lv-Th
	for grub-devel@gnu.org; Wed, 29 Apr 2015 11:42:19 -0400
Received: by wgin8 with SMTP id n8so32888842wgi.0
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 08:42:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=I3ywHaUdG/MlzwPm4Jp51JoQkmYdtR+hymjIlVPW7EM=;
	b=t8jBw4ERMh09xgk6kJTrvo6l/iYeAO/IVTAO5IQvXwn6NMKsKi3IhPs/XZiGgoUeY8
	r1gyXxlzO9m4pH56jNBDF14L4w2qxdQH/kUs4gmqfcE9z+JO+AVjipJA54X6vMaicWPv
	FUAw4/uFyu1nAbEU/Fhfy8E715tw8hJBZ9EDr3I8h5GoEUL5ClCAA3WUeyFsp+I6YtiT
	gD7s3pLeMPtX9CkuH08w3KsQvX7Kxsl3KzJhf5g3B528wZSEaV0LvwNgI3TnBvLAW6j8
	eUamqCOFEcQrZW7xpQ+YPUG0oGS0qaQ0d1oEWPeagPr8zpOdh+kfJ/GwwCbwppza1sPM
	UHpQ==
MIME-Version: 1.0
X-Received: by 10.194.161.193 with SMTP id xu1mr42664067wjb.48.1430322138266; 
	Wed, 29 Apr 2015 08:42:18 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:42:18 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 08:42:18 -0700 (PDT)
In-Reply-To: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
References: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
Date: Wed, 29 Apr 2015 17:42:18 +0200
Message-ID: <CAEaD8JOtz95gf4i2WBmt5F5Fvta6+ozs1bkrdB3nKM8FccwKNA@mail.gmail.com>
Subject: Re: [PATCH 1/2] efidisk: move device path helpers in core for efinet
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0141ab74f745550514ded214
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22d
Cc: mmazur@kernel.pl, mchang@suse.com, edk2-devel@lists.sourceforge.net,
	msalter@redhat.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Apr 2015 15:42:28 -0000

--089e0141ab74f745550514ded214
Content-Type: text/plain; charset=UTF-8

Go ahead
On Apr 19, 2015 10:02 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:

> ---
>  grub-core/disk/efi/efidisk.c | 61
> ++++++++------------------------------------
>  grub-core/kern/efi/efi.c     | 41 +++++++++++++++++++++++++++++
>  include/grub/efi/efi.h       |  4 +++
>  3 files changed, 55 insertions(+), 51 deletions(-)
>
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index 60a6d3c..a8783a3 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -43,47 +43,6 @@ static struct grub_efidisk_data *fd_devices;
>  static struct grub_efidisk_data *hd_devices;
>  static struct grub_efidisk_data *cd_devices;
>
> -/* Duplicate a device path.  */
> -static grub_efi_device_path_t *
> -duplicate_device_path (const grub_efi_device_path_t *dp)
> -{
> -  grub_efi_device_path_t *p;
> -  grub_size_t total_size = 0;
> -
> -  for (p = (grub_efi_device_path_t *) dp;
> -       ;
> -       p = GRUB_EFI_NEXT_DEVICE_PATH (p))
> -    {
> -      total_size += GRUB_EFI_DEVICE_PATH_LENGTH (p);
> -      if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (p))
> -       break;
> -    }
> -
> -  p = grub_malloc (total_size);
> -  if (! p)
> -    return 0;
> -
> -  grub_memcpy (p, dp, total_size);
> -  return p;
> -}
> -
> -/* Return the device path node right before the end node.  */
> -static grub_efi_device_path_t *
> -find_last_device_path (const grub_efi_device_path_t *dp)
> -{
> -  grub_efi_device_path_t *next, *p;
> -
> -  if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))
> -    return 0;
> -
> -  for (p = (grub_efi_device_path_t *) dp, next =
> GRUB_EFI_NEXT_DEVICE_PATH (p);
> -       ! GRUB_EFI_END_ENTIRE_DEVICE_PATH (next);
> -       p = next, next = GRUB_EFI_NEXT_DEVICE_PATH (next))
> -    ;
> -
> -  return p;
> -}
> -
>  static struct grub_efidisk_data *
>  make_devices (void)
>  {
> @@ -110,7 +69,7 @@ make_devices (void)
>        if (! dp)
>         continue;
>
> -      ldp = find_last_device_path (dp);
> +      ldp = grub_efi_find_last_device_path (dp);
>        if (! ldp)
>         /* This is empty. Why?  */
>         continue;
> @@ -150,11 +109,11 @@ find_parent_device (struct grub_efidisk_data
> *devices,
>    grub_efi_device_path_t *dp, *ldp;
>    struct grub_efidisk_data *parent;
>
> -  dp = duplicate_device_path (d->device_path);
> +  dp = grub_efi_duplicate_device_path (d->device_path);
>    if (! dp)
>      return 0;
>
> -  ldp = find_last_device_path (dp);
> +  ldp = grub_efi_find_last_device_path (dp);
>    ldp->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
>    ldp->subtype = GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;
>    ldp->length = sizeof (*ldp);
> @@ -180,11 +139,11 @@ is_child (struct grub_efidisk_data *child,
>    grub_efi_device_path_t *dp, *ldp;
>    int ret;
>
> -  dp = duplicate_device_path (child->device_path);
> +  dp = grub_efi_duplicate_device_path (child->device_path);
>    if (! dp)
>      return 0;
>
> -  ldp = find_last_device_path (dp);
> +  ldp = grub_efi_find_last_device_path (dp);
>    ldp->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
>    ldp->subtype = GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;
>    ldp->length = sizeof (*ldp);
> @@ -207,8 +166,8 @@ add_device (struct grub_efidisk_data **devices, struct
> grub_efidisk_data *d)
>      {
>        int ret;
>
> -      ret = grub_efi_compare_device_paths (find_last_device_path
> ((*p)->device_path),
> -                                          find_last_device_path
> (d->device_path));
> +      ret = grub_efi_compare_device_paths (grub_efi_find_last_device_path
> ((*p)->device_path),
> +                                          grub_efi_find_last_device_path
> (d->device_path));
>        if (ret == 0)
>         ret = grub_efi_compare_device_paths ((*p)->device_path,
>                                              d->device_path);
> @@ -795,7 +754,7 @@ grub_efidisk_get_device_name (grub_efi_handle_t
> *handle)
>    if (! dp)
>      return 0;
>
> -  ldp = find_last_device_path (dp);
> +  ldp = grub_efi_find_last_device_path (dp);
>    if (! ldp)
>      return 0;
>
> @@ -810,14 +769,14 @@ grub_efidisk_get_device_name (grub_efi_handle_t
> *handle)
>
>        /* It is necessary to duplicate the device path so that GRUB
>          can overwrite it.  */
> -      dup_dp = duplicate_device_path (dp);
> +      dup_dp = grub_efi_duplicate_device_path (dp);
>        if (! dup_dp)
>         return 0;
>
>        while (1)
>         {
>           grub_efi_device_path_t *dup_ldp;
> -         dup_ldp = find_last_device_path (dup_dp);
> +         dup_ldp = grub_efi_find_last_device_path (dup_dp);
>           if (!(GRUB_EFI_DEVICE_PATH_TYPE (dup_ldp) ==
> GRUB_EFI_MEDIA_DEVICE_PATH_TYPE
>                 && (GRUB_EFI_DEVICE_PATH_SUBTYPE (dup_ldp) ==
> GRUB_EFI_CDROM_DEVICE_PATH_SUBTYPE
>                     || GRUB_EFI_DEVICE_PATH_SUBTYPE (dup_ldp) ==
> GRUB_EFI_HARD_DRIVE_DEVICE_PATH_SUBTYPE)))
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index b9eb1ab..49a1501 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -394,6 +394,47 @@ grub_efi_get_device_path (grub_efi_handle_t handle)
>                                  GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
>  }
>
> +/* Return the device path node right before the end node.  */
> +grub_efi_device_path_t *
> +grub_efi_find_last_device_path (const grub_efi_device_path_t *dp)
> +{
> +  grub_efi_device_path_t *next, *p;
> +
> +  if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))
> +    return 0;
> +
> +  for (p = (grub_efi_device_path_t *) dp, next =
> GRUB_EFI_NEXT_DEVICE_PATH (p);
> +       ! GRUB_EFI_END_ENTIRE_DEVICE_PATH (next);
> +       p = next, next = GRUB_EFI_NEXT_DEVICE_PATH (next))
> +    ;
> +
> +  return p;
> +}
> +
> +/* Duplicate a device path.  */
> +grub_efi_device_path_t *
> +grub_efi_duplicate_device_path (const grub_efi_device_path_t *dp)
> +{
> +  grub_efi_device_path_t *p;
> +  grub_size_t total_size = 0;
> +
> +  for (p = (grub_efi_device_path_t *) dp;
> +       ;
> +       p = GRUB_EFI_NEXT_DEVICE_PATH (p))
> +    {
> +      total_size += GRUB_EFI_DEVICE_PATH_LENGTH (p);
> +      if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (p))
> +       break;
> +    }
> +
> +  p = grub_malloc (total_size);
> +  if (! p)
> +    return 0;
> +
> +  grub_memcpy (p, dp, total_size);
> +  return p;
> +}
> +
>  static void
>  dump_vendor_path (const char *type, grub_efi_vendor_device_path_t *vendor)
>  {
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 489cf9e..0e6fd86 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -53,6 +53,10 @@ void EXPORT_FUNC(grub_efi_print_device_path)
> (grub_efi_device_path_t *dp);
>  char *EXPORT_FUNC(grub_efi_get_filename) (grub_efi_device_path_t *dp);
>  grub_efi_device_path_t *
>  EXPORT_FUNC(grub_efi_get_device_path) (grub_efi_handle_t handle);
> +grub_efi_device_path_t *
> +EXPORT_FUNC(grub_efi_find_last_device_path) (const grub_efi_device_path_t
> *dp);
> +grub_efi_device_path_t *
> +EXPORT_FUNC(grub_efi_duplicate_device_path) (const grub_efi_device_path_t
> *dp);
>  grub_err_t EXPORT_FUNC (grub_efi_finish_boot_services) (grub_efi_uintn_t
> *outbuf_size, void *outbuf,
>                                                         grub_efi_uintn_t
> *map_key,
>                                                         grub_efi_uintn_t
> *efi_desc_size,
> --
> 2.1.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0141ab74f745550514ded214
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Go ahead</p>
<div class=3D"gmail_quote">On Apr 19, 2015 10:02 AM, &quot;Andrei Borzenkov=
&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&g=
t; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">---<br>
=C2=A0grub-core/disk/efi/efidisk.c | 61 ++++++++---------------------------=
---------<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0| 41 ++++++++++++++++++++=
+++++++++<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 4 +++<br>
=C2=A03 files changed, 55 insertions(+), 51 deletions(-)<br>
<br>
diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c<br=
>
index 60a6d3c..a8783a3 100644<br>
--- a/grub-core/disk/efi/efidisk.c<br>
+++ b/grub-core/disk/efi/efidisk.c<br>
@@ -43,47 +43,6 @@ static struct grub_efidisk_data *fd_devices;<br>
=C2=A0static struct grub_efidisk_data *hd_devices;<br>
=C2=A0static struct grub_efidisk_data *cd_devices;<br>
<br>
-/* Duplicate a device path.=C2=A0 */<br>
-static grub_efi_device_path_t *<br>
-duplicate_device_path (const grub_efi_device_path_t *dp)<br>
-{<br>
-=C2=A0 grub_efi_device_path_t *p;<br>
-=C2=A0 grub_size_t total_size =3D 0;<br>
-<br>
-=C2=A0 for (p =3D (grub_efi_device_path_t *) dp;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0p =3D GRUB_EFI_NEXT_DEVICE_PATH (p))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 total_size +=3D GRUB_EFI_DEVICE_PATH_LENGTH (p);<br>
-=C2=A0 =C2=A0 =C2=A0 if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (p))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 p =3D grub_malloc (total_size);<br>
-=C2=A0 if (! p)<br>
-=C2=A0 =C2=A0 return 0;<br>
-<br>
-=C2=A0 grub_memcpy (p, dp, total_size);<br>
-=C2=A0 return p;<br>
-}<br>
-<br>
-/* Return the device path node right before the end node.=C2=A0 */<br>
-static grub_efi_device_path_t *<br>
-find_last_device_path (const grub_efi_device_path_t *dp)<br>
-{<br>
-=C2=A0 grub_efi_device_path_t *next, *p;<br>
-<br>
-=C2=A0 if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))<br>
-=C2=A0 =C2=A0 return 0;<br>
-<br>
-=C2=A0 for (p =3D (grub_efi_device_path_t *) dp, next =3D GRUB_EFI_NEXT_DE=
VICE_PATH (p);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0! GRUB_EFI_END_ENTIRE_DEVICE_PATH (next);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0p =3D next, next =3D GRUB_EFI_NEXT_DEVICE_PATH =
(next))<br>
-=C2=A0 =C2=A0 ;<br>
-<br>
-=C2=A0 return p;<br>
-}<br>
-<br>
=C2=A0static struct grub_efidisk_data *<br>
=C2=A0make_devices (void)<br>
=C2=A0{<br>
@@ -110,7 +69,7 @@ make_devices (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (! dp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 ldp =3D find_last_device_path (dp);<br>
+=C2=A0 =C2=A0 =C2=A0 ldp =3D grub_efi_find_last_device_path (dp);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (! ldp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* This is empty. Why?=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
@@ -150,11 +109,11 @@ find_parent_device (struct grub_efidisk_data *devices=
,<br>
=C2=A0 =C2=A0grub_efi_device_path_t *dp, *ldp;<br>
=C2=A0 =C2=A0struct grub_efidisk_data *parent;<br>
<br>
-=C2=A0 dp =3D duplicate_device_path (d-&gt;device_path);<br>
+=C2=A0 dp =3D grub_efi_duplicate_device_path (d-&gt;device_path);<br>
=C2=A0 =C2=A0if (! dp)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
-=C2=A0 ldp =3D find_last_device_path (dp);<br>
+=C2=A0 ldp =3D grub_efi_find_last_device_path (dp);<br>
=C2=A0 =C2=A0ldp-&gt;type =3D GRUB_EFI_END_DEVICE_PATH_TYPE;<br>
=C2=A0 =C2=A0ldp-&gt;subtype =3D GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;<b=
r>
=C2=A0 =C2=A0ldp-&gt;length =3D sizeof (*ldp);<br>
@@ -180,11 +139,11 @@ is_child (struct grub_efidisk_data *child,<br>
=C2=A0 =C2=A0grub_efi_device_path_t *dp, *ldp;<br>
=C2=A0 =C2=A0int ret;<br>
<br>
-=C2=A0 dp =3D duplicate_device_path (child-&gt;device_path);<br>
+=C2=A0 dp =3D grub_efi_duplicate_device_path (child-&gt;device_path);<br>
=C2=A0 =C2=A0if (! dp)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
-=C2=A0 ldp =3D find_last_device_path (dp);<br>
+=C2=A0 ldp =3D grub_efi_find_last_device_path (dp);<br>
=C2=A0 =C2=A0ldp-&gt;type =3D GRUB_EFI_END_DEVICE_PATH_TYPE;<br>
=C2=A0 =C2=A0ldp-&gt;subtype =3D GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;<b=
r>
=C2=A0 =C2=A0ldp-&gt;length =3D sizeof (*ldp);<br>
@@ -207,8 +166,8 @@ add_device (struct grub_efidisk_data **devices, struct =
grub_efidisk_data *d)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0int ret;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_compare_device_paths (find_last_devi=
ce_path ((*p)-&gt;device_path),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 f=
ind_last_device_path (d-&gt;device_path));<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_compare_device_paths (grub_efi_find_=
last_device_path ((*p)-&gt;device_path),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_efi_find_last_device_path (d-&gt;device_path));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_compare_device_paths ((*p)-&gt=
;device_path,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0d-&gt;device_path);<br>
@@ -795,7 +754,7 @@ grub_efidisk_get_device_name (grub_efi_handle_t *handle=
)<br>
=C2=A0 =C2=A0if (! dp)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
-=C2=A0 ldp =3D find_last_device_path (dp);<br>
+=C2=A0 ldp =3D grub_efi_find_last_device_path (dp);<br>
=C2=A0 =C2=A0if (! ldp)<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
<br>
@@ -810,14 +769,14 @@ grub_efidisk_get_device_name (grub_efi_handle_t *hand=
le)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* It is necessary to duplicate the device path =
so that GRUB<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0can overwrite it.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 dup_dp =3D duplicate_device_path (dp);<br>
+=C2=A0 =C2=A0 =C2=A0 dup_dp =3D grub_efi_duplicate_device_path (dp);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (! dup_dp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_device_path_t *dup_ldp;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dup_ldp =3D find_last_device_path (dup_d=
p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dup_ldp =3D grub_efi_find_last_device_pa=
th (dup_dp);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!(GRUB_EFI_DEVICE_PATH_TYPE (dup_ldp=
) =3D=3D GRUB_EFI_MEDIA_DEVICE_PATH_TYPE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; (GRUB_EF=
I_DEVICE_PATH_SUBTYPE (dup_ldp) =3D=3D GRUB_EFI_CDROM_DEVICE_PATH_SUBTYPE<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || GR=
UB_EFI_DEVICE_PATH_SUBTYPE (dup_ldp) =3D=3D GRUB_EFI_HARD_DRIVE_DEVICE_PATH=
_SUBTYPE)))<br>
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br>
index b9eb1ab..49a1501 100644<br>
--- a/grub-core/kern/efi/efi.c<br>
+++ b/grub-core/kern/efi/efi.c<br>
@@ -394,6 +394,47 @@ grub_efi_get_device_path (grub_efi_handle_t handle)<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_OPEN_PROTOCOL_GET_PRO=
TOCOL);<br>
=C2=A0}<br>
<br>
+/* Return the device path node right before the end node.=C2=A0 */<br>
+grub_efi_device_path_t *<br>
+grub_efi_find_last_device_path (const grub_efi_device_path_t *dp)<br>
+{<br>
+=C2=A0 grub_efi_device_path_t *next, *p;<br>
+<br>
+=C2=A0 if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (dp))<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 for (p =3D (grub_efi_device_path_t *) dp, next =3D GRUB_EFI_NEXT_DE=
VICE_PATH (p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0! GRUB_EFI_END_ENTIRE_DEVICE_PATH (next);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0p =3D next, next =3D GRUB_EFI_NEXT_DEVICE_PATH =
(next))<br>
+=C2=A0 =C2=A0 ;<br>
+<br>
+=C2=A0 return p;<br>
+}<br>
+<br>
+/* Duplicate a device path.=C2=A0 */<br>
+grub_efi_device_path_t *<br>
+grub_efi_duplicate_device_path (const grub_efi_device_path_t *dp)<br>
+{<br>
+=C2=A0 grub_efi_device_path_t *p;<br>
+=C2=A0 grub_size_t total_size =3D 0;<br>
+<br>
+=C2=A0 for (p =3D (grub_efi_device_path_t *) dp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0p =3D GRUB_EFI_NEXT_DEVICE_PATH (p))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 total_size +=3D GRUB_EFI_DEVICE_PATH_LENGTH (p);<br>
+=C2=A0 =C2=A0 =C2=A0 if (GRUB_EFI_END_ENTIRE_DEVICE_PATH (p))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 p =3D grub_malloc (total_size);<br>
+=C2=A0 if (! p)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 grub_memcpy (p, dp, total_size);<br>
+=C2=A0 return p;<br>
+}<br>
+<br>
=C2=A0static void<br>
=C2=A0dump_vendor_path (const char *type, grub_efi_vendor_device_path_t *ve=
ndor)<br>
=C2=A0{<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index 489cf9e..0e6fd86 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -53,6 +53,10 @@ void EXPORT_FUNC(grub_efi_print_device_path) (grub_efi_d=
evice_path_t *dp);<br>
=C2=A0char *EXPORT_FUNC(grub_efi_get_filename) (grub_efi_device_path_t *dp)=
;<br>
=C2=A0grub_efi_device_path_t *<br>
=C2=A0EXPORT_FUNC(grub_efi_get_device_path) (grub_efi_handle_t handle);<br>
+grub_efi_device_path_t *<br>
+EXPORT_FUNC(grub_efi_find_last_device_path) (const grub_efi_device_path_t =
*dp);<br>
+grub_efi_device_path_t *<br>
+EXPORT_FUNC(grub_efi_duplicate_device_path) (const grub_efi_device_path_t =
*dp);<br>
=C2=A0grub_err_t EXPORT_FUNC (grub_efi_finish_boot_services) (grub_efi_uint=
n_t *outbuf_size, void *outbuf,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t *map_key,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t *efi_desc=
_size,<br>
--<br>
2.1.4<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e0141ab74f745550514ded214--

