Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7740CC30653
	for <grub-devel@archiver.kernel.org>; Wed, 26 Jun 2024 12:15:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMRYk-0002Du-Mf; Wed, 26 Jun 2024 08:15:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sMRYV-0002D4-IE
 for grub-devel@gnu.org; Wed, 26 Jun 2024 08:15:22 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sMRYP-0003yC-8Q
 for grub-devel@gnu.org; Wed, 26 Jun 2024 08:15:16 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2ec5fad1984so47806461fa.0
 for <grub-devel@gnu.org>; Wed, 26 Jun 2024 05:15:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719404110; x=1720008910; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hDcqGMrxrghYw9iF2NcQUOaF4JNd3T2MqnlCBHZv534=;
 b=MJ4ngY3Tjrh7EN+uFV7x7/og2zJ0cQ9tkdS2dhmQBswlpcYtOcWCQ6xax1jFY/TbGa
 1hKgNOVjG1cUMmKO6W0lQdksrJM/yIoW+/ZMBsT7Ge+4CezlAsvjf07ifXJVfa1jxoUr
 V+a0Q8PrLJlnm3wFWK1cQN7I2y1STRZX9cTZLy5I+69XzoykAGWjb3yp4gTnRqNSveWT
 4huP8scttGgvBANoeyf9jRRS4RI/RKkhgJJI0fB3dH+dOPBWUyVImMxhI8Y+/qzH0TFy
 EE2jUwf2889+w1YOp5jYmMv071gsMzsQOkuEHB+yT4uoCDY1AQvpjPRIax37mlyhMB5s
 Qs2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719404110; x=1720008910;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hDcqGMrxrghYw9iF2NcQUOaF4JNd3T2MqnlCBHZv534=;
 b=A4aRsgnEvrjjJl7Hv+LTr9Ch6umUeYZZz46nBU6WIlPAdwLHBAQVKm98b6XXe3bBG/
 3DnU0xUHwloIfJLJECQg+94YI+NqJJ3Ln5HIfdKYC1LG8sAQO2eQW1hcxpwsjggXgBb+
 HPnG9d7vVIPXn6c/TEBY9qHvoV9WEaU/iWW4o7i8SmhQe+yhNnGI8Jr2/coyuZJRDZ0j
 q1xF4yJU1NvVKBwGN3b1ifXz7WnFLd2PvgsUeU/IIMBQrAFSQ2oHYtAaMcYGzlBaPf1g
 jmF1FLZQIgVYNYxZlkb3aRClwbMg9+F2CeC+y2GMA3qOsPgRa7nwGGcSouC094xMKcxQ
 ndhw==
X-Gm-Message-State: AOJu0YxlyfFXYWdmbPpILBo4xTFBG+gzQ3XVs6Cz5ZzJ7bwxjdyeTYIv
 PgJpbg7RMraESezxsc1TTBIjTwW8BC5eG+Iky5bUkIlKrubw0fEmfjo67F7bor2NtGerSNju/D4
 ArAH/p0Q+CB7GfKZsuiIQkPAA6NK4aKjNryIRYg==
X-Google-Smtp-Source: AGHT+IGQxNRCdO6nN5T3vwZfX9qfQXKULXjusxdX3zDtN6iX7w5HQnuoqdDuysuNcm+MP5xWJnISPLKYislO2GXe38I=
X-Received: by 2002:a2e:9258:0:b0:2ec:4f01:2c0f with SMTP id
 38308e7fff4ca-2ec5b31a392mr72197231fa.26.1719404110028; Wed, 26 Jun 2024
 05:15:10 -0700 (PDT)
