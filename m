Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD217C3ABC3
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 12:38:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDMzI-00037K-JV; Fri, 09 May 2025 08:38:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMz4-00032T-RH
 for grub-devel@gnu.org; Fri, 09 May 2025 08:37:47 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDMyx-0002sO-PV
 for grub-devel@gnu.org; Fri, 09 May 2025 08:37:45 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-54298ec925bso3136488e87.3
 for <grub-devel@gnu.org>; Fri, 09 May 2025 05:37:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746794250; x=1747399050; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=xq+D/GV/6kVNYdXxcFMd8VsZPYndiPCneu7BqoR+l6M=;
 b=ibdgqLCf/48o0XCsNYpfV5BwW9YIgc5LqYVAFSeBZZ+Vhm4JA64JCIWECluvnHaubE
 SH0/x0V29vJeb88b07bUG1ST8Q721BfwMONQ1dVDp0r9npA9V1RMY6CUS4uxSb2ajW3i
 TYrw1xFH3MuuqF2ZAKz+62UvRITlJqFYGqvUvujO24+s0oqRSqWwQrHIfQrAafxQzmwY
 UhciNaGAgw5gmMiptMw69f5rU6fFs+b1dNsRO18mJ12zTPhEn7r+NMZ1r5efVlPLeYVR
 LZNGJKVzR5NMWmr5mp5HwXOF+W68xYtwFwTN5F26t03ZLxVElMMNLE+xHET8+8gSDKTI
 2E/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746794250; x=1747399050;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xq+D/GV/6kVNYdXxcFMd8VsZPYndiPCneu7BqoR+l6M=;
 b=wALzUiJ3sVTXf+ES/+GqMwSNmLtrWrObxYpphY7XRDbqEYbyU6Sxg0T5KyOJUhXcqM
 /arKf5dwUHocVt1Z14u6WJsvumUkGwubCcevWGJ8WXmQtrWYZ0HPa9KRN3U8XVpc3p2q
 fd59bw5ApVrG71/S4TgyEC4X7PwfVLnGJhYhmXnJdc/lCZH+7OmsImhwUfHNhI8qXgWW
 31+UDus92SFFnxlNs2zgodUwZxPuuAQOJJV7Df9GJzXj+RdQdAOoS9LwZvsMwZY8CxKt
 iqR/DUoZeSiecawnc1+1oVHvQf8FajApENWZcep5VGlfUA3mmZ8uTXEN+39sj8JImPKC
 VGvA==
X-Gm-Message-State: AOJu0YwlVquv447tsBMdX72Iy5qWPbW1AywYfQO/nf9reVynYdKrTCaM
 jNcU+C2rzVBJpsy7oR8jAjT2k4S+NF3/IUvykH/RnrIVwcWWwjuNyqLUFpBHk/wB/E4tWhD4CX7
 mmCL0fflbf6PeHEunzmcX9xChaPaLNEPR
X-Gm-Gg: ASbGncvlLqkUGdSakix1YogwzVs63LnyAaon2WF/kR5lQH1telx/UIV0cm5CLWF64j5
 6zfRyNtK4R3mvUzyktOk8aiCIAZvYZOVubcs/mvtGaYy8JcDTmljzqIODhdc1N+Hwd3YFyTErE+
 WLvfbjsTVBvjFHKikpawQA49ZPvfZptQrY
X-Google-Smtp-Source: AGHT+IE538uAhFvE7TixA5dzecCxmdrutvFgK4Hq6NnOUyMEVPnMOK4ULj9WTVB4XsFCGpyqsobzATk5qVOsHaAQXGI=
X-Received: by 2002:a05:651c:1477:b0:30c:f60:6c6 with SMTP id
 38308e7fff4ca-326c4539858mr13815221fa.6.1746794249651; Fri, 09 May 2025
 05:37:29 -0700 (PDT)
MIME-Version: 1.0
References: <20250508170214.26577-1-daniel.kiper@oracle.com>
 <20250508170214.26577-7-daniel.kiper@oracle.com>
In-Reply-To: <20250508170214.26577-7-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 15:37:20 +0300
X-Gm-Features: AX0GCFteX1gjFQsG6nR6nNyNFywfIAfrRPZ8gJYJdS0tzXhVmNLpbGNyR6hv0mQ
Message-ID: <CAEaD8JMGQFwgf-umZ-MjALmnNZmo3G2awbSUntcMPzC3yU=sLg@mail.gmail.com>
Subject: Re: [SECURITY PATCH 6/8] disk/cryptodisk: Add the "erase secrets"
 function
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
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
Content-Type: multipart/mixed; boundary="===============8801219308295980844=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8801219308295980844==
Content-Type: multipart/alternative; boundary="000000000000bf0c430634b33a9b"

