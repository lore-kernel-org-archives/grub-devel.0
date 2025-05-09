Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05AA1C3ABC3
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:34:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDMvU-0001k6-Hs; Fri, 09 May 2025 08:34:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMvR-0001jh-9m
 for grub-devel@gnu.org; Fri, 09 May 2025 08:34:01 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMvP-0002TQ-0u
 for grub-devel@gnu.org; Fri, 09 May 2025 08:34:01 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-326cf24aa35so75961fa.2
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:33:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794034; x=1747398834; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=DTehIJ3jcLYn+7pDCWzpaYWHQYQUBcUw5RDr2Y/7RvU=;
 b=IiUhE47IUoOvbmeKromOujL0x/Hegy/z3r8WOn0OXhCaNLpBGEsidVbeZnXmxH2XOj
 Z2noTK17d+54xzQSBqUQFITWl88HS9nJrXSVwRY0Un0rGbmPbJLuX5FnyqPXCwTWyWkj
 xL2Af+VWkVwHtwmN7QgVVBubJvePD39EWd8f85TpaRJ3hLGtl9fC2LpquElHg09z8e2k
 jFA+frkpxPrOUBI4ANpWapOWH2LlN0lIpnmPCQvozW5z6QPhVTQUqC+1/tpyCFwNgfcZ
 yqfti/P/83es1mcK/+JxUoUY+CzY1GRfUVXAfMlIhBPFV2WCSt2uMYpDtizlOjDBJvEp
 vwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794034; x=1747398834;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DTehIJ3jcLYn+7pDCWzpaYWHQYQUBcUw5RDr2Y/7RvU=;
 b=fojZIjwpsJJTRpgIAfuwnPc9K1u2lQZ5j0UK2BGgzOkAacAa5kPtfZ76biTmCOgJL3
 kuN2xn26V+Lntn/n4pdKQXb8/BeygnEUe97eP24Ah2DBaTbBkU57Tt/QEezIzgjJTCJe
 J1r3Eg962cPr7UZ7HhgIt9EDL2E5L2mrKZ1pzZ0Q2wpkJLH4SYUfwqcxya+miteCveqP
 8iVxucM5DLeU2rtUrU591kXFHPMu8i19Dk876gwWfNJKVJRKbZMfX+mAdZXRILdKqBu8
 nOTNv1Os+eU9pszfVNhNkjhj0gQMAiVBr3kGA2toktBdAqQIKPcgeYWyE/Rh5PE5MaQw
 /i2w==
X-Gm-Message-State: AOJu0Yy25zOpORZ8/exywKsjjNHUbDDumQ28oMzKxFSLTrlguyWRlviU
 HEkFFcDohx4gxl0QAXiPFhBo5MK0JUMrdGtPCoUylp7zRsOkxAfPRQiHB7mzo+J9XuI26TDjVGG
 R0ovRyzrUk3wDvvNoXwPeAJUzbo6E8OKD
X-Gm-Gg: ASbGncuZmm5ydlb6DJt1Ni+JJp6NK3p9NQHz8e+d0gPIkLStZ4KAy3/E2/KeDSGwae4
 IBxp3C7pDK1qOAAdlRdzUfwUi/NP1GBDegG4sky+PfnCm7BHHJR9xHmpMvSWnNlzQN2COwL7Gv+
 AkHgE6lOHWnCy8T0A2XI2uPw==
X-Google-Smtp-Source: AGHT+IGZ3KPbz3pbpLUmuH4aNyoGvKvfyfoPu9CG9kIfFmU6xCidFvc/l12WkUwFlFeqxLI1WKDjfJVMUSt7hEtlUZg=
X-Received: by 2002:a05:651c:547:b0:30d:dad4:e074 with SMTP id
 38308e7fff4ca-326c459a4e1mr12873411fa.6.1746794034143; Fri, 09 May 2025
 05:33:54 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-9-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-9-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:33:45 +0300
