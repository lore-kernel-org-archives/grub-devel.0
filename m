Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2EC7C27C54
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 15:34:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFF85-0002Bn-33; Thu, 06 Jun 2024 11:34:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sFF83-0002BY-UJ
 for grub-devel@gnu.org; Thu, 06 Jun 2024 11:34:15 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sFF81-0004wl-Py
 for grub-devel@gnu.org; Thu, 06 Jun 2024 11:34:15 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2eaafda3b5cso13910221fa.3
 for <grub-devel@gnu.org>; Thu, 06 Jun 2024 08:34:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1717688051; x=1718292851; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=6/0XiII9Z//iIgmbIrX+B96mOBcrtHALsZ9jgzzqtNE=;
 b=dpjwrXhkB6UYZ6ha7y2qtqPYOX3ztwyLwD9RNWWDzvKH/tTDSF0NgPnvTuBgdonL2j
 Gy6B1PKSeEvv0x6m5SEx3pQnqkYn7ZuJmjk4kBzJFwEzN0LMlmcmhkZGSOOrNi2LUhXh
 l/dJADSbMhQ2WNvItjlU1hoViE5bOUs0uMVzvmM+9TZIuyBlMHyiYOrImkdB4U2eMED+
 o7bt+nxQ9VjyrUGennGhruWrWD8BlKrPWm86txINyOV+pf5hv641sbBVTpuSlotqAW2z
 Epp/wXbxnRZgGbqV8M7YlkSu7hY1z74vZH9t/xUpiviwh3o2cqrlJSzqiPNdJ5/G0ck0
 O+Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717688051; x=1718292851;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6/0XiII9Z//iIgmbIrX+B96mOBcrtHALsZ9jgzzqtNE=;
 b=E3h0dYuZAWrdJBycVZZdG/0/KdLcO9jjen8QDiIRijZqn7hrY39TPPVU6XIdls8TPU
 3MHn23ecpR2kgWpSIBH9fcRok/BkJlb99FShKfWCuk4x/zkyt4q8hFuDdkEUvuP/1cUA
 xEWX99Gmu2Jscq50/BOZi/Fsg1UXBDVGF8xz+afiqQKIXisec1tmO9l43surtp8AfN2c
 W9RMFzYyYJzL/jbpZvjnVZW+oOYBk9azD6oLRUTQmhxqZNEiAgYwappQEwyriPZMel4a
 ZkMYqrWgON9hZP7tD6tzpuQ0DIOh/ZaaKXixMQ05CjaD4WPRGoHv9VxRN+VfysYjasIr
 Eabg==
X-Gm-Message-State: AOJu0YweWdMBvEAb/v2570dQ6V2O6hiKlE1E4Ia5EoHeYoDxKsb4jMT2
 5LG7MjV2E9WLVs7y37bNrFwCiHvZAAsSru8tvJ5df1oKk79OixP+I3jus1uzHNrqnr2iJPbMLO2
 6ym0sCOW6py0gqWcPemL4xdDlfJDO2VXpvOg=
X-Google-Smtp-Source: AGHT+IHeQk10NmIQEQgsrKKcVoRqIZPhGQ2B7oOPZBt6Sci7hfqYJ+0Zv36hinMvav/pYh2aQNolb3my70jPycDgAhM=
X-Received: by 2002:a2e:a547:0:b0:2e0:37be:b70f with SMTP id
 38308e7fff4ca-2eadce3ffbbmr437291fa.26.1717688050936; Thu, 06 Jun 2024
 08:34:10 -0700 (PDT)
MIME-Version: 1.0
References: <20240606123727.38614-1-avnish@linux.ibm.com>
 <20240606123727.38614-3-avnish@linux.ibm.com>
In-Reply-To: <20240606123727.38614-3-avnish@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 6 Jun 2024 17:34:00 +0200
Message-ID: <CAEaD8JMaD7D-3mmMEqXLoZuat7mKd_nb3eakJeOcRdsV1RLY0w@mail.gmail.com>
Subject: Re: [PATCH v3 2/6] ieee1275/powerpc: enables device mapper discovery
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, brking@linux.ibm.com, 
 meghanaprakash@in.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>, 
 Diego Domingos <diegodo@br.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0477787004596633856=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0477787004596633856==
Content-Type: multipart/alternative; boundary="0000000000001c7135061a3a6a49"

