Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9CA58C54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 13:16:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJu9D-0003er-KT; Tue, 27 May 2025 09:15:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uJu9C-0003eO-2H
 for grub-devel@gnu.org; Tue, 27 May 2025 09:15:14 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uJu96-0007C5-U2
 for grub-devel@gnu.org; Tue, 27 May 2025 09:15:13 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-329107e3f90so31433781fa.3
 for <grub-devel@gnu.org>; Tue, 27 May 2025 06:15:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748351705; x=1748956505; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=RrWNwvN6eTtKjB6iJqhUo8xzk2C+GlINQ0QrTSKEXho=;
 b=IJWLWjKnoTVHTCw/bzLOTA/rttwvFE1w5opUq/pMx15L6neGWzDUXnNkyqAgaIxlMO
 idJfHXVvc/LUlS/FQit3etPP0SewfIgbbj0Q8U+QeAp0CpdZVpSpO2xvqHvKRyme74cM
 YEwXbeetY/vCkZ/uwxv/XufUyVomxybEQ1rNnsg5Vp9V03IErBDMIE3dcQo7cTfFHvTZ
 Q6nDz7JPwcFZc/mbW7mvcDo+lGyZT9QnthVXdYaxnTzMFcd7VArN/Qy+UP5fr+Y2H8WY
 Woo2NWBDecjBs5KFsZyTjkjRQ6HpByu8+kPXHqzpXoW7qxMR/81Htbr8lF/QH00HKxN8
 6ngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748351705; x=1748956505;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RrWNwvN6eTtKjB6iJqhUo8xzk2C+GlINQ0QrTSKEXho=;
 b=oref+dJ1yKJcVhL8SBSweBJZwMw9ZRhk3c2P/1MZZl4lHFqXscjPzhu8KNJhovxWrI
 WHR2ZrWMPpbs4RqPMb+6JbcV2ywLPvuzbKR1TPssMvtMhg0PbdI97vrgUncTXNIVfUJy
 it2g5DLiKuETIoCkw/M6AHr4C77K6jXiIqPoUOOrm0JJ4QOJrld27LJDzrXPwxCLsoHB
 l+K81Z6GLensbEYI9siZQ2Mdxe1RiShnrNnYQiQN1dqCyK8/zkeY4/knM8TIeV5yEL8f
 8AEBgFp381GUZwmTvfdDhoNfXGtnVMlPNXNyYez0K9iID6aA4BaoYq48xg9279ijA926
 7Axw==
X-Gm-Message-State: AOJu0YxMtqzPFDPCcVqW4sAwndlcBRxySfxr7XNMzQwJjckLMi9vt+z1
 JoaS8ZJGQfPFaGwKGNS740Lq5nt3tUqUHaIHQugrFuTEF7eMjuLPmDh7foQgeCqSVkFHEV4o6vn
 +nFug9BiDge8AyLPY5mqbXW/O3hYvZ4EDEuqy
X-Gm-Gg: ASbGncuRNjzKj+kJHe0WhVgmVlOqBTsteFUm7j36+OMEu46JJ3gZee5cm8RAgHdZAne
 i4l0sQOzWRy7npTHCRS9f5QHFxJtpf0vwKB0hSMFqxbMoEfR9i3jPyKART5aqmuS6DgmMmCunrT
 C4mHszQbN+alDhPDyTGSVF+Bgj36rjKJJYSp67Wzoaz2T2
X-Google-Smtp-Source: AGHT+IHaCbfwnCdhXlyRzO4x//XbLrqLWICZNkLedTlNEKxeaUskAc17C6Mxct2IGXbb0UHCJdBNwc8VKfHY3VhwG/s=
X-Received: by 2002:a05:651c:e19:b0:32a:648e:7ed5 with SMTP id
 38308e7fff4ca-32a648e7f6fmr12308711fa.36.1748351704641; Tue, 27 May 2025
 06:15:04 -0700 (PDT)
MIME-Version: 1.0
References: <87plfuz2bb.fsf@gnat.mail-host-address-is-not-set>
 <87a56yxlmx.fsf@jwo.cz>