X-Gm-Features: AX0GCFtEqXc1FdMBzgQ9hEGWIZImZxu1cnb_rgMq2QWU5OpePK7lbtKEVet3tz4
Message-ID: <CAEaD8JNovCsRzMNetSMSO-oEuy-eScNQwBBuXmYrd8zYgH04fA@mail.gmail.com>
Subject: Re: [SECURITY PATCH 8/8] cryptocheck: Add --quiet option
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, dfirblog@gmail.com,
 eworm@archlinux.org, 
 Gary Lin <glin@suse.com>, mbenatto@redhat.com, Michael Chang <mchang@suse.com>,
 meissner@suse.com, tpowa@archlinux.org
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
Content-Type: multipart/mixed; boundary="===============8571605542286058659=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8571605542286058659==
Content-Type: multipart/alternative; boundary="000000000000e6a7470634b32dd1"

--000000000000e6a7470634b32dd1
Content-Type: text/plain; charset="UTF-8"

Can we use extcmd for this?


>
>
>    if (disk->dev->id == GRUB_DISK_DEVICE_DISKFILTER_ID)
>      {
> +      char opt[] = "--quiet";
> +      char *args[2];
> +
>        cmd = grub_command_find ("cryptocheck");
>        if (cmd == NULL) /* No diskfilter module loaded for some reason. */
>          return true;
> @@ -77,7 +80,9 @@ is_unencrypted_disk (grub_disk_t disk)
>          return true;
>
>        grub_snprintf (disk_str, disk_str_len, "(%s)", disk->name);
> -      res = cmd->func (cmd, 1, &disk_str);
> +      args[0] = opt;
> +      args[1] = disk_str;
> +      res = cmd->func (cmd, 2, args);
>        grub_free (disk_str);
>        return (res != GRUB_ERR_NONE) ? true : false; /* GRUB_ERR_NONE for
> encrypted. */
>      }
> diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
> index 9eda22e3f..3a26de60c 100644
> --- a/grub-core/disk/diskfilter.c
> +++ b/grub-core/disk/diskfilter.c
> @@ -1414,6 +1414,19 @@ grub_cmd_cryptocheck (grub_command_t cmd
> __attribute__ ((unused)),
>    int check_pvs_res;
>    int namelen;
>    int pvs_cnt;
> +  int opt_quiet = 0;
> +
> +  if (argc == 2)
>
This needs extcmd for both consistency and better documentation.

> +    {
> +      if (grub_strcmp (args[0], "--quiet") == 0)
> +       {
> +         opt_quiet = 1;
> +         argc--;
> +         args++;
> +       }
> +      else
> +       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized option:
> %s"), args[0]);
> +    }
>
>    if (argc != 1)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("disk name expected"));
> @@ -1436,11 +1449,11 @@ grub_cmd_cryptocheck (grub_command_t cmd
> __attribute__ ((unused)),
>
>    check_pvs_res = grub_diskfilter_check_pvs_encrypted (disk, &pvs_cnt);
>    grub_disk_close (disk);
> -
> -  grub_printf("%s is %sencrypted (%d pv%s examined)\n", &args[0][1],
>
Please make this properly translatable. Use full sentences, ngettext and
avoid string arithmetic.

> -              (check_pvs_res == GRUB_ERR_NONE) ? "" : "un",
> -              pvs_cnt,
> -              (pvs_cnt > 1) ? "s" : "");
> +  if (!opt_quiet)
> +    grub_printf ("%s is %sencrypted (%d pv%s examined)\n", &args[0][1],
> +                (check_pvs_res == GRUB_ERR_NONE) ? "" : "un",
> +                pvs_cnt,
> +                (pvs_cnt > 1) ? "s" : "");
>

>

--000000000000e6a7470634b32dd1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">Can we use extcmd for this?</div><br><d=
iv class=3D"gmail_quote gmail_quote_container" dir=3D"auto"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><br><br><br>
=C2=A0 =C2=A0if (disk-&gt;dev-&gt;id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID)=
<br>
=C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 char opt[] =3D &quot;--quiet&quot;;<br>
+=C2=A0 =C2=A0 =C2=A0 char *args[2];<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0cmd =3D grub_command_find (&quot;cryptocheck&quo=
t;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (cmd =3D=3D NULL) /* No diskfilter module loa=
ded for some reason. */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return true;<br>
@@ -77,7 +80,9 @@ is_unencrypted_disk (grub_disk_t disk)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return true;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_snprintf (disk_str, disk_str_len, &quot;(%s=
)&quot;, disk-&gt;name);<br>
-=C2=A0 =C2=A0 =C2=A0 res =3D cmd-&gt;func (cmd, 1, &amp;disk_str);<br>
+=C2=A0 =C2=A0 =C2=A0 args[0] =3D opt;<br>
+=C2=A0 =C2=A0 =C2=A0 args[1] =3D disk_str;<br>
+=C2=A0 =C2=A0 =C2=A0 res =3D cmd-&gt;func (cmd, 2, args);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (disk_str);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return (res !=3D GRUB_ERR_NONE) ? true : false; =
/* GRUB_ERR_NONE for encrypted. */<br>
=C2=A0 =C2=A0 =C2=A0}<br>
diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c<br>
index 9eda22e3f..3a26de60c 100644<br>
--- a/grub-core/disk/diskfilter.c<br>
+++ b/grub-core/disk/diskfilter.c<br>
@@ -1414,6 +1414,19 @@ grub_cmd_cryptocheck (grub_command_t cmd __attribute=
__ ((unused)),<br>
=C2=A0 =C2=A0int check_pvs_res;<br>
=C2=A0 =C2=A0int namelen;<br>
=C2=A0 =C2=A0int pvs_cnt;<br>
+=C2=A0 int opt_quiet =3D 0;<br>
+<br>
+=C2=A0 if (argc =3D=3D 2)<br></blockquote></div><div dir=3D"auto">This nee=
ds extcmd for both consistency and better documentation.</div><div class=3D=
"gmail_quote gmail_quote_container" dir=3D"auto"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (args[0], &quot;--quiet&quot;) =3D=3D=
 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt_quiet =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0argc--;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0args++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&q=
uot;unrecognized option: %s&quot;), args[0]);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0if (argc !=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;disk=
 name expected&quot;));<br>