MIME-Version: 1.0
References: <20240626104911.1119878-2-mchauras@linux.ibm.com>
In-Reply-To: <20240626104911.1119878-2-mchauras@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 26 Jun 2024 15:15:01 +0300
Message-ID: <CAEaD8JMdH=9f=n2HrZbVjrrr9+n3=TAOHbT-E6h0Wx18ZpuRKg@mail.gmail.com>
Subject: Re: [PATCH V6] ieee1275/ofdisk: retry on open and read failure
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Content-Type: multipart/mixed; boundary="===============6550846942343065335=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6550846942343065335==
Content-Type: multipart/alternative; boundary="00000000000034287e061bc9f7f9"

--00000000000034287e061bc9f7f9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Should we add a random wait to avoid all the machines retrying au the same
time?

Le mer. 26 juin 2024, 13:57, Mukesh Kumar Chaurasiya <mchauras@linux.ibm.co=
m>
a =C3=A9crit :

> Sometimes, when booting from a very busy SAN, the access to the
> disk can fail and then GRUB will eventually drop to GRUB prompt.
> This scenario is more frequent when deploying many machines at
> the same time using the same SAN.
> This patch aims to force the ofdisk module to retry the open or
> read function for network disks after it fails. We use
> DEFAULT_RETRY_TIMEOUT, which is 15 seconds to specify the time it'll
> retry to access the disk before it definitely fails. The timeout can be
> changed by setting the environment variable ofdisk_retry_timeout.
> If the environment variable fails to read, GRUB will consider the
> default value of 15 seconds.
>
> Signed-off-by: Diego Domingos <diegodo@linux.vnet.ibm.com>
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
> ---
>  docs/grub.texi                   |  8 ++++
>  grub-core/disk/ieee1275/ofdisk.c | 82 ++++++++++++++++++++++++++++++--
>  2 files changed, 87 insertions(+), 3 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index f3bdc2564..9514271fc 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3308,6 +3308,7 @@ These variables have special meaning to GRUB.
>  * net_default_ip::
>  * net_default_mac::
>  * net_default_server::
> +* ofdisk_retry_timeout::
>  * pager::
>  * prefix::
>  * pxe_blksize::
> @@ -3738,6 +3739,13 @@ The default is the value of @samp{color_normal}
> (@pxref{color_normal}).
>  @xref{Network}.
>
>
> +@node ofdisk_retry_timeout
> +@subsection ofdisk_retry_timeout
> +
> +The time in seconds till which the GRUB will retry to open or read a dis=
k
> in
> +case of failure to do so. This value defaults to 15 seconds.
> +
> +
>  @node pager
>  @subsection pager
>
> diff --git a/grub-core/disk/ieee1275/ofdisk.c
> b/grub-core/disk/ieee1275/ofdisk.c
> index c6cba0c8a..675e039c5 100644
> --- a/grub-core/disk/ieee1275/ofdisk.c
> +++ b/grub-core/disk/ieee1275/ofdisk.c
> @@ -24,6 +24,9 @@
>  #include <grub/ieee1275/ofdisk.h>
>  #include <grub/i18n.h>
>  #include <grub/time.h>
> +#include <grub/env.h>
> +
> +#define RETRY_DEFAULT_TIMEOUT 15
>
>  static char *last_devpath;
>  static grub_ieee1275_ihandle_t last_ihandle;
> @@ -452,7 +455,7 @@ compute_dev_path (const char *name)
>  }
>
>  static grub_err_t
> -grub_ofdisk_open (const char *name, grub_disk_t disk)
> +grub_ofdisk_open_real (const char *name, grub_disk_t disk)
>  {
>    grub_ieee1275_phandle_t dev;
>    char *devpath;
> @@ -525,6 +528,54 @@ grub_ofdisk_open (const char *name, grub_disk_t disk=
)
>    return 0;
>  }
>
> +static grub_uint64_t
> +grub_ofdisk_disk_timeout (grub_disk_t disk)
> +{
> +  grub_uint64_t retry =3D RETRY_DEFAULT_TIMEOUT;
> +  const char *timeout =3D grub_env_get ("ofdisk_retry_timeout");
> +  const char *timeout_end;
> +
> +  if (grub_strstr (disk->name, "fibre-channel") !=3D NULL ||
> +      grub_strstr (disk->name, "vfc-client") !=3D NULL)
> +    {
> +      if (timeout =3D=3D NULL)
> +          return retry;
> +      retry =3D grub_strtoul (timeout, &timeout_end, 10);
> +      /* Ignore all errors and return default timeout */
> +      if (*timeout =3D=3D '\0' ||
> +          *timeout_end !=3D '\0')
> +          return RETRY_DEFAULT_TIMEOUT;
> +    }
> +  else
> +    return 0;
> +
> +  return retry;
> +}
> +
> +static grub_err_t
> +grub_ofdisk_open (const char *name, grub_disk_t disk)
> +{
> +  grub_err_t err;
> +  grub_uint64_t timeout =3D grub_get_time_ms () + (grub_ofdisk_disk_time=
out
> (disk) * 1000);
> +  grub_uint16_t inc =3D 0;
> +
> +  do
> +    {
> +      err =3D grub_ofdisk_open_real (name, disk);
> +      if (err =3D=3D GRUB_ERR_UNKNOWN_DEVICE)
> +          grub_dprintf ("ofdisk", "Failed to open disk %s.\n", name);
> +      if (grub_get_time_ms () >=3D timeout)
> +        break;
> +      grub_dprintf ("ofdisk", "Retry to open disk %s.\n", name);
> +      /*
> +       * Increase wait time for subsequent requests
> +       * Cur time is used as a source of randomness
> +       */
> +      grub_millisleep ((32 << ++inc) * (grub_get_time_ms () % 32));
> +    } while (1);
> +  return err;
> +}
> +
>  static void
>  grub_ofdisk_close (grub_disk_t disk)
>  {
> @@ -568,8 +619,8 @@ grub_ofdisk_prepare (grub_disk_t disk,
> grub_disk_addr_t sector)
>  }
>
>  static grub_err_t
> -grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
> -                 grub_size_t size, char *buf)
> +grub_ofdisk_read_real (grub_disk_t disk, grub_disk_addr_t sector,
> +                       grub_size_t size, char *buf)
>  {
>    grub_err_t err;
>    grub_ssize_t actual;
> @@ -587,6 +638,31 @@ grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t
> sector,
>    return 0;
>  }
>
> +static grub_err_t
> +grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
> +                  grub_size_t size, char *buf)
> +{
> +  grub_err_t err;
> +  grub_uint64_t timeout =3D grub_get_time_ms () + (grub_ofdisk_disk_time=
out
> (disk) * 1000);
> +  grub_uint16_t inc =3D 0;
> +
> +  do
> +    {
> +      err =3D grub_ofdisk_read_real (disk, sector, size, buf);
> +      if (err =3D=3D GRUB_ERR_UNKNOWN_DEVICE)
> +          grub_dprintf ("ofdisk", "Failed to read disk %s.\n",
> (char*)disk->data);
> +      if (grub_get_time_ms () >=3D timeout)
> +        break;
> +      grub_dprintf ("ofdisk", "Retry to read disk %s.\n",
> (char*)disk->data);
> +      /*
> +       * Increase wait time for subsequent requests
> +       * Cur time is used as a source of randomness
> +       */
> +      grub_millisleep ((32 << ++inc) * (grub_get_time_ms () % 32));
> +    } while (1);
> +  return err;
> +}
> +
>  static grub_err_t
>  grub_ofdisk_write (grub_disk_t disk, grub_disk_addr_t sector,
>                    grub_size_t size, const char *buf)
> --
> 2.45.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000034287e061bc9f7f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Should we add a random wait to avoid all the machines ret=
rying au the same time?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr=
" class=3D"gmail_attr">Le mer. 26 juin 2024, 13:57, Mukesh Kumar Chaurasiya=
 &lt;<a href=3D"mailto:mchauras@linux.ibm.com">mchauras@linux.ibm.com</a>&g=
t; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Sometimes, w=
hen booting from a very busy SAN, the access to the<br>
disk can fail and then GRUB will eventually drop to GRUB prompt.<br>
This scenario is more frequent when deploying many machines at<br>
the same time using the same SAN.<br>
This patch aims to force the ofdisk module to retry the open or<br>
read function for network disks after it fails. We use<br>
DEFAULT_RETRY_TIMEOUT, which is 15 seconds to specify the time it&#39;ll<br=
>
retry to access the disk before it definitely fails. The timeout can be<br>
changed by setting the environment variable ofdisk_retry_timeout.<br>
If the environment variable fails to read, GRUB will consider the<br>
default value of 15 seconds.<br>
<br>
Signed-off-by: Diego Domingos &lt;<a href=3D"mailto:diegodo@linux.vnet.ibm.=
com" target=3D"_blank" rel=3D"noreferrer">diegodo@linux.vnet.ibm.com</a>&gt=
;<br>
Signed-off-by: Mukesh Kumar Chaurasiya &lt;<a href=3D"mailto:mchauras@linux=
.ibm.com" target=3D"_blank" rel=3D"noreferrer">mchauras@linux.ibm.com</a>&g=
t;<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 8 ++++<br>
=C2=A0grub-core/disk/ieee1275/ofdisk.c | 82 ++++++++++++++++++++++++++++++-=
-<br>
=C2=A02 files changed, 87 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index f3bdc2564..9514271fc 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -3308,6 +3308,7 @@ These variables have special meaning to GRUB.<br>
=C2=A0* net_default_ip::<br>
=C2=A0* net_default_mac::<br>
=C2=A0* net_default_server::<br>
+* ofdisk_retry_timeout::<br>
=C2=A0* pager::<br>
=C2=A0* prefix::<br>
=C2=A0* pxe_blksize::<br>
@@ -3738,6 +3739,13 @@ The default is the value of @samp{color_normal} (@px=
ref{color_normal}).<br>
=C2=A0@xref{Network}.<br>
<br>
<br>
+@node ofdisk_retry_timeout<br>
+@subsection ofdisk_retry_timeout<br>
+<br>
+The time in seconds till which the GRUB will retry to open or read a disk =
in<br>
+case of failure to do so. This value defaults to 15 seconds.<br>
+<br>
+<br>
=C2=A0@node pager<br>
=C2=A0@subsection pager<br>
<br>
diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee1275/ofd=
isk.c<br>
index c6cba0c8a..675e039c5 100644<br>
--- a/grub-core/disk/ieee1275/ofdisk.c<br>
+++ b/grub-core/disk/ieee1275/ofdisk.c<br>
@@ -24,6 +24,9 @@<br>
=C2=A0#include &lt;grub/ieee1275/ofdisk.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/time.h&gt;<br>
+#include &lt;grub/env.h&gt;<br>
+<br>
+#define RETRY_DEFAULT_TIMEOUT 15<br>
<br>
=C2=A0static char *last_devpath;<br>
=C2=A0static grub_ieee1275_ihandle_t last_ihandle;<br>
@@ -452,7 +455,7 @@ compute_dev_path (const char *name)<br>
=C2=A0}<br>
<br>
=C2=A0static grub_err_t<br>
-grub_ofdisk_open (const char *name, grub_disk_t disk)<br>
+grub_ofdisk_open_real (const char *name, grub_disk_t disk)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_ieee1275_phandle_t dev;<br>
=C2=A0 =C2=A0char *devpath;<br>
@@ -525,6 +528,54 @@ grub_ofdisk_open (const char *name, grub_disk_t disk)<=
br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+static grub_uint64_t<br>
+grub_ofdisk_disk_timeout (grub_disk_t disk)<br>
+{<br>
+=C2=A0 grub_uint64_t retry =3D RETRY_DEFAULT_TIMEOUT;<br>
+=C2=A0 const char *timeout =3D grub_env_get (&quot;ofdisk_retry_timeout&qu=
ot;);<br>
+=C2=A0 const char *timeout_end;<br>
+<br>
+=C2=A0 if (grub_strstr (disk-&gt;name, &quot;fibre-channel&quot;) !=3D NUL=
L ||<br>
+=C2=A0 =C2=A0 =C2=A0 grub_strstr (disk-&gt;name, &quot;vfc-client&quot;) !=
=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (timeout =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return retry;<br>
+=C2=A0 =C2=A0 =C2=A0 retry =3D grub_strtoul (timeout, &amp;timeout_end, 10=
);<br>
+=C2=A0 =C2=A0 =C2=A0 /* Ignore all errors and return default timeout */<br=
>
+=C2=A0 =C2=A0 =C2=A0 if (*timeout =3D=3D &#39;\0&#39; ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *timeout_end !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return RETRY_DEFAULT_TIMEOUT;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 return retry;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_ofdisk_open (const char *name, grub_disk_t disk)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint64_t timeout =3D grub_get_time_ms () + (grub_ofdisk_disk_t=
imeout (disk) * 1000);<br>
+=C2=A0 grub_uint16_t inc =3D 0;<br>
+<br>
+=C2=A0 do<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_ofdisk_open_real (name, disk);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err =3D=3D GRUB_ERR_UNKNOWN_DEVICE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;ofdisk&quot;, &quot=
;Failed to open disk %s.\n&quot;, name);<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt;=3D timeout)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;ofdisk&quot;, &quot;Retry to open=
 disk %s.\n&quot;, name);<br>
