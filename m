Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43F93C3ABBC
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:45:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDN61-0007MX-Jq; Fri, 09 May 2025 08:44:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN60-0007ML-8s
 for grub-devel@gnu.org; Fri, 09 May 2025 08:44:56 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDN5x-0003aJ-Qt
 for grub-devel@gnu.org; Fri, 09 May 2025 08:44:56 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-310447fe59aso20663491fa.0
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:44:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794689; x=1747399489; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jxIVFr9d+o3PeFJg3AKPFdfQe2+PLQ+rDO3vZ1bxEj4=;
 b=MldDe8xWjz2djjQfsrcXbpj1DKO+zdB9WddB8X9IR8iMOYHVpISyjszjw/v3qCkh4u
 huq9wr+u5jVtzKRzk8ICyRZugT494wiTP2yfrTUv+PZaw5CKQolwOpMONB3tgVAQoSiW
 PI42UcsKzWHheYPhvleg+/SXfSRmf0fE1eBIjsxP/xk27m3lPRktKnI/BUaqJ0dRxYv0
 /n+G2jk8fqkdlx5i0XkvOULZLxSDKsnJ3mX5ry/lybXjuwBYPvgh7LPLdEiTpfuqLJY2
 cibotsUkldHxdD3j2TP1MA/Tg8/l55JQFNB1koCcKdI8TUTvmX0IFwJ2NSu0N0TnePRS
 T+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794689; x=1747399489;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jxIVFr9d+o3PeFJg3AKPFdfQe2+PLQ+rDO3vZ1bxEj4=;
 b=sh7y4RiquNz81U90w2xm42DxIf4JDde/ah6GA00nQ2xuazKAO9cJcr0CDPWZz/e4E0
 4oNRWz6v2b7euZp65ozkhGuG1W85+c5jQiKNUQL9YfA087yuJjKmRFktwuM5QsciV9ac
 xG7nX1Z4k0zoADva2rrwxwflJceYDkleXFZyuNNQqmEPAfJU5Y3Lwl8FdTo+6vyt5Uyw
 fSJbfBNFnxSC+WjtxCmw9PkFRj4X/mbvRxZ65HqnknZJQlBAklaHAhyi3jX4HohTh29w
 o64MaWCICX009zxh6i2C6pV3rbPHpwujnBNl959XMJ4bjGoHtsR57Yz97zmt+NUORa03
 bm2w==
X-Gm-Message-State: AOJu0YwBkQxTmhV8/wFQdzI3Lnkas/o75QsHoXO6288AH4W1U+P5h3S9
 yoQr7KnrwF/vwiajf/PD7JBd3JACey0uChnQbacgJ3uJKan0TuXCUvxFNVJBP5ky1ujZGwPDh1i
 zU9DwO0S4jzLSaiRdusBgo15OLsjZKNRY
X-Gm-Gg: ASbGncvI/ZAaqrHbn50nPV9Bf1s12PQXRMMkFCGNIiAtny/72bNiKjrPMRZPzxRJAoP
 wenYLWxm/Qs0w3LHtosGK7Y/ps1N4QZnZ5zWhBHkeEKznk9crqqnPfUfU/SQSpzi2/6ON0nuDNR
 XgUSBy29BocZ1nxdDlfPnhb/dKC1WDWe1y
X-Google-Smtp-Source: AGHT+IEfi1JfX7CsMhN2RzHkOgf1fM/R/rSTs6ok6Lb7+h3yXAoN7polwA3pKqJcuw6ofywhzqmnYYN8FImO96+ajlo=
X-Received: by 2002:a05:651c:221f:b0:31e:9d54:62bc with SMTP id
 38308e7fff4ca-326c455d890mr11644441fa.14.1746794689072; Fri, 09 May 2025
 05:44:49 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-4-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-4-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:44:40 +0300
