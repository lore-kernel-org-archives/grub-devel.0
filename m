Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9162CCFA16
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:03:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLfV-0008Ut-3e; Mon, 30 Sep 2024 15:02:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLfS-0008Ui-Bz
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:02:46 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1svLfQ-0005xL-0w
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:02:45 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2f75aaaade6so47372401fa.1
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:02:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727722962; x=1728327762; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CQMWFdbXwOVLT4h+JMowMSqRk1KeNxfaQ0sLQ+NqZx0=;
 b=PYGPNI966ZHWAZ5ImagQLk+lzOwnAN+ggz6yxcdko3pqubfBD2cAdpMJGsLHH3/dE2
 Og8LVRyOcqfZxqKNQvzcfXPqDn3Gkg3D+F/coCOdK5crzb3UD5SBFzG2yHOvO78giPgV
 2EyS0XWZqZylUk07a+zNV+mdrGVUQI2kFowZOOZcXm/dxM/3Irudy2si/kF1fhPO0sfr
 a12Sk1dXixPGIrtF0Z/BrNe2nzJoZh7N5qoryxZ50+V/uCmcACDn16/pudRAa3ObCtAc
 +qG2rxfY5PRPyqYrX36e9h5fHRZYM6UyU8k7ZCb1pW9dkcIa25Sm8GCXAoY1Y/gk7Qnw
 7Isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727722962; x=1728327762;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CQMWFdbXwOVLT4h+JMowMSqRk1KeNxfaQ0sLQ+NqZx0=;
 b=Dnm4j6I6sA/DZjsV2/5Nk+Fh5rMf4/A1cyZHAnEKa5LDibtmYIY1brmtcv7p2J0ZS4
 ZJ1hXvSlSigxIwonYGJKK1bUnPSUrgdAPEgwCO1XVsFj8wPmFbYw1K0fRk9j/ZhXov6C
 JmSVohOdkPSTOl4AvzaNHnGZapVSUHzZzHeDw3BtcgWee8OZ8Dvoj/YcmBsPjJ2LX+5a
 1VAqS/okQD5hhrA/37ynyMPHvqMCYmMqRfFEkTDOOLNFsNJM/1aRcEZw0TacDErgQkQS
 o8sDsgjQNGeOd/t4zJEJJiyU6DOL58jVazlSHnBD8nFneuCft+soctbEtlTz6WhOwWfp
 cW1A==
X-Gm-Message-State: AOJu0YxAHxRVqtzpAan+1rPlEIJ79O21TuH4bgETlbHb7FBVWt+qxtuV
 dnZzpdyTh/iXxVY1IjQXJ7veRMWvxjeTkhU9X4IG593mmEmzgIm1fnHAB5qOED2ebuJ5zDvF05b
 uqEMpuZGuP50srrjzSv85i7+ndzHmTQ==
X-Google-Smtp-Source: AGHT+IEix2++WgtnjBniblWVxcJjzJW3PXKODc3aV9NAvuyOUe8lnOIw+pr03HFwIZeq1j9ZxiYtNXWE3Uk7s1Ru/Gs=
X-Received: by 2002:a2e:bea9:0:b0:2f5:806:5cee with SMTP id
 38308e7fff4ca-2f9d3e47c72mr71986121fa.11.1727722961042; Mon, 30 Sep 2024
 12:02:41 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-6-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-6-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Sep 2024 22:02:31 +0300
Message-ID: <CAEaD8JOOFN7Zb21x-iA68nfJ5tN=+85rh1uzW0TKYDzU9_+McA@mail.gmail.com>
Subject: Re: [PATCH 05/20] normal/menu: Allow "fallback" to include entries by
 title, not just number.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============2406501185092625953=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2406501185092625953==
Content-Type: multipart/alternative; boundary="0000000000005d04fb06235ad9c6"

--0000000000005d04fb06235ad9c6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Using titles is broken concept and the only reason we support it in default
is backwards compatibility. Maybe it's better to restrict it to just IDs

Le lun. 30 sept. 2024, 20:48, Leo Sandoval <lsandova@redhat.com> a =C3=A9cr=
it :

> From: Peter Jones <pjones@redhat.com>
>
> Resolves: https://bugzilla.redhat.com/show_bug.cgi?id=3D1026084
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++-------------
>  1 file changed, 58 insertions(+), 27 deletions(-)
>
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index 6a90e091f..6444ee6f9 100644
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
> 2.46.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005d04fb06235ad9c6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Using titles is broken concept and the only reason we sup=
port it in default is backwards compatibility. Maybe it&#39;s better to res=
trict it to just IDs</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Le lun. 30 sept. 2024, 20:48, Leo Sandoval &lt;<a href=
=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">From: Peter Jones &lt;<a href=
=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"noreferrer">pjones@r=
edhat.com</a>&gt;<br>
<br>
Resolves: <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D1026084"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.co=
m/show_bug.cgi?id=3D1026084</a><br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++------------=
-<br>
=C2=A01 file changed, 58 insertions(+), 27 deletions(-)<br>
<br>
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
index 6a90e091f..6444ee6f9 100644<br>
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
2.46.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000005d04fb06235ad9c6--


--===============2406501185092625953==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2406501185092625953==--