@@ -1436,11 +1449,11 @@ grub_cmd_cryptocheck (grub_command_t cmd __attribut=
e__ ((unused)),<br>
<br>
=C2=A0 =C2=A0check_pvs_res =3D grub_diskfilter_check_pvs_encrypted (disk, &=
amp;pvs_cnt);<br>
=C2=A0 =C2=A0grub_disk_close (disk);<br>
-<br>
-=C2=A0 grub_printf(&quot;%s is %sencrypted (%d pv%s examined)\n&quot;, &am=
p;args[0][1],<br></blockquote></div><div dir=3D"auto">Please make this prop=
erly translatable. Use full sentences, ngettext and avoid string arithmetic=
.</div><div class=3D"gmail_quote gmail_quote_container" dir=3D"auto"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (check_pvs_res =3D=3D GRU=
B_ERR_NONE) ? &quot;&quot; : &quot;un&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pvs_cnt,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (pvs_cnt &gt; 1) ? &quot;=
s&quot; : &quot;&quot;);<br>
+=C2=A0 if (!opt_quiet)<br>
+=C2=A0 =C2=A0 grub_printf (&quot;%s is %sencrypted (%d pv%s examined)\n&qu=
ot;, &amp;args[0][1],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (check_pvs_res =3D=
=3D GRUB_ERR_NONE) ? &quot;&quot; : &quot;un&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pvs_cnt,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (pvs_cnt &gt; 1) ?=
 &quot;s&quot; : &quot;&quot;);<br></blockquote></div><div class=3D"gmail_q=
uote gmail_quote_container" dir=3D"auto"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=C2=
=A0<br>
</blockquote></div></div>

--000000000000e6a7470634b32dd1--


--===============8571605542286058659==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8571605542286058659==--