X-Gm-Features: AX0GCFvXku-IdHAn9QeyWVA0GgyC-Wpmsi0FmaVhT400c8rqzdLyfoC4jqaJN7M
Message-ID: <CAEaD8JPXjDYRtry5dRjCKD3xhQtrvJKqyJT0nW0gDBhOTtz4xw@mail.gmail.com>
Subject: Re: [SECURITY PATCH 3/8] disk/diskfilter: Introduce the "cryptocheck"
 command
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============1943357837994126120=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1943357837994126120==
Content-Type: multipart/alternative; boundary="000000000000f013e60634b354a2"

--000000000000f013e60634b354a2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 8 mai 2025, 20:04, Daniel Kiper via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Maxim Suhanov <dfirblog@gmail.com>
>
> This command examines a given diskfilter device, e.g., an LVM disk,
> and checks if underlying disks, physical volumes, are cryptodisks,
> e.g., LUKS disks, this layout is called "LVM-on-LUKS".
>
> The return value is 0 when all underlying disks (of a given device)
> are cryptodisks (1 if at least one disk is unencrypted or in an
> unknown state).
>
> Users are encouraged to include the relevant check before loading
> anything from an LVM disk that is supposed to be encrypted.
>
> This further supports the CLI authentication, blocking bypass
> attempts when booting from an encrypted LVM disk.
>
> Signed-off-by: Maxim Suhanov <dfirblog@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/disk/diskfilter.c | 75
> +++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 75 insertions(+)
>
> diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
> index cc5062691..9eda22e3f 100644
> --- a/grub-core/disk/diskfilter.c
> +++ b/grub-core/disk/diskfilter.c
> @@ -20,6 +20,7 @@
>  #include <grub/dl.h>
>  #include <grub/disk.h>
>  #include <grub/mm.h>
> +#include <grub/command.h>
>  #include <grub/err.h>
>  #include <grub/misc.h>
>  #include <grub/diskfilter.h>
> @@ -1377,6 +1378,73 @@ grub_diskfilter_get_pv_from_disk (grub_disk_t disk=
,
>  }
>  #endif
>
> +static int
>
Please use bool if you want to return boolean or grub_err_t if you return
error codes. Int is undescriptive.

> +grub_diskfilter_check_pvs_encrypted (grub_disk_t disk, int *pvs_cnt)
> +{
> +  struct grub_diskfilter_lv *lv =3D disk->data;
> +  struct grub_diskfilter_pv *pv;
> +
> +  *pvs_cnt =3D 0;
> +
> +  if (lv->vg->pvs)
> +    for (pv =3D lv->vg->pvs; pv; pv =3D pv->next)
> +      {
> +        (*pvs_cnt)++;
> +
> +        if (pv->disk =3D=3D NULL)
> +          {
> +            /* Can be a partially activated VG, bail out. */
> +            return GRUB_ERR_TEST_FAILURE;
> +          }
> +
> +        if (pv->disk->dev->id !=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)
> +          {
> +            /* All backing devices must be cryptodisks, stop. */
> +            return GRUB_ERR_TEST_FAILURE;
> +          }
> +      }
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_cryptocheck (grub_command_t cmd __attribute__ ((unused)),
> +               int argc, char **args)
> +{
> +  grub_disk_t disk;
> +  int check_pvs_res;
> +  int namelen;
> +  int pvs_cnt;
> +
> +  if (argc !=3D 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("disk name expected"));
> +
> +  namelen =3D grub_strlen (args[0]);
> +  if (namelen > 2 && (args[0][0] =3D=3D '(') && (args[0][namelen - 1] =
=3D=3D ')'))
> +    args[0][namelen - 1] =3D 0;
> +  else
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("invalid disk: %s"),
> +                       args[0]);
> +
> +  if (!is_valid_diskfilter_name (&args[0][1]))
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("unrecognized disk:
> %s"),
> +                       &args[0][1]);
> +
> +  disk =3D grub_disk_open (&args[0][1]);
> +  if (disk =3D=3D NULL)
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("no such disk: %s"),
> +                       &args[0][1]);
> +
> +  check_pvs_res =3D grub_diskfilter_check_pvs_encrypted (disk, &pvs_cnt)=
;
> +  grub_disk_close (disk);
> +
> +  grub_printf("%s is %sencrypted (%d pv%s examined)\n", &args[0][1],
> +              (check_pvs_res =3D=3D GRUB_ERR_NONE) ? "" : "un",
> +              pvs_cnt,
> +              (pvs_cnt > 1) ? "s" : "");
>
Please make this translatable