--000000000000bf0c430634b33a9b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 8 mai 2025, 20:04, Daniel Kiper via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Maxim Suhanov <dfirblog@gmail.com>
>
> This commit adds the grub_cryptodisk_erasesecrets() function to wipe
> master keys from all cryptodisks. This function is EFI-only.
>
> Since there is no easy way to "force unmount" a given encrypted disk,
> this function renders all mounted cryptodisks unusable. An attempt to
> read them will return garbage.
>
That is wrong. We need to unmount it and any further attempt to read from
given disk should return "no such disk".

>
> This is why this function must be used in "no way back" conditions.
>
> Currently, it is used when unloading the cryptodisk module and when
> performing the "exit" command (it is often used to switch to the next
> EFI application). This function is not called when performing the
> "chainloader" command, because the callee may return to GRUB. For this
> reason, users are encouraged to use "exit" instead of "chainloader" to
> execute third-party boot applications.
>
> This function does not guarantee that all secrets are wiped from RAM.
> Console output, chunks from disk read requests and other may remain.
>
> This function does not clear the IV prefix and rekey key for geli disks.
>
> Also, this commit adds the relevant documentation improvements.
>
> Signed-off-by: Maxim Suhanov <dfirblog@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  docs/grub.texi               |  6 ++++++
>  grub-core/commands/minicmd.c | 11 +++++++++++
>  grub-core/disk/cryptodisk.c  | 28 ++++++++++++++++++++++++++++
>  include/grub/cryptodisk.h    |  1 +
>  4 files changed, 46 insertions(+)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 48438c2b6..cc4acb27e 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -6788,6 +6788,11 @@ namespace in addition to the cryptodisk namespace.
>
>  Support for plain encryption mode (plain dm-crypt) is provided via
> separate
>  @command{@pxref{plainmount}} command.
> +
> +On the EFI platform, GRUB tries to erase master keys from memory when th=
e
> cryptodisk
> +module is unloaded or the command @command{exit} is executed. All secret=
s
> remain in
> +memory when the command @command{chainloader} is issued, because
> execution can
> +return to GRUB on the EFI platform.
>  @end deffn
>
>  @node cutmem
> @@ -9406,6 +9411,7 @@ USB support provides benefits similar to ATA (for
> USB disks) or AT (for USB
>  keyboards). In addition it allows USBserial.
>
>  Chainloading refers to the ability to load another bootloader through th=
e
> same protocol
> +and on some platforms, like EFI, allow that bootloader to return to the
> GRUB.
>
>  Hints allow faster disk discovery by already knowing in advance which is
> the disk in
>  question. On some platforms hints are correct unless you move the disk
> between boots.
> diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c
> index 8c5ee3e60..ff4ff021c 100644
> --- a/grub-core/commands/minicmd.c
> +++ b/grub-core/commands/minicmd.c
> @@ -29,6 +29,10 @@
>  #include <grub/command.h>
>  #include <grub/i18n.h>
>
> +#ifdef GRUB_MACHINE_EFI
> +#include <grub/cryptodisk.h>
> +#endif
> +
>  GRUB_MOD_LICENSE ("GPLv3+");
>
>  /* cat FILE */
> @@ -187,6 +191,13 @@ grub_mini_cmd_exit (struct grub_command *cmd
> __attribute__ ((unused)),
>                     int argc __attribute__ ((unused)),
>                     char *argv[] __attribute__ ((unused)))
>  {
> +#ifdef GRUB_MACHINE_EFI
> +  /*
> +   * The "exit" command is often used to launch the next boot applicatio=
n.
> +   * So, erase the secrets.
> +   */
> +  grub_cryptodisk_erasesecrets ();
> +#endif
>    grub_exit ();
>    /* Not reached.  */
>  }
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 7a785a49c..544a30d61 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -1856,6 +1856,31 @@ grub_cryptodisk_challenge_password (void)
>
>    return GRUB_ERR_NONE;
>  }
> +
> +void
> +grub_cryptodisk_erasesecrets (void)
> +{
> +  grub_cryptodisk_t i;
> +  grub_uint8_t *buf;
> +
> +  buf =3D grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN);
> +  if (buf =3D=3D NULL)
> +    grub_fatal ("grub_cryptodisk_erasesecrets: cannot allocate memory");
> +
> +  for (i =3D cryptodisk_list; i !=3D NULL; i =3D i->next)
> +    if (grub_cryptodisk_setkey (i, buf, i->keysize))
> +      grub_fatal ("grub_cryptodisk_erasesecrets: cannot erase secrets fo=
r
> %s", i->source);
> +    else
> +      grub_printf ("Erased crypto secrets for %s\n", i->source);
> +      /*
> +       * Unfortunately, there is no way to "force unmount" a given disk,
> it may
> +       * have mounted "child" disks as well, e.g., an LVM volume. So, th=
is
> +       * function MUST be called when there is no way back, e.g., when
> exiting.
> +       * Otherwise, subsequent read calls for a cryptodisk will return
> garbage.
> +       */
> +
> +  grub_free (buf);
> +}
>  #endif /* GRUB_MACHINE_EFI */
>
>  struct grub_procfs_entry luks_script =3D
> @@ -1880,6 +1905,9 @@ GRUB_MOD_INIT (cryptodisk)
>
>  GRUB_MOD_FINI (cryptodisk)
>  {
> +#ifdef GRUB_MACHINE_EFI
> +  grub_cryptodisk_erasesecrets ();
> +#endif
>    grub_disk_dev_unregister (&grub_cryptodisk_dev);
>    cryptodisk_cleanup ();
>    grub_unregister_extcmd (cmd);
> diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> index 5bb15751d..81e631778 100644
> --- a/include/grub/cryptodisk.h
> +++ b/include/grub/cryptodisk.h
> @@ -205,5 +205,6 @@ grub_cryptodisk_t grub_cryptodisk_get_by_source_disk
> (grub_disk_t disk);
>
>  #ifdef GRUB_MACHINE_EFI
>  grub_err_t grub_cryptodisk_challenge_password (void);
> +void grub_cryptodisk_erasesecrets (void);
>  #endif
>  #endif
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000bf0c430634b33a9b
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
This commit adds the grub_cryptodisk_erasesecrets() function to wipe<br>
master keys from all cryptodisks. This function is EFI-only.<br>
<br>
Since there is no easy way to &quot;force unmount&quot; a given encrypted d=
isk,<br>
this function renders all mounted cryptodisks unusable. An attempt to<br>
read them will return garbage.<br></blockquote></div></div><div dir=3D"auto=
">That is wrong. We need to unmount it and any further attempt to read from=
 given disk should return &quot;no such disk&quot;.</div><div dir=3D"auto">=
<div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
<br>
This is why this function must be used in &quot;no way back&quot; condition=
s.<br>
<br>
Currently, it is used when unloading the cryptodisk module and when<br>
performing the &quot;exit&quot; command (it is often used to switch to the =
next<br>
EFI application). This function is not called when performing the<br>
&quot;chainloader&quot; command, because the callee may return to GRUB. For=
 this<br>
reason, users are encouraged to use &quot;exit&quot; instead of &quot;chain=
loader&quot; to<br>
execute third-party boot applications.<br>
<br>
This function does not guarantee that all secrets are wiped from RAM.<br>
Console output, chunks from disk read requests and other may remain.<br>
<br>
This function does not clear the IV prefix and rekey key for geli disks.<br=
>
<br>
Also, this commit adds the relevant documentation improvements.<br>
<br>
Signed-off-by: Maxim Suhanov &lt;<a href=3D"mailto:dfirblog@gmail.com" targ=
et=3D"_blank" rel=3D"noreferrer">dfirblog@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 6 ++++++<br>
=C2=A0grub-core/commands/minicmd.c | 11 +++++++++++<br>
=C2=A0grub-core/disk/cryptodisk.c=C2=A0 | 28 ++++++++++++++++++++++++++++<b=
r>
=C2=A0include/grub/cryptodisk.h=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A04 files changed, 46 insertions(+)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 48438c2b6..cc4acb27e 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -6788,6 +6788,11 @@ namespace in addition to the cryptodisk namespace.<b=
r>
<br>
=C2=A0Support for plain encryption mode (plain dm-crypt) is provided via se=
parate<br>
=C2=A0@command{@pxref{plainmount}} command.<br>
+<br>
+On the EFI platform, GRUB tries to erase master keys from memory when the =
cryptodisk<br>
+module is unloaded or the command @command{exit} is executed. All secrets =
remain in<br>
+memory when the command @command{chainloader} is issued, because execution=
 can<br>
+return to GRUB on the EFI platform.<br>
=C2=A0@end deffn<br>
<br>
=C2=A0@node cutmem<br>
@@ -9406,6 +9411,7 @@ USB support provides benefits similar to ATA (for USB=
 disks) or AT (for USB<br>
=C2=A0keyboards). In addition it allows USBserial.<br>
<br>
=C2=A0Chainloading refers to the ability to load another bootloader through=
 the same protocol<br>
+and on some platforms, like EFI, allow that bootloader to return to the GR=
UB.<br>
<br>
=C2=A0Hints allow faster disk discovery by already knowing in advance which=
 is the disk in<br>
=C2=A0question. On some platforms hints are correct unless you move the dis=
k between boots.<br>
diff --git a/grub-core/commands/minicmd.c b/grub-core/commands/minicmd.c<br=
>
index 8c5ee3e60..ff4ff021c 100644<br>
--- a/grub-core/commands/minicmd.c<br>
+++ b/grub-core/commands/minicmd.c<br>
@@ -29,6 +29,10 @@<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
<br>
+#ifdef GRUB_MACHINE_EFI<br>
+#include &lt;grub/cryptodisk.h&gt;<br>
+#endif<br>
+<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
=C2=A0/* cat FILE */<br>
@@ -187,6 +191,13 @@ grub_mini_cmd_exit (struct grub_command *cmd __attribu=
te__ ((unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int a=
rgc __attribute__ ((unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char =
*argv[] __attribute__ ((unused)))<br>
=C2=A0{<br>
+#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* The &quot;exit&quot; command is often used to launch the ne=
xt boot application.<br>
+=C2=A0 =C2=A0* So, erase the secrets.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 grub_cryptodisk_erasesecrets ();<br>
+#endif<br>
=C2=A0 =C2=A0grub_exit ();<br>
=C2=A0 =C2=A0/* Not reached.=C2=A0 */<br>
=C2=A0}<br>
diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c<br>
index 7a785a49c..544a30d61 100644<br>
--- a/grub-core/disk/cryptodisk.c<br>
+++ b/grub-core/disk/cryptodisk.c<br>
@@ -1856,6 +1856,31 @@ grub_cryptodisk_challenge_password (void)<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
+<br>
+void<br>
+grub_cryptodisk_erasesecrets (void)<br>
+{<br>
+=C2=A0 grub_cryptodisk_t i;<br>
+=C2=A0 grub_uint8_t *buf;<br>
+<br>
+=C2=A0 buf =3D grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN);<br>
+=C2=A0 if (buf =3D=3D NULL)<br>
+=C2=A0 =C2=A0 grub_fatal (&quot;grub_cryptodisk_erasesecrets: cannot alloc=
ate memory&quot;);<br>
+<br>
+=C2=A0 for (i =3D cryptodisk_list; i !=3D NULL; i =3D i-&gt;next)<br>
+=C2=A0 =C2=A0 if (grub_cryptodisk_setkey (i, buf, i-&gt;keysize))<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fatal (&quot;grub_cryptodisk_erasesecrets: canno=
t erase secrets for %s&quot;, i-&gt;source);<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;Erased crypto secrets for %s\n&quo=
t;, i-&gt;source);<br>
+=C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Unfortunately, there is no way to &quot;force=
 unmount&quot; a given disk, it may<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* have mounted &quot;child&quot; disks as well,=
 e.g., an LVM volume. So, this<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* function MUST be called when there is no way =
back, e.g., when exiting.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Otherwise, subsequent read calls for a crypto=
disk will return garbage.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+<br>
+=C2=A0 grub_free (buf);<br>
+}<br>
=C2=A0#endif /* GRUB_MACHINE_EFI */<br>
<br>
=C2=A0struct grub_procfs_entry luks_script =3D<br>
@@ -1880,6 +1905,9 @@ GRUB_MOD_INIT (cryptodisk)<br>
<br>
=C2=A0GRUB_MOD_FINI (cryptodisk)<br>
=C2=A0{<br>
+#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 grub_cryptodisk_erasesecrets ();<br>
+#endif<br>
=C2=A0 =C2=A0grub_disk_dev_unregister (&amp;grub_cryptodisk_dev);<br>
=C2=A0 =C2=A0cryptodisk_cleanup ();<br>
=C2=A0 =C2=A0grub_unregister_extcmd (cmd);<br>
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h<br>
index 5bb15751d..81e631778 100644<br>
--- a/include/grub/cryptodisk.h<br>
+++ b/include/grub/cryptodisk.h<br>
@@ -205,5 +205,6 @@ grub_cryptodisk_t grub_cryptodisk_get_by_source_disk (g=
rub_disk_t disk);<br>
<br>
=C2=A0#ifdef GRUB_MACHINE_EFI<br>
=C2=A0grub_err_t grub_cryptodisk_challenge_password (void);<br>
+void grub_cryptodisk_erasesecrets (void);<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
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

--000000000000bf0c430634b33a9b--


--===============8801219308295980844==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8801219308295980844==--