+=C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Increase wait time for subsequent requests<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Cur time is used as a source of randomness<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 grub_millisleep ((32 &lt;&lt; ++inc) * (grub_get_time=
_ms () % 32));<br>
+=C2=A0 =C2=A0 } while (1);<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
=C2=A0static void<br>
=C2=A0grub_ofdisk_close (grub_disk_t disk)<br>
=C2=A0{<br>
@@ -568,8 +619,8 @@ grub_ofdisk_prepare (grub_disk_t disk, grub_disk_addr_t=
 sector)<br>
=C2=A0}<br>
<br>
=C2=A0static grub_err_t<br>
-grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t =
size, char *buf)<br>
+grub_ofdisk_read_real (grub_disk_t disk, grub_disk_addr_t sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_size_t size, char *buf)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_err_t err;<br>
=C2=A0 =C2=A0grub_ssize_t actual;<br>
@@ -587,6 +638,31 @@ grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t s=
ector,<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+static grub_err_t<br>
+grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t=
 size, char *buf)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint64_t timeout =3D grub_get_time_ms () + (grub_ofdisk_disk_t=
imeout (disk) * 1000);<br>
+=C2=A0 grub_uint16_t inc =3D 0;<br>
+<br>
+=C2=A0 do<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_ofdisk_read_real (disk, sector, size, bu=
f);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err =3D=3D GRUB_ERR_UNKNOWN_DEVICE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;ofdisk&quot;, &quot=
;Failed to read disk %s.\n&quot;, (char*)disk-&gt;data);<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt;=3D timeout)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;ofdisk&quot;, &quot;Retry to read=
 disk %s.\n&quot;, (char*)disk-&gt;data);<br>
+=C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Increase wait time for subsequent requests<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Cur time is used as a source of randomness<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 grub_millisleep ((32 &lt;&lt; ++inc) * (grub_get_time=
_ms () % 32));<br>
+=C2=A0 =C2=A0 } while (1);<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_ofdisk_write (grub_disk_t disk, grub_disk_addr_t sector,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_s=
ize_t size, const char *buf)<br>
-- <br>
2.45.2<br>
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

--00000000000034287e061bc9f7f9--


--===============6550846942343065335==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6550846942343065335==--

