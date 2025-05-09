Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D997C3ABBC
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:42:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDN2y-0004Hh-3i; Fri, 09 May 2025 08:41:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN2v-0004HE-96
 for grub-devel@gnu.org; Fri, 09 May 2025 08:41:45 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN2q-0003NK-1g
 for grub-devel@gnu.org; Fri, 09 May 2025 08:41:45 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-54b09cb06b0so2561026e87.1
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:41:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794496; x=1747399296; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Oq6H/M81EygK5CXMi1gNLFPTtbrPg4tfqlfXo78+UqY=;
 b=cnRFHf5X1U5qM1T7lh4quNaaT5qvQYQDxRiEiPTrFoGAORF8NNp09Pi1+oUSEt4o5t
 nGRzN5bBS7XvwfrnQjLzW6w1bvVRIvc5KAYT+U1H/qX0kQnguC+ODs2W6a10pF8yqlEj
 XJb8pgmEN7ZT/Esg4N2U1BiXkdqG1fFWlAOmxqiSnjTiktOchGWCYREkzp8mywXjfPa6
 QVYG6lFq4e7s+BmGltAuQnx+cRW8/YADwrHHERH7qkNjZ71Z25U0XiDr8TkHgh6IRnrK
 6VBAujGaLReMLxz8zAM4hDMRC8R41+RUK83XXocGQpiE/1qXAhTS5zcqZREcGGE1i+aM
 Qugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794496; x=1747399296;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Oq6H/M81EygK5CXMi1gNLFPTtbrPg4tfqlfXo78+UqY=;
 b=Dp0UpmRW7zETIcgAOqJyFcf3K3+fQ6xs8DszfA3atbgFRJhvQ4/u6Oj+67PPyEy0/p
 9Rly06uIXmH3TyR4LQMM4u8bmMDoWrhBd6No6VXDpewpdtKaMARkI9rGZ5MQGo+Q7MbM
 U/uMPSJBrlWnS7RH3igrmlx9NY14jlIJczu+HSneY0CaKHlbsCE+bnH8T5RRIlISvdjv
 9eNOUg1HY8rT6SUFYZ1oIKK/tYW/IX3TannKBOUGIKfVQFqlH/jVZh7RzChSB8AuVeF5
 qjCcFduI4NpKHkttS/0tlIQbdXBFfdUFzCIX5M6nrbEmxJvxhtJtkLpLnJfGsSrMuLv9
 hDuw==
X-Gm-Message-State: AOJu0Yx0HY3nrOOuAh5xoyt5rBsJcPiWC0S5x/ps9VOuOg0pfnBV5sbr
 DPs6Ejt4a29gzwhWG/RSRBPeGGX2DaqrmoSTbRgFyi1IjF+zzO6NBMqPFVaz/IQp0KuB9P6kZMB
 EqrK38aoeq4Yn1V1MGarm546u8jnvYKWV
X-Gm-Gg: ASbGncugnV3Ofy+6zkInqHq8TYH2YuMDAp704BvBr7G3LxwAeyFZL0rilLGuovnljxw
 e3gbAn//x3n4b6FPbPoBBjpV+bhuZVotn9Btq8DGJNOGoCAlRTtWypVvvmjJv37OtyzTQAwOwHa
 OFODhm9WF7YDks51EDjq4RkzWgc9OWDkZm
X-Google-Smtp-Source: AGHT+IHTcSrFEXsd5pD9VPPDTt5iEwCslVG01bajwv5afCGoAtZ5XpQ/kaaxLVA3i6+DbboA6orS2aa9emW0iXEF5c4=
X-Received: by 2002:a2e:9fc5:0:b0:30d:626e:d03a with SMTP id
 38308e7fff4ca-326c467d235mr13605491fa.34.1746794495861; Fri, 09 May 2025
 05:41:35 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-5-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-5-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:41:26 +0300
X-Gm-Features: AX0GCFvS44cwMsz7W_vHdkqZ0nj67lJIqk_tHGfUwlthZtLka3Vv85R6BN6-8zo
Message-ID: <CAEaD8JOBhLMoHZ_Jn438wDbaEGZ2mC3xu-4j6TpndLP59ghpqQ@mail.gmail.com>
Subject: Re: [SECURITY PATCH 4/8] commands/search: Add the diskfilter support
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
Content-Type: multipart/mixed; boundary="===============7210997092483494580=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7210997092483494580==
Content-Type: multipart/alternative; boundary="0000000000006bea2e0634b349f4"

