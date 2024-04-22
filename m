Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7325C4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 13:33:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rytmy-0002Ra-0t; Mon, 22 Apr 2024 09:32:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rytmv-0002RP-Pd
 for grub-devel@gnu.org; Mon, 22 Apr 2024 09:32:53 -0400
Received: from mail-yb1-xb2a.google.com ([2607:f8b0:4864:20::b2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rytmt-0005OA-Ct
 for grub-devel@gnu.org; Mon, 22 Apr 2024 09:32:53 -0400
Received: by mail-yb1-xb2a.google.com with SMTP id
 3f1490d57ef6-dc25e12cc63so4879740276.0
 for <grub-devel@gnu.org>; Mon, 22 Apr 2024 06:32:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1713792769; x=1714397569; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=nsAYYrppfMP9e2kOiDqVdmTbSqXuF/BL/cq/Nrwboro=;
 b=WrEvzvRcp2t0Kq72vQdWNCdRLtRykm50+gKV0EsY2xb80TNx70SME1+a7pkAS1ksVB
 EZQ326uzmMYY9VDtwGaBL/M7PmPPkjSGsyvLV71XRiZuja0r9Q4IPKRfMm3ouajLuuIO
 FH0MhK7kmHe5PVOphyrRdLL90pyZ35kJ7XGEwdCCp9fckHbQMbUIizfDmcOLzE7nfCu3
 wyhjREyvWnmeKPAgblM6mYw5sQXo8XZ/KpAiiw9mGig2pDjG4oMbgV9xIaAnI7lhvayr
 L9xdFsw0300URx41j2Gy65c1rEPFi/RvxJqwyhxuU8M+qN6fm2mZblKcYvBoOONHxvnR
 UHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713792769; x=1714397569;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=nsAYYrppfMP9e2kOiDqVdmTbSqXuF/BL/cq/Nrwboro=;
 b=q8qr+MIe5i7pv5dap1wN3n2DTtHJbSt7VwEF8M/Oc9dAkY/gX2DATzPlgo66qnwb0c
 tqyXLfAWe4TUv6zhMNSAS7bRPqPCTwVozFrhnxn56x3uMePwPFYYpjXUOnhN3un3pMPM
 jY8rCcrmqTDyj++0A/6whH4l53M0eMNdZpRGkZrDRJCzIzvqQjI7DyYcpcGNRQ/KR/UY
 OQkod9c6d+vXxIfvByQPX608mgcPZZ69Byn8HBCJBIcQRvERKTv9rtJ58bOjN2qUcExv
 bWnRB477wYL3Mh6om8N/HUhCdW/rLkO34di8zXLO+7pKmGuApVwjyaX55LGO3K8uAS6j
 BvDw==
X-Gm-Message-State: AOJu0YxxJcaQVV+l5KKUr++QeVm57fxAMmJxhEDV4vnykovxMdA8SIQ9
 srqA5vst8kboOyQQ52JprOPU9AxbVU6L/cG1RR07VpnnsW9u05SGhmpm18JI9Niq5nDmiVaoJdx
 wbfEUvYpd0nMelsX25R7BMNvDVFkFz0Cd+BE=
X-Google-Smtp-Source: AGHT+IEjnE9K+E/j0fl9rWtcOT72KzLgFPqRn130WdUhRA5i+zXG9FHdagVcIyH9Cif369ZfHGy6fXfglbQMMnX2kec=
X-Received: by 2002:a25:360b:0:b0:dc7:3362:4b2f with SMTP id
 d11-20020a25360b000000b00dc733624b2fmr10539111yba.13.1713792768560; Mon, 22
 Apr 2024 06:32:48 -0700 (PDT)
MIME-Version: 1.0
References: <cover.323b8dbc65f9338524400bc0645528f116a7b0f7.1713790520.git-series.marmarek@invisiblethingslab.com>
 <605113d4992b44925fd30c165ffe9f12a453f5df.1713790520.git-series.marmarek@invisiblethingslab.com>
In-Reply-To: <605113d4992b44925fd30c165ffe9f12a453f5df.1713790520.git-series.marmarek@invisiblethingslab.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 22 Apr 2024 18:32:35 +0500
Message-ID: <CAEaD8JMjko=Oe5KL8JqOcwvMFoZsQ4o7=-nFq-YGLYPmTFgC7g@mail.gmail.com>
Subject: Re: [PATCH 2/2] Fix menu entry selection based on ID and title
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2a;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5410161191786575427=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5410161191786575427==
Content-Type: multipart/alternative; boundary="000000000000311d9b0616af799d"

--000000000000311d9b0616af799d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm unsure whether an id starting with a numeral should be considered valid
at all. Variable named 0x would be incorrect

Le lun. 22 avr. 2024, 17:57, Marek Marczykowski-G=C3=B3recki <
marmarek@invisiblethingslab.com> a =C3=A9crit :

> From: Peter Jones <pjones@redhat.com>
>
> Currently if grub_strtoul(saved_entry_value, NULL, 0) does not return an
> error, we assume the value it has produced is a correct index into our
> menu entry list, and do not try to interpret the value as the "id" or
> "title" .  In cases where "id" or "title" start with a numeral, this
> makes them impossible to use as selection criteria.
>
> This patch splits the search into three phases - matching id, matching
> title, and only once those have been exhausted, trying to interpret the
> ID as a numeral.  In that case, we also require that the entire string
> is numeric, not merely a string with leading numeric characters.
>
> Resolves: rhbz#1640979
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> [javierm: fix menu entry selection based on title]
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>  grub-core/normal/menu.c | 141 ++++++++++++++++++++---------------------
>  1 file changed, 71 insertions(+), 70 deletions(-)
>
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index 6444ee6..b0cfa32 100644
> --- a/grub-core/normal/menu.c
> +++ b/grub-core/normal/menu.c
> @@ -164,12 +164,12 @@ grub_menu_set_timeout (int timeout)
>  }
>
>  static int
> -menuentry_eq (const char *id, const char *spec)
> +menuentry_eq (const char *id, const char *spec, int limit)
>  {
>    const char *ptr1, *ptr2;
>    ptr1 =3D id;
>    ptr2 =3D spec;
> -  while (1)
> +  while (limit =3D=3D -1 || ptr1 - id <=3D limit)
>      {
>        if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
>         return ptr2 - spec;
> @@ -178,7 +178,11 @@ menuentry_eq (const char *id, const char *spec)
>        if (*ptr2 =3D=3D '>')
>         ptr2++;
>        if (*ptr1 !=3D *ptr2)
> -       return 0;
> +       {
> +         if (limit > -1 && ptr1 - id =3D=3D limit && !*ptr1 &&
> grub_isspace(*ptr2))
> +           return ptr1 -id -1;
> +         return 0;
> +       }
>        if (*ptr1 =3D=3D 0)
>         return ptr1 - id;
>        ptr1++;
> @@ -187,6 +191,58 @@ menuentry_eq (const char *id, const char *spec)
>    return 0;
>  }
>
> +static int
> +get_entry_number_helper(grub_menu_t menu,
> +                       const char * const val, const char ** const tail)
> +{
> +  /* See if the variable matches the title of a menu entry.  */
> +  int entry =3D -1;
> +  grub_menu_entry_t e;
> +  int i;
> +
> +  for (i =3D 0, e =3D menu->entry_list; e; i++)
> +    {
> +      int l =3D 0;
> +      while (val[l] && !grub_isspace(val[l]))
> +       l++;
> +
> +      if (menuentry_eq (e->id, val, l))
> +       {
> +         if (tail)
> +           *tail =3D val + l;
> +         return i;
> +       }
> +      e =3D e->next;
> +    }
> +
> +  for (i =3D 0, e =3D menu->entry_list; e; i++)
> +    {
> +
> +      if (menuentry_eq (e->title, val, -1))
> +       {
> +         if (tail)
> +           *tail =3D NULL;
> +         return i;
> +       }
> +      e =3D e->next;
> +    }
> +
> +  if (tail)
> +    *tail =3D NULL;
> +
> +  entry =3D (int) grub_strtoul (val, tail, 0);
> +  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER ||
> +      (*tail && **tail && !grub_isspace(**tail)))
> +    {
> +      entry =3D -1;
> +      if (tail)
> +       *tail =3D NULL;
> +      grub_errno =3D GRUB_ERR_NONE;
> +    }
> +
> +  return entry;
> +}
> +
>  /* Get the first entry number from the value of the environment variable
> NAME,
>     which is a space-separated list of non-negative integers.  The entry
> number
>     which is returned is stripped from the value of NAME.  If no entry
> number
> @@ -196,7 +252,6 @@ get_and_remove_first_entry_number (grub_menu_t menu,
> const char *name)
>  {
>    const char *val, *tail;
>    int entry;
> -  int sz =3D 0;
>
>    val =3D grub_env_get (name);
>    if (! val)
> @@ -204,50 +259,24 @@ get_and_remove_first_entry_number (grub_menu_t menu=
,
> const char *name)
>
>    grub_error_push ();
>
> -  entry =3D (int) grub_strtoul (val, &tail, 0);
> -
> -  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
> -    {
> -      /* See if the variable matches the title of a menu entry.  */
> -      grub_menu_entry_t e =3D menu->entry_list;
> -      int i;
> -
> -      for (i =3D 0; e; i++)
> -       {
> -         sz =3D menuentry_eq (e->title, val);
> -         if (sz < 1)
> -           sz =3D menuentry_eq (e->id, val);
> -
> -         if (sz >=3D 1)
> -           {
> -             entry =3D i;
> -             break;
> -           }
> -         e =3D e->next;
> -       }
> +  entry =3D get_entry_number_helper(menu, val, &tail);
> +  if (!(*tail =3D=3D 0 || grub_isspace(*tail)))
> +    entry =3D -1;
>
> -      if (sz > 0)
> -       grub_errno =3D GRUB_ERR_NONE;
> -
> -      if (! e)
> -       entry =3D -1;
> -    }
> -
> -  if (grub_errno =3D=3D GRUB_ERR_NONE)
> +  if (entry >=3D 0)
>      {
> -      if (sz > 0)
> -       tail +=3D sz;
> -
>        /* Skip whitespace to find the next entry.  */
>        while (*tail && grub_isspace (*tail))
>         tail++;
> -      grub_env_set (name, tail);
> +      if (*tail)
> +       grub_env_set (name, tail);
> +      else
> +       grub_env_unset (name);
>      }
>    else
>      {
>        grub_env_unset (name);
>        grub_errno =3D GRUB_ERR_NONE;
> -      entry =3D -1;
>      }
>
>    grub_error_pop ();
> @@ -524,6 +553,7 @@ static int
>  get_entry_number (grub_menu_t menu, const char *name)
>  {
>    const char *val;
> +  const char *tail;
>    int entry;
>
>    val =3D grub_env_get (name);
> @@ -531,38 +561,9 @@ get_entry_number (grub_menu_t menu, const char *name=
)
>      return -1;
>
>    grub_error_push ();
> -
> -  entry =3D (int) grub_strtoul (val, 0, 0);
> -
> -  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
> -    {
> -      /* See if the variable matches the title of a menu entry.  */
> -      grub_menu_entry_t e =3D menu->entry_list;
> -      int i;
> -
> -      grub_errno =3D GRUB_ERR_NONE;
> -
> -      for (i =3D 0; e; i++)
> -       {
> -         if (menuentry_eq (e->title, val)
> -             || menuentry_eq (e->id, val))
> -           {
> -             entry =3D i;
> -             break;
> -           }
> -         e =3D e->next;
> -       }
> -
> -      if (! e)
> -       entry =3D -1;
> -    }
> -
> -  if (grub_errno !=3D GRUB_ERR_NONE)
> -    {
> -      grub_errno =3D GRUB_ERR_NONE;
> -      entry =3D -1;
> -    }
> -
> +  entry =3D get_entry_number_helper(menu, val, &tail);
> +  if (tail && *tail !=3D '\0')
> +    entry =3D -1;
>    grub_error_pop ();
>
>    return entry;
> --
> git-series 0.9.1
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000311d9b0616af799d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I&#39;m unsure whether an id starting with a numeral shou=
ld be considered valid at all. Variable named 0x would be incorrect</div><b=
r><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. =
22 avr. 2024, 17:57, Marek Marczykowski-G=C3=B3recki &lt;<a href=3D"mailto:=
marmarek@invisiblethingslab.com">marmarek@invisiblethingslab.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Peter Jones=
 &lt;<a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"noreferr=
er">pjones@redhat.com</a>&gt;<br>
<br>
Currently if grub_strtoul(saved_entry_value, NULL, 0) does not return an<br=
>
error, we assume the value it has produced is a correct index into our<br>
menu entry list, and do not try to interpret the value as the &quot;id&quot=
; or<br>
&quot;title&quot; .=C2=A0 In cases where &quot;id&quot; or &quot;title&quot=
; start with a numeral, this<br>
makes them impossible to use as selection criteria.<br>
<br>
This patch splits the search into three phases - matching id, matching<br>
title, and only once those have been exhausted, trying to interpret the<br>
ID as a numeral.=C2=A0 In that case, we also require that the entire string=
<br>
is numeric, not merely a string with leading numeric characters.<br>
<br>
Resolves: rhbz#1640979<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
[javierm: fix menu entry selection based on title]<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/normal/menu.c | 141 ++++++++++++++++++++-------------------=
--<br>
=C2=A01 file changed, 71 insertions(+), 70 deletions(-)<br>
<br>
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
index 6444ee6..b0cfa32 100644<br>
--- a/grub-core/normal/menu.c<br>
+++ b/grub-core/normal/menu.c<br>
@@ -164,12 +164,12 @@ grub_menu_set_timeout (int timeout)<br>
=C2=A0}<br>
<br>
=C2=A0static int<br>
-menuentry_eq (const char *id, const char *spec)<br>
+menuentry_eq (const char *id, const char *spec, int limit)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *ptr1, *ptr2;<br>
=C2=A0 =C2=A0ptr1 =3D id;<br>
=C2=A0 =C2=A0ptr2 =3D spec;<br>
-=C2=A0 while (1)<br>
+=C2=A0 while (limit =3D=3D -1 || ptr1 - id &lt;=3D limit)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[=
1] !=3D &#39;&gt;&#39; &amp;&amp; *ptr1 =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return ptr2 - spec;<br>
@@ -178,7 +178,11 @@ menuentry_eq (const char *id, const char *spec)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr2 =3D=3D &#39;&gt;&#39;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ptr2++;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr1 !=3D *ptr2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (limit &gt; -1 &amp;&amp; ptr1 - id =
=3D=3D limit &amp;&amp; !*ptr1 &amp;&amp; grub_isspace(*ptr2))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ptr1 -id -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr1 =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return ptr1 - id;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr1++;<br>
@@ -187,6 +191,58 @@ menuentry_eq (const char *id, const char *spec)<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+static int<br>
+get_entry_number_helper(grub_menu_t menu,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const char * const val, const char ** const tail)<br>
+{<br>
+=C2=A0 /* See if the variable matches the title of a menu entry.=C2=A0 */<=
br>
+=C2=A0 int entry =3D -1;<br>
+=C2=A0 grub_menu_entry_t e;<br>
+=C2=A0 int i;<br>
+<br>
+=C2=A0 for (i =3D 0, e =3D menu-&gt;entry_list; e; i++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 int l =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 while (val[l] &amp;&amp; !grub_isspace(val[l]))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0l++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (menuentry_eq (e-&gt;id, val, l))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*tail =3D val + l;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 e =3D e-&gt;next;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 for (i =3D 0, e =3D menu-&gt;entry_list; e; i++)<br>
+=C2=A0 =C2=A0 {<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (menuentry_eq (e-&gt;title, val, -1))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*tail =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 e =3D e-&gt;next;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (tail)<br>
+=C2=A0 =C2=A0 *tail =3D NULL;<br>
+<br>
+=C2=A0 entry =3D (int) grub_strtoul (val, tail, 0);<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER ||<br>
+=C2=A0 =C2=A0 =C2=A0 (*tail &amp;&amp; **tail &amp;&amp; !grub_isspace(**t=
ail)))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 entry =3D -1;<br>
+=C2=A0 =C2=A0 =C2=A0 if (tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*tail =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return entry;<br>
+}<br>
+<br>
=C2=A0/* Get the first entry number from the value of the environment varia=
ble NAME,<br>
=C2=A0 =C2=A0 which is a space-separated list of non-negative integers.=C2=
=A0 The entry number<br>
=C2=A0 =C2=A0 which is returned is stripped from the value of NAME.=C2=A0 I=
f no entry number<br>
@@ -196,7 +252,6 @@ get_and_remove_first_entry_number (grub_menu_t menu, co=
nst char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *val, *tail;<br>
=C2=A0 =C2=A0int entry;<br>
-=C2=A0 int sz =3D 0;<br>
<br>
=C2=A0 =C2=A0val =3D grub_env_get (name);<br>
=C2=A0 =C2=A0if (! val)<br>
@@ -204,50 +259,24 @@ get_and_remove_first_entry_number (grub_menu_t menu, =
const char *name)<br>
<br>
=C2=A0 =C2=A0grub_error_push ();<br>
<br>
-=C2=A0 entry =3D (int) grub_strtoul (val, &amp;tail, 0);<br>
-<br>
-=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 /* See if the variable matches the title of a menu en=
try.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 grub_menu_entry_t e =3D menu-&gt;entry_list;<br>
-=C2=A0 =C2=A0 =C2=A0 int i;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; e; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;title, val);<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &lt; 1)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;id, va=
l);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &gt;=3D 1)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D i;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e =3D e-&gt;next;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 entry =3D get_entry_number_helper(menu, val, &amp;tail);<br>
+=C2=A0 if (!(*tail =3D=3D 0 || grub_isspace(*tail)))<br>
+=C2=A0 =C2=A0 entry =3D -1;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (! e)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D -1;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (grub_errno =3D=3D GRUB_ERR_NONE)<br>
+=C2=A0 if (entry &gt;=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0tail +=3D sz;<br>
-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Skip whitespace to find the next entry.=C2=A0=
 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (*tail &amp;&amp; grub_isspace (*tail))<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 tail++;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_env_set (name, tail);<br>
+=C2=A0 =C2=A0 =C2=A0 if (*tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (name, tail);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_unset (name);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_unset (name);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
-=C2=A0 =C2=A0 =C2=A0 entry =3D -1;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0grub_error_pop ();<br>
@@ -524,6 +553,7 @@ static int<br>
=C2=A0get_entry_number (grub_menu_t menu, const char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *val;<br>
+=C2=A0 const char *tail;<br>
=C2=A0 =C2=A0int entry;<br>
<br>
=C2=A0 =C2=A0val =3D grub_env_get (name);<br>
@@ -531,38 +561,9 @@ get_entry_number (grub_menu_t menu, const char *name)<=
br>
=C2=A0 =C2=A0 =C2=A0return -1;<br>
<br>
=C2=A0 =C2=A0grub_error_push ();<br>
-<br>
-=C2=A0 entry =3D (int) grub_strtoul (val, 0, 0);<br>
-<br>
-=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 /* See if the variable matches the title of a menu en=
try.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 grub_menu_entry_t e =3D menu-&gt;entry_list;<br>
-=C2=A0 =C2=A0 =C2=A0 int i;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; e; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (menuentry_eq (e-&gt;title, val)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| menuentry_eq (e-&gt;id,=
 val))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D i;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e =3D e-&gt;next;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (! e)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D -1;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (grub_errno !=3D GRUB_ERR_NONE)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-=C2=A0 =C2=A0 =C2=A0 entry =3D -1;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
+=C2=A0 entry =3D get_entry_number_helper(menu, val, &amp;tail);<br>
+=C2=A0 if (tail &amp;&amp; *tail !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 entry =3D -1;<br>
=C2=A0 =C2=A0grub_error_pop ();<br>
<br>
=C2=A0 =C2=A0return entry;<br>
-- <br>
git-series 0.9.1<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000311d9b0616af799d--


--===============5410161191786575427==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5410161191786575427==--