> +
> +  return check_pvs_res;
>
Please set grub_errno properly

> +}
> +
>  static struct grub_disk_dev grub_diskfilter_dev =3D
>    {
>      .name =3D "diskfilter",
> @@ -1393,14 +1461,21 @@ static struct grub_disk_dev grub_diskfilter_dev =
=3D
>      .next =3D 0
>    };
>
> +static grub_command_t cmd;
> +
>
>  GRUB_MOD_INIT(diskfilter)
>  {
>    grub_disk_dev_register (&grub_diskfilter_dev);
> +  cmd =3D grub_register_command ("cryptocheck", grub_cmd_cryptocheck,
> +                                N_("DEVICE"),
> +                                N_("Check if a logical volume resides on
> encrypted disks."));
>  }
>
>  GRUB_MOD_FINI(diskfilter)
>  {
>    grub_disk_dev_unregister (&grub_diskfilter_dev);
> +  if (cmd !=3D NULL)
> +    grub_unregister_command (cmd);
>    free_array ();
>  }
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f013e60634b354a2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote gmail_q=
uote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 8 mai 2025, 2=
0:04, Daniel Kiper via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org"=
>grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">From: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com"=
 target=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
<br>
This command examines a given diskfilter device, e.g., an LVM disk,<br>
and checks if underlying disks, physical volumes, are cryptodisks,<br>
e.g., LUKS disks, this layout is called &quot;LVM-on-LUKS&quot;.<br>
<br>
The return value is 0 when all underlying disks (of a given device)<br>
are cryptodisks (1 if at least one disk is unencrypted or in an<br>
unknown state).<br>
<br>
Users are encouraged to include the relevant check before loading<br>
anything from an LVM disk that is supposed to be encrypted.<br>
<br>
This further supports the CLI authentication, blocking bypass<br>
attempts when booting from an encrypted LVM disk.<br>
<br>
Signed-off-by: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/diskfilter.c | 75 ++++++++++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A01 file changed, 75 insertions(+)<br>
<br>
diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c<br>
index cc5062691..9eda22e3f 100644<br>
--- a/grub-core/disk/diskfilter.c<br>
+++ b/grub-core/disk/diskfilter.c<br>
@@ -20,6 +20,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/disk.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
=C2=A0#include &lt;grub/diskfilter.h&gt;<br>
@@ -1377,6 +1378,73 @@ grub_diskfilter_get_pv_from_disk (grub_disk_t disk,<=
br>
=C2=A0}<br>
=C2=A0#endif<br>
<br>
+static int<br></blockquote></div></div><div dir=3D"auto">Please use bool i=
f you want to return boolean or grub_err_t if you return error codes. Int i=
s undescriptive.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quo=
te_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
+grub_diskfilter_check_pvs_encrypted (grub_disk_t disk, int *pvs_cnt)<br>
+{<br>
+=C2=A0 struct grub_diskfilter_lv *lv =3D disk-&gt;data;<br>
+=C2=A0 struct grub_diskfilter_pv *pv;<br>
+<br>
+=C2=A0 *pvs_cnt =3D 0;<br>
+<br>
+=C2=A0 if (lv-&gt;vg-&gt;pvs)<br>
+=C2=A0 =C2=A0 for (pv =3D lv-&gt;vg-&gt;pvs; pv; pv =3D pv-&gt;next)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 (*pvs_cnt)++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (pv-&gt;disk =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Can be a partially activated =
VG, bail out. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_TEST_FAILURE;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (pv-&gt;disk-&gt;dev-&gt;id !=3D GRUB_DISK_=
DEVICE_CRYPTODISK_ID)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* All backing devices must be c=
ryptodisks, stop. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_TEST_FAILURE;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_cryptocheck (grub_command_t cmd __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc, char **ar=
gs)<br>
+{<br>
+=C2=A0 grub_disk_t disk;<br>
+=C2=A0 int check_pvs_res;<br>
+=C2=A0 int namelen;<br>
+=C2=A0 int pvs_cnt;<br>
+<br>
+=C2=A0 if (argc !=3D 1)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;disk name=
 expected&quot;));<br>
+<br>
+=C2=A0 namelen =3D grub_strlen (args[0]);<br>
+=C2=A0 if (namelen &gt; 2 &amp;&amp; (args[0][0] =3D=3D &#39;(&#39;) &amp;=
&amp; (args[0][namelen - 1] =3D=3D &#39;)&#39;))<br>
+=C2=A0 =C2=A0 args[0][namelen - 1] =3D 0;<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_(&quot;invalid=
 disk: %s&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0args[0]);<br>
+<br>
+=C2=A0 if (!is_valid_diskfilter_name (&amp;args[0][1]))<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_(&quot;unrecog=
nized disk: %s&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&amp;args[0][1]);<br>
+<br>
+=C2=A0 disk =3D grub_disk_open (&amp;args[0][1]);<br>
+=C2=A0 if (disk =3D=3D NULL)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_(&quot;no such=
 disk: %s&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&amp;args[0][1]);<br>
+<br>
+=C2=A0 check_pvs_res =3D grub_diskfilter_check_pvs_encrypted (disk, &amp;p=
vs_cnt);<br>
+=C2=A0 grub_disk_close (disk);<br>
+<br>
+=C2=A0 grub_printf(&quot;%s is %sencrypted (%d pv%s examined)\n&quot;, &am=
p;args[0][1],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (check_pvs_res =3D=3D GRU=
B_ERR_NONE) ? &quot;&quot; : &quot;un&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pvs_cnt,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (pvs_cnt &gt; 1) ? &quot;=
s&quot; : &quot;&quot;);<br></blockquote></div></div><div dir=3D"auto">Plea=
se make this translatable</div><div dir=3D"auto"><div class=3D"gmail_quote =
gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
+=C2=A0 return check_pvs_res;<br></blockquote></div></div><div dir=3D"auto"=
>Please set grub_errno properly</div><div dir=3D"auto"><div class=3D"gmail_=
quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+}<br>
+<br>
=C2=A0static struct grub_disk_dev grub_diskfilter_dev =3D<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0.name =3D &quot;diskfilter&quot;,<br>
@@ -1393,14 +1461,21 @@ static struct grub_disk_dev grub_diskfilter_dev =3D=
<br>
=C2=A0 =C2=A0 =C2=A0.next =3D 0<br>
=C2=A0 =C2=A0};<br>
<br>
+static grub_command_t cmd;<br>
+<br>
<br>
=C2=A0GRUB_MOD_INIT(diskfilter)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_disk_dev_register (&amp;grub_diskfilter_dev);<br>
+=C2=A0 cmd =3D grub_register_command (&quot;cryptocheck&quot;, grub_cmd_cr=
yptocheck,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;DEVICE&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Check if a logical volume r=
esides on encrypted disks.&quot;));<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(diskfilter)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_disk_dev_unregister (&amp;grub_diskfilter_dev);<br>
+=C2=A0 if (cmd !=3D NULL)<br>
+=C2=A0 =C2=A0 grub_unregister_command (cmd);<br>
=C2=A0 =C2=A0free_array ();<br>
=C2=A0}<br>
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

--000000000000f013e60634b354a2--


--===============1943357837994126120==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1943357837994126120==--

