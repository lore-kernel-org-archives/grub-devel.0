Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A237BC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 13:37:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rytr0-0003R0-1O; Mon, 22 Apr 2024 09:37:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rytqR-0003LB-CA
 for grub-devel@gnu.org; Mon, 22 Apr 2024 09:36:34 -0400
Received: from mail-yb1-xb32.google.com ([2607:f8b0:4864:20::b32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rytqN-0006CJ-0F
 for grub-devel@gnu.org; Mon, 22 Apr 2024 09:36:29 -0400
Received: by mail-yb1-xb32.google.com with SMTP id
 3f1490d57ef6-de46da8ced2so4270838276.0
 for <grub-devel@gnu.org>; Mon, 22 Apr 2024 06:36:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1713792979; x=1714397779; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=c7uzdwRjxRlkrm8drKzTCwLH5QiqeCjUb4cuvU6NXLc=;
 b=VkRqP4b00WxXDlVRIs93J5JwR+/HwbQIoU+qDbuPavTvuv/2EtAqrzT5RTMLM9W/at
 fuIs8RmnNwagSsiAYDd4f/Hu1iDu6AxIk7CUncqpY90fepQ0jbVkFCDM3y4sezHqvnYT
 RuyFoQJHyOb+tjNWJYeEPPmfng7aW+saAY5ktlYirpd/Y6j6MGa0GQQh2faPw5uWXxuE
 Fx2cphepbA06syXH8qLV9+j8MupJPZhfm1rpj8euSwyIUVXFklgbjjjgZ05CbqvNzwO9
 w9kwi9PqVym2BH7DNKKPkCk/+3D4z3NtCsHs5tiJY6NUVaPVVi91+T0pubL73JOLon/8
 8+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713792979; x=1714397779;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=c7uzdwRjxRlkrm8drKzTCwLH5QiqeCjUb4cuvU6NXLc=;
 b=qgFDtni1yLyCrsu7L9jgAOCTrqpCcv+bSZN4te5WK4F7+bPYw5gXut2HMYOxkJlk5P
 PeQo/MwOGnYLp5tocUNVHUPLEG0qY4CAcaN0Rl/IHYVxzdCmP4k9e1Mak6P9xhbssZxb
 rO7UGj3+3SLGuSezWLyLSIubzcH1A3Ashm3er2uCMoKPnmaj4fiiCUCzEq4HFIct7Qza
 Hpqkxwa8dGUV++1EuYF8BrCJU5ycJkWkNdkr40ki5HOWXTdENCcIDd6P92+Cbzqom9S5
 dtwHCqkF7q4rqY+CvdZGM3WXrXoZrlE3QxVzXCtPH5+1S1HkE+BXnuI8kgKERynztyiQ
 Wu/w==
X-Gm-Message-State: AOJu0YxQBxvC1J/rebPKBpvIxMJ+dC7c1lat4t55tUW0zJGP8z4RBPbA
 KELv4UqVj6LR8J7isMTSEe7Hhw8hkbQMoXDG0vv76X3/ZJMbeexKG347mChpKfmxntl7slJldxg
 OG60W3tjWgZaoLgj0rhDfiSwh2UpwOCJUKKY=
X-Google-Smtp-Source: AGHT+IHgU2pw+MTNfgscgvXRrEBstFHrAjbQm5lAWZGdJlchkvnvYBWlEUc3vqAfgwJQz/AVNRJxa8qBdrc6u/fokWo=
X-Received: by 2002:a25:6b0e:0:b0:dcc:5aa1:7ac3 with SMTP id
 g14-20020a256b0e000000b00dcc5aa17ac3mr9136251ybc.2.1713792978813; Mon, 22 Apr
 2024 06:36:18 -0700 (PDT)
MIME-Version: 1.0
References: <cover.323b8dbc65f9338524400bc0645528f116a7b0f7.1713790520.git-series.marmarek@invisiblethingslab.com>
 <a60cb396060c3fea24c9f69b7996df0dae95fba5.1713790520.git-series.marmarek@invisiblethingslab.com>
In-Reply-To: <a60cb396060c3fea24c9f69b7996df0dae95fba5.1713790520.git-series.marmarek@invisiblethingslab.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 22 Apr 2024 18:36:05 +0500
Message-ID: <CAEaD8JOV56vuRaVd9uoXSuyre3SmHAwjEZL4105vnZjgJt7a2Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] Allow "fallback" to include entries by title, not
 just number.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b32;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb32.google.com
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
Content-Type: multipart/mixed; boundary="===============2456672605887921083=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2456672605887921083==
Content-Type: multipart/alternative; boundary="000000000000b889fb0616af8531"

--000000000000b889fb0616af8531
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Selecting by title is deprecated and kept only for compatibility. Please
use id instead

Le lun. 22 avr. 2024, 17:56, Marek Marczykowski-G=C3=B3recki <
marmarek@invisiblethingslab.com> a =C3=A9crit :

> From: Peter Jones <pjones@redhat.com>
>
> Resolves: rhbz#1026084
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++--------------
>  1 file changed, 58 insertions(+), 27 deletions(-)
>
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index 6a90e09..6444ee6 100644
> --- a/grub-core/normal/menu.c
> +++ b/grub-core/normal/menu.c
> @@ -163,15 +163,40 @@ grub_menu_set_timeout (int timeout)
>      }
>  }
>
> +static int
> +menuentry_eq (const char *id, const char *spec)
> +{
> +  const char *ptr1, *ptr2;
> +  ptr1 =3D id;
> +  ptr2 =3D spec;
> +  while (1)
> +    {
> +      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
> +       return ptr2 - spec;
> +      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>')
> +       return 0;
> +      if (*ptr2 =3D=3D '>')
> +       ptr2++;
> +      if (*ptr1 !=3D *ptr2)
> +       return 0;
> +      if (*ptr1 =3D=3D 0)
> +       return ptr1 - id;
> +      ptr1++;
> +      ptr2++;
> +    }
> +  return 0;
> +}
> +
>  /* Get the first entry number from the value of the environment variable
> NAME,
>     which is a space-separated list of non-negative integers.  The entry
> number
>     which is returned is stripped from the value of NAME.  If no entry
> number
>     can be found, -1 is returned.  */
>  static int
> -get_and_remove_first_entry_number (const char *name)
> +get_and_remove_first_entry_number (grub_menu_t menu, const char *name)
>  {
>    const char *val, *tail;
>    int entry;
> +  int sz =3D 0;
>
>    val =3D grub_env_get (name);
>    if (! val)
> @@ -181,9 +206,39 @@ get_and_remove_first_entry_number (const char *name)
>
>    entry =3D (int) grub_strtoul (val, &tail, 0);
>
> +  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
> +    {
> +      /* See if the variable matches the title of a menu entry.  */
> +      grub_menu_entry_t e =3D menu->entry_list;
> +      int i;
> +
> +      for (i =3D 0; e; i++)
> +       {
> +         sz =3D menuentry_eq (e->title, val);
> +         if (sz < 1)
> +           sz =3D menuentry_eq (e->id, val);
> +
> +         if (sz >=3D 1)
> +           {
> +             entry =3D i;
> +             break;
> +           }
> +         e =3D e->next;
> +       }
> +
> +      if (sz > 0)
> +       grub_errno =3D GRUB_ERR_NONE;
> +
> +      if (! e)
> +       entry =3D -1;
> +    }
> +
>    if (grub_errno =3D=3D GRUB_ERR_NONE)
>      {
> -      /* Skip whitespace to find the next digit.  */
> +      if (sz > 0)
> +       tail +=3D sz;
> +
> +      /* Skip whitespace to find the next entry.  */
>        while (*tail && grub_isspace (*tail))
>         tail++;
>        grub_env_set (name, tail);
> @@ -346,7 +401,7 @@ grub_menu_execute_with_fallback (grub_menu_t menu,
>    grub_menu_execute_entry (entry, 1);
>
>    /* Deal with fallback entries.  */
> -  while ((fallback_entry =3D get_and_remove_first_entry_number ("fallbac=
k"))
> +  while ((fallback_entry =3D get_and_remove_first_entry_number (menu,
> "fallback"))
>          >=3D 0)
>      {
>        grub_print_error ();
> @@ -464,30 +519,6 @@ grub_menu_register_viewer (struct grub_menu_viewer
> *viewer)
>    viewers =3D viewer;
>  }
>
> -static int
> -menuentry_eq (const char *id, const char *spec)
> -{
> -  const char *ptr1, *ptr2;
> -  ptr1 =3D id;
> -  ptr2 =3D spec;
> -  while (1)
> -    {
> -      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
> -       return 1;
> -      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>')
> -       return 0;
> -      if (*ptr2 =3D=3D '>')
> -       ptr2++;
> -      if (*ptr1 !=3D *ptr2)
> -       return 0;
> -      if (*ptr1 =3D=3D 0)
> -       return 1;
> -      ptr1++;
> -      ptr2++;
> -    }
> -}
> -
> -
>  /* Get the entry number from the variable NAME.  */
>  static int
>  get_entry_number (grub_menu_t menu, const char *name)
> --
> git-series 0.9.1
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b889fb0616af8531
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Selecting by title is deprecated and kept only for compat=
ibility. Please use id instead</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le lun. 22 avr. 2024, 17:56, Marek Marczykows=
ki-G=C3=B3recki &lt;<a href=3D"mailto:marmarek@invisiblethingslab.com">marm=
arek@invisiblethingslab.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.=
com" target=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
<br>
Resolves: rhbz#1026084<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++------------=
--<br>
=C2=A01 file changed, 58 insertions(+), 27 deletions(-)<br>
<br>
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
index 6a90e09..6444ee6 100644<br>
--- a/grub-core/normal/menu.c<br>
+++ b/grub-core/normal/menu.c<br>
@@ -163,15 +163,40 @@ grub_menu_set_timeout (int timeout)<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
<br>
+static int<br>
+menuentry_eq (const char *id, const char *spec)<br>
+{<br>
+=C2=A0 const char *ptr1, *ptr2;<br>
+=C2=A0 ptr1 =3D id;<br>
+=C2=A0 ptr2 =3D spec;<br>
+=C2=A0 while (1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39; &amp;&amp; *ptr1 =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ptr2 - spec;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr2++;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr1 !=3D *ptr2)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr1 =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ptr1 - id;<br>
+=C2=A0 =C2=A0 =C2=A0 ptr1++;<br>
+=C2=A0 =C2=A0 =C2=A0 ptr2++;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
=C2=A0/* Get the first entry number from the value of the environment varia=
ble NAME,<br>
=C2=A0 =C2=A0 which is a space-separated list of non-negative integers.=C2=
=A0 The entry number<br>
=C2=A0 =C2=A0 which is returned is stripped from the value of NAME.=C2=A0 I=
f no entry number<br>
=C2=A0 =C2=A0 can be found, -1 is returned.=C2=A0 */<br>
=C2=A0static int<br>
-get_and_remove_first_entry_number (const char *name)<br>
+get_and_remove_first_entry_number (grub_menu_t menu, const char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *val, *tail;<br>
=C2=A0 =C2=A0int entry;<br>
+=C2=A0 int sz =3D 0;<br>
<br>
=C2=A0 =C2=A0val =3D grub_env_get (name);<br>
=C2=A0 =C2=A0if (! val)<br>
@@ -181,9 +206,39 @@ get_and_remove_first_entry_number (const char *name)<b=
r>
<br>
=C2=A0 =C2=A0entry =3D (int) grub_strtoul (val, &amp;tail, 0);<br>
<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* See if the variable matches the title of a menu en=
try.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_menu_entry_t e =3D menu-&gt;entry_list;<br>
+=C2=A0 =C2=A0 =C2=A0 int i;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; e; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;title, val);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &lt; 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;id, va=
l);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &gt;=3D 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e =3D e-&gt;next;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (! e)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (grub_errno =3D=3D GRUB_ERR_NONE)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 /* Skip whitespace to find the next digit.=C2=A0 */<b=
r>
+=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tail +=3D sz;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Skip whitespace to find the next entry.=C2=A0 */<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (*tail &amp;&amp; grub_isspace (*tail))<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 tail++;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (name, tail);<br>
@@ -346,7 +401,7 @@ grub_menu_execute_with_fallback (grub_menu_t menu,<br>
=C2=A0 =C2=A0grub_menu_execute_entry (entry, 1);<br>
<br>
=C2=A0 =C2=A0/* Deal with fallback entries.=C2=A0 */<br>
-=C2=A0 while ((fallback_entry =3D get_and_remove_first_entry_number (&quot=
;fallback&quot;))<br>
+=C2=A0 while ((fallback_entry =3D get_and_remove_first_entry_number (menu,=
 &quot;fallback&quot;))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
@@ -464,30 +519,6 @@ grub_menu_register_viewer (struct grub_menu_viewer *vi=
ewer)<br>
=C2=A0 =C2=A0viewers =3D viewer;<br>
=C2=A0}<br>
<br>
-static int<br>
-menuentry_eq (const char *id, const char *spec)<br>
-{<br>
-=C2=A0 const char *ptr1, *ptr2;<br>
-=C2=A0 ptr1 =3D id;<br>
-=C2=A0 ptr2 =3D spec;<br>
-=C2=A0 while (1)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39; &amp;&amp; *ptr1 =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39;)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39;)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr2++;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr1 !=3D *ptr2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr1 =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
-=C2=A0 =C2=A0 =C2=A0 ptr1++;<br>
-=C2=A0 =C2=A0 =C2=A0 ptr2++;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-<br>
=C2=A0/* Get the entry number from the variable NAME.=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0get_entry_number (grub_menu_t menu, const char *name)<br>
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

--000000000000b889fb0616af8531--


--===============2456672605887921083==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2456672605887921083==--