--0000000000006bea2e0634b349f4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 8 mai 2025, 20:04, Daniel Kiper via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Maxim Suhanov <dfirblog@gmail.com>
>
> When the --cryptodisk-only argument is given, also check the target
> device using the "cryptocheck" command, if available.
>
> This extends the checks to common layouts like LVM-on-LUKS, so the
> --cryptodisk-only argument transparently handles such setups.
>
> Signed-off-by: Maxim Suhanov <dfirblog@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/search.c | 32 +++++++++++++++++++++++++++++++-
>  1 file changed, 31 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index f6bfef958..185c1e70f 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -54,6 +54,36 @@ struct search_ctx
>    int is_cache;
>  };
>
> +static bool
> +is_unencrypted_disk (grub_disk_t disk)
> +{
> +  grub_command_t cmd;
> +  char *disk_str;
> +  int disk_str_len;
> +  int res;
> +
> +  if (disk->dev->id =3D=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)
> +    return false; /* This is (crypto) disk. */
> +
> +  if (disk->dev->id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID)
> +    {
> +      cmd =3D grub_command_find ("cryptocheck");
>
I would prefer not to go through command parser but instead define a
function for crypto check.

+        return true;
> +
> +      disk_str_len =3D grub_strlen (disk->name) + 2 + 1;
> +      disk_str =3D grub_malloc (disk_str_len);
> +      if (disk_str =3D=3D NULL) /* Something is wrong, better report as
> unencrypted. */
>
You need to properly handle the error. Either reset grub_errno or to return
an error to upper layer (preferred).

> +        return true;
> +
> +      grub_snprintf (disk_str, disk_str_len, "(%s)", disk->name);
> +      res =3D cmd->func (cmd, 1, &disk_str);
> +      grub_free (disk_str);
> +      return (res !=3D GRUB_ERR_NONE) ? true : false; /* GRUB_ERR_NONE f=
or
> encrypted. */
> +    }
> +  return true;
> +}
> +
>  /* Helper for FUNC_NAME.  */
>  static int
>  iterate_device (const char *name, void *data)
> @@ -97,7 +127,7 @@ iterate_device (const char *name, void *data)
>           grub_errno =3D GRUB_ERR_NONE;
>           return 0;
>         }
> -      if (dev->disk =3D=3D NULL || dev->disk->dev->id !=3D
> GRUB_DISK_DEVICE_CRYPTODISK_ID)
> +      if (dev->disk =3D=3D NULL || is_unencrypted_disk (dev->disk) =3D=
=3D true)
>         {
>           grub_device_close (dev);
>           grub_errno =3D GRUB_ERR_NONE;
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006bea2e0634b349f4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div class=3D"gmail_quote gmail_quote=
_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 8 mai 2025, 20:04=
, Daniel Kiper via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">gru=
b-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">From: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
<br>
When the --cryptodisk-only argument is given, also check the target<br>
device using the &quot;cryptocheck&quot; command, if available.<br>
<br>
This extends the checks to common layouts like LVM-on-LUKS, so the<br>
--cryptodisk-only argument transparently handles such setups.<br>
<br>
Signed-off-by: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/search.c | 32 +++++++++++++++++++++++++++++++-<br>
=C2=A01 file changed, 31 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c<br>
index f6bfef958..185c1e70f 100644<br>
--- a/grub-core/commands/search.c<br>
+++ b/grub-core/commands/search.c<br>
@@ -54,6 +54,36 @@ struct search_ctx<br>
=C2=A0 =C2=A0int is_cache;<br>
=C2=A0};<br>
<br>
+static bool<br>
+is_unencrypted_disk (grub_disk_t disk)<br>
+{<br>
+=C2=A0 grub_command_t cmd;<br>
+=C2=A0 char *disk_str;<br>
+=C2=A0 int disk_str_len;<br>
+=C2=A0 int res;<br>
+<br>
+=C2=A0 if (disk-&gt;dev-&gt;id =3D=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)<br>
+=C2=A0 =C2=A0 return false; /* This is (crypto) disk. */<br>
+<br>
+=C2=A0 if (disk-&gt;dev-&gt;id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 cmd =3D grub_command_find (&quot;cryptocheck&quot;);<=
br></blockquote></div></div><div dir=3D"auto">I would prefer not to go thro=
ugh command parser but instead define a function for crypto check.</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_=
quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">+=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return true;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 disk_str_len =3D grub_strlen (disk-&gt;name) + 2 + 1;=
<br>
+=C2=A0 =C2=A0 =C2=A0 disk_str =3D grub_malloc (disk_str_len);<br>
+=C2=A0 =C2=A0 =C2=A0 if (disk_str =3D=3D NULL) /* Something is wrong, bett=
er report as unencrypted. */<br></blockquote></div></div><div dir=3D"auto">=
You need to properly handle the error. Either reset grub_errno or to return=
 an error to upper layer (preferred).</div><div dir=3D"auto"><div class=3D"=
gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return true;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (disk_str, disk_str_len, &quot;(%s)&quo=
t;, disk-&gt;name);<br>
+=C2=A0 =C2=A0 =C2=A0 res =3D cmd-&gt;func (cmd, 1, &amp;disk_str);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (disk_str);<br>
+=C2=A0 =C2=A0 =C2=A0 return (res !=3D GRUB_ERR_NONE) ? true : false; /* GR=
UB_ERR_NONE for encrypted. */<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return true;<br>
+}<br>
+<br>
=C2=A0/* Helper for FUNC_NAME.=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0iterate_device (const char *name, void *data)<br>
@@ -97,7 +127,7 @@ iterate_device (const char *name, void *data)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk =3D=3D NULL || dev-&gt;disk-&gt;dev-=
&gt;id !=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk =3D=3D NULL || is_unencrypted_disk (=
dev-&gt;disk) =3D=3D true)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-- <br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000006bea2e0634b349f4--


--===============7210997092483494580==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7210997092483494580==--