In-Reply-To: <87a56yxlmx.fsf@jwo.cz>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 27 May 2025 16:14:53 +0300
X-Gm-Features: AX0GCFuy1293jIhNvv0zIsVz1vL06mgQVDmZbAq6-vPnm-cwsK99ooUnGDZVo4Q
Message-ID: <CAEaD8JPKwd3bq_bpVtCHnKg=mbXcxnZoMRJFNH7Kqn6m_kJWWw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] Option to set title of submenus
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmnFmcOtIFdvbGtlcg==?= <projects@jwo.cz>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============5459073098986640872=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5459073098986640872==
Content-Type: multipart/alternative; boundary="0000000000004c373306361ddad7"

--0000000000004c373306361ddad7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Why specifying the text as direct argument to menu entry not enough?
menuentry "Title" {
....
}

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 27 mai 2025, 15:57, Ji=C5=99=C3=AD Wolker via Grub-devel <grub-deve=
l@gnu.org>
a =C3=A9crit :

> ---
>  grub-core/commands/menuentry.c | 47 ++++++++++++++++++++++++++++++++++
>  1 file changed, 47 insertions(+)
>
> diff --git a/grub-core/commands/menuentry.c
> b/grub-core/commands/menuentry.c
> index 720e6d8ea..c68afae38 100644
> --- a/grub-core/commands/menuentry.c
> +++ b/grub-core/commands/menuentry.c
> @@ -43,6 +43,9 @@ static const struct grub_arg_option options[] =3D
>         anyone can boot it.  */
>      {"unrestricted", 0, 0, N_("This entry can be booted by any user."),
>       0, ARG_TYPE_NONE},
> +    {"menutitle", 0, 0,
> +     N_("Use STRING as menu title. When omitted, use the entry label."),
> +     N_("TITLE"), ARG_TYPE_STRING},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -252,12 +255,44 @@ setparams_prefix (int argc, char **args)
>    return result;
>  }
>
> +static char *
> +menutitle_prefix (char *old_prefix, const char *title)
> +{
> +  const char *t;
> +  char *p;
> +  char *result;
> +  grub_size_t len =3D 22;
> +  grub_size_t old_len =3D grub_strlen (old_prefix);
> +
> +  /* Count resulting string length. */
> +  for (t =3D title; *t; t++)
> +    len +=3D (*t++ =3D=3D '\'' ? 4 : 1);
> +
> +  result =3D grub_malloc (old_len + len + 2);
> +  if (! result)
> +    return 0;
> +
> +  p =3D result;
> +  grub_strcpy (p, old_prefix);
> +  p =3D result + old_len;
> +  grub_strcpy (p, "set grub_menu_title=3D'");
> +  p +=3D 21;
> +
> +  p =3D grub_strchrsub (p, title, '\'', "'\\''");
> +  *p++ =3D '\'';
> +  *p++ =3D '\n';
> +  *p =3D '\0';
> +
> +  return result;
> +}
> +
>  static grub_err_t
>  grub_cmd_menuentry (grub_extcmd_context_t ctxt, int argc, char **args)
>  {
>    char ch;
>    char *src;
>    char *prefix;
> +  char *old_prefix;
>    unsigned len;
>    grub_err_t r;
>    const char *users;
> @@ -299,6 +334,18 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int
> argc, char **args)
>    if (! prefix)
>      return grub_errno;
>
> +  /* Prepend the menu title line. */
> +  if (ctxt->state[6].arg)
> +    {
> +      old_prefix =3D prefix;
> +      prefix =3D menutitle_prefix (old_prefix, (ctxt->state[6].arg
> +                                && grub_strlen (ctxt->state[6].arg) > 0)
> +                                ? ctxt->state[6].arg : args[0]);
> +      if (! prefix)
> +       return grub_errno;
> +      grub_free (old_prefix);
> +    }
> +
>    r =3D grub_normal_add_menu_entry (argc - 1, (const char **) args,
>                                   ctxt->state[0].args, ctxt->state[4].arg=
,
>                                   users,
> --
> 2.45.3
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004c373306361ddad7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Why specifying the text as direct argument to menu e=
ntry not enough?</div><div dir=3D"auto">menuentry &quot;Title&quot; {</div>=
<div dir=3D"auto">....</div><div dir=3D"auto">}</div><div><br></div><div da=
ta-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serb=
inenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">Le mar. 27 mai 2025, 15:57, Ji=C5=99=
=C3=AD Wolker via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub=
-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">---<br>
=C2=A0grub-core/commands/menuentry.c | 47 +++++++++++++++++++++++++++++++++=
+<br>
=C2=A01 file changed, 47 insertions(+)<br>
<br>
diff --git a/grub-core/commands/menuentry.c b/grub-core/commands/menuentry.=
c<br>
index 720e6d8ea..c68afae38 100644<br>
--- a/grub-core/commands/menuentry.c<br>
+++ b/grub-core/commands/menuentry.c<br>
@@ -43,6 +43,9 @@ static const struct grub_arg_option options[] =3D<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 anyone can boot it.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0{&quot;unrestricted&quot;, 0, 0, N_(&quot;This entry ca=
n be booted by any user.&quot;),<br>
=C2=A0 =C2=A0 =C2=A0 0, ARG_TYPE_NONE},<br>
+=C2=A0 =C2=A0 {&quot;menutitle&quot;, 0, 0,<br>
+=C2=A0 =C2=A0 =C2=A0N_(&quot;Use STRING as menu title. When omitted, use t=
he entry label.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0N_(&quot;TITLE&quot;), ARG_TYPE_STRING},<br>
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
=C2=A0 =C2=A0};<br>
<br>
@@ -252,12 +255,44 @@ setparams_prefix (int argc, char **args)<br>
=C2=A0 =C2=A0return result;<br>
=C2=A0}<br>
<br>
+static char *<br>
+menutitle_prefix (char *old_prefix, const char *title)<br>
+{<br>
+=C2=A0 const char *t;<br>
+=C2=A0 char *p;<br>
+=C2=A0 char *result;<br>
+=C2=A0 grub_size_t len =3D 22;<br>
+=C2=A0 grub_size_t old_len =3D grub_strlen (old_prefix);<br>
+<br>
+=C2=A0 /* Count resulting string length. */<br>
+=C2=A0 for (t =3D title; *t; t++)<br>
+=C2=A0 =C2=A0 len +=3D (*t++ =3D=3D &#39;\&#39;&#39; ? 4 : 1);<br>
+<br>
+=C2=A0 result =3D grub_malloc (old_len + len + 2);<br>
+=C2=A0 if (! result)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 p =3D result;<br>
+=C2=A0 grub_strcpy (p, old_prefix);<br>
+=C2=A0 p =3D result + old_len;<br>
+=C2=A0 grub_strcpy (p, &quot;set grub_menu_title=3D&#39;&quot;);<br>
+=C2=A0 p +=3D 21;<br>
+<br>
+=C2=A0 p =3D grub_strchrsub (p, title, &#39;\&#39;&#39;, &quot;&#39;\\&#39=
;&#39;&quot;);<br>
+=C2=A0 *p++ =3D &#39;\&#39;&#39;;<br>
+=C2=A0 *p++ =3D &#39;\n&#39;;<br>
+=C2=A0 *p =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 return result;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_cmd_menuentry (grub_extcmd_context_t ctxt, int argc, char **args=
)<br>
=C2=A0{<br>
=C2=A0 =C2=A0char ch;<br>
=C2=A0 =C2=A0char *src;<br>
=C2=A0 =C2=A0char *prefix;<br>
+=C2=A0 char *old_prefix;<br>
=C2=A0 =C2=A0unsigned len;<br>
=C2=A0 =C2=A0grub_err_t r;<br>
=C2=A0 =C2=A0const char *users;<br>
@@ -299,6 +334,18 @@ grub_cmd_menuentry (grub_extcmd_context_t ctxt, int ar=
gc, char **args)<br>
=C2=A0 =C2=A0if (! prefix)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
+=C2=A0 /* Prepend the menu title line. */<br>
+=C2=A0 if (ctxt-&gt;state[6].arg)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 old_prefix =3D prefix;<br>
+=C2=A0 =C2=A0 =C2=A0 prefix =3D menutitle_prefix (old_prefix, (ctxt-&gt;st=
ate[6].arg<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strlen (ctxt-&gt;sta=
te[6].arg) &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ? ctxt-&gt;state[6].arg : args[0]);<=
br>
+=C2=A0 =C2=A0 =C2=A0 if (! prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (old_prefix);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0r =3D grub_normal_add_menu_entry (argc - 1, (const char **) ar=
gs,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctxt-&gt;state[0].args, ctxt-=
&gt;state[4].arg,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 users,<br>
-- <br>
2.45.3<br>
<br>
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

--0000000000004c373306361ddad7--


--===============5459073098986640872==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5459073098986640872==--