--0000000000001c7135061a3a6a49
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2 problems:
* How does dm device ends up on ofpathname? It should be handled by grub
internal logic in most cases and not end up in of-specific paths
* Why not use existing devmapper functions already present in codebase?

Le jeu. 6 juin 2024, 14:40, Avnish Chouhan <avnish@linux.ibm.com> a =C3=A9c=
rit :

> This patch enables the device mapper discovery on ofpath.c. Currently,
> when we are dealing with a device like /dev/dm-* the ofpath returns null
> since there is no function implemented to handle this case.
>
> This patch implements a function that will look into /sys/block/dm-*
> devices and search recursively inside slaves directory to find the root
> disk.
>
> Signed-off-by: Diego Domingos <diegodo@br.ibm.com>
> Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> ---
>  grub-core/osdep/linux/ofpath.c | 64
> +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 63 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/osdep/linux/ofpath.c
> b/grub-core/osdep/linux/ofpath.c
> index 0f5d54e9f2d..cc849d9c94c 100644
> --- a/grub-core/osdep/linux/ofpath.c
> +++ b/grub-core/osdep/linux/ofpath.c
> @@ -37,6 +37,7 @@
>  #include <fcntl.h>
>  #include <errno.h>
>  #include <ctype.h>
> +#include <dirent.h>
>
>  #ifdef __sparc__
>  typedef enum
> @@ -755,13 +756,74 @@ strip_trailing_digits (const char *p)
>    return new;
>  }
>
> +static char *
> +get_slave_from_dm (const char * device)
> +{
> +  char *curr_device, *tmp;
> +  char *directory;
> +  char *ret =3D NULL;
> +  directory =3D grub_strdup (device);
> +  tmp =3D get_basename (directory);
> +  curr_device =3D grub_strdup (tmp);
> +  *tmp =3D '\0';
> +
> +  /* Recursively check for slaves devices so we can find the root device
> */
> +  while ((curr_device[0] =3D=3D 'd') && (curr_device[1] =3D=3D 'm') &&
> (curr_device[2] =3D=3D '-'))
> +    {
> +      DIR *dp;
> +      struct dirent *ep;
> +      char* device_path;
> +      device_path =3D grub_xasprintf ("/sys/block/%s/slaves", curr_devic=
e);
> +      dp =3D opendir (device_path);
> +
> +      if (dp !=3D NULL)
> +        {
> +          ep =3D readdir (dp);
> +
> +          while (ep !=3D NULL)
> +            {
> +              /* avoid some system directories */
> +              if (!strcmp(ep->d_name,"."))
> +                goto next_dir;
> +              if (!strcmp(ep->d_name,".."))
> +                goto next_dir;
> +
> +              free (curr_device);
> +              free (ret);
> +              curr_device =3D grub_strdup (ep->d_name);
> +              ret =3D grub_xasprintf ("%s%s", directory, curr_device);
> +              break;
> +
> +              next_dir:
> +              ep =3D readdir (dp);
> +              continue;
> +            }
> +          closedir (dp);
> +        }
> +      else
> +        grub_util_warn (_("cannot open directory `%s'"), device_path);
> +      free (device_path);
> +    }
> +  free (directory);
> +  free (curr_device);
> +
> +  return ret;
> +}
> +
>  char *
>  grub_util_devname_to_ofpath (const char *sys_devname)
>  {
> -  char *name_buf, *device, *devnode, *devicenode, *ofpath;
> +  char *name_buf, *device, *devnode, *devicenode, *ofpath, *realname;
>
>    name_buf =3D xrealpath (sys_devname);
>
> +  realname =3D get_slave_from_dm (name_buf);
> +  if (realname)
> +    {
> +      free (name_buf);
> +      name_buf =3D realname;
> +    }
> +
>    device =3D get_basename (name_buf);
>    devnode =3D strip_trailing_digits (name_buf);
>    devicenode =3D strip_trailing_digits (device);
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001c7135061a3a6a49
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">2 problems:<div dir=3D"auto">* How does dm device ends up=
 on ofpathname? It should be handled by grub internal logic in most cases a=
nd not end up in of-specific paths</div><div dir=3D"auto">* Why not use exi=
sting devmapper functions already present in codebase?</div></div><br><div =
class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 6 juin =
2024, 14:40, Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com">avn=
ish@linux.ibm.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">This patch enables the device mapper discovery on ofpath.c. Curr=
ently,<br>
when we are dealing with a device like /dev/dm-* the ofpath returns null<br=
>
since there is no function implemented to handle this case.<br>
<br>
This patch implements a function that will look into /sys/block/dm-*<br>
devices and search recursively inside slaves directory to find the root<br>
disk.<br>
<br>
Signed-off-by: Diego Domingos &lt;<a href=3D"mailto:diegodo@br.ibm.com" tar=
get=3D"_blank" rel=3D"noreferrer">diegodo@br.ibm.com</a>&gt;<br>
Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com" t=
arget=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/linux/ofpath.c | 64 +++++++++++++++++++++++++++++++++=
++++++++-<br>
=C2=A01 file changed, 63 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.=
c<br>
index 0f5d54e9f2d..cc849d9c94c 100644<br>
--- a/grub-core/osdep/linux/ofpath.c<br>
+++ b/grub-core/osdep/linux/ofpath.c<br>
@@ -37,6 +37,7 @@<br>
=C2=A0#include &lt;fcntl.h&gt;<br>
=C2=A0#include &lt;errno.h&gt;<br>
=C2=A0#include &lt;ctype.h&gt;<br>
+#include &lt;dirent.h&gt;<br>
<br>
=C2=A0#ifdef __sparc__<br>
=C2=A0typedef enum<br>
@@ -755,13 +756,74 @@ strip_trailing_digits (const char *p)<br>
=C2=A0 =C2=A0return new;<br>
=C2=A0}<br>
<br>
+static char *<br>
+get_slave_from_dm (const char * device)<br>
+{<br>
+=C2=A0 char *curr_device, *tmp;<br>
+=C2=A0 char *directory;<br>
+=C2=A0 char *ret =3D NULL;<br>
+=C2=A0 directory =3D grub_strdup (device);<br>
+=C2=A0 tmp =3D get_basename (directory);<br>
+=C2=A0 curr_device =3D grub_strdup (tmp);<br>
+=C2=A0 *tmp =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 /* Recursively check for slaves devices so we can find the root dev=
ice */<br>
+=C2=A0 while ((curr_device[0] =3D=3D &#39;d&#39;) &amp;&amp; (curr_device[=
1] =3D=3D &#39;m&#39;) &amp;&amp; (curr_device[2] =3D=3D &#39;-&#39;))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 DIR *dp;<br>
+=C2=A0 =C2=A0 =C2=A0 struct dirent *ep;<br>
+=C2=A0 =C2=A0 =C2=A0 char* device_path;<br>
+=C2=A0 =C2=A0 =C2=A0 device_path =3D grub_xasprintf (&quot;/sys/block/%s/s=
laves&quot;, curr_device);<br>
+=C2=A0 =C2=A0 =C2=A0 dp =3D opendir (device_path);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (dp !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ep =3D readdir (dp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 while (ep !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* avoid some system dire=
ctories */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!strcmp(ep-&gt;d_name=
,&quot;.&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto next_dir;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!strcmp(ep-&gt;d_name=
,&quot;..&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto next_dir;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free (curr_device);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free (ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 curr_device =3D grub_strd=
up (ep-&gt;d_name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_xasprintf (&=
quot;%s%s&quot;, directory, curr_device);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 next_dir:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ep =3D readdir (dp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 closedir (dp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_warn (_(&quot;cannot open directory =
`%s&#39;&quot;), device_path);<br>
+=C2=A0 =C2=A0 =C2=A0 free (device_path);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 free (directory);<br>
+=C2=A0 free (curr_device);<br>
+<br>
+=C2=A0 return ret;<br>
+}<br>
+<br>
=C2=A0char *<br>
=C2=A0grub_util_devname_to_ofpath (const char *sys_devname)<br>
=C2=A0{<br>
-=C2=A0 char *name_buf, *device, *devnode, *devicenode, *ofpath;<br>
+=C2=A0 char *name_buf, *device, *devnode, *devicenode, *ofpath, *realname;=
<br>
<br>
=C2=A0 =C2=A0name_buf =3D xrealpath (sys_devname);<br>
<br>
+=C2=A0 realname =3D get_slave_from_dm (name_buf);<br>
+=C2=A0 if (realname)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 free (name_buf);<br>
+=C2=A0 =C2=A0 =C2=A0 name_buf =3D realname;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0device =3D get_basename (name_buf);<br>
=C2=A0 =C2=A0devnode =3D strip_trailing_digits (name_buf);<br>
=C2=A0 =C2=A0devicenode =3D strip_trailing_digits (device);<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001c7135061a3a6a49--


--===============0477787004596633856==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0477787004596633856==--

