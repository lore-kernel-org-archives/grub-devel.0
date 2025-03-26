Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDE12C36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 09:43:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txNIK-0007Lc-RW; Wed, 26 Mar 2025 05:43:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txNIJ-0007LR-N9
 for grub-devel@gnu.org; Wed, 26 Mar 2025 05:43:31 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txNIH-0004YS-EJ
 for grub-devel@gnu.org; Wed, 26 Mar 2025 05:43:31 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30bfed67e08so74345821fa.2
 for <grub-devel@gnu.org>; Wed, 26 Mar 2025 02:43:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742982205; x=1743587005; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=WkvrQoMrvjsHqzsqcjVC3gBmiVStangpBdsuc3yW3Gc=;
 b=Qrspe2mI4NDGYBd+Ccfk7YXxLHKrXxeYCV0bYd1nxl9jEAX2e4el+vvjc5SETS6TQp
 Yr0gsmQ3RzKwdk6yTS4sdbxN7u0u4BMd159ZhwcpkMw/CNmpRW1lUb/uQIwZ8szQ7MhZ
 +WzB+V+eXKCL4lSEOOfNmhNPpQvKf/7rBUgrdQ1VsnA84a+Cx+sfvbSg3SbOOHlDyqPr
 RK9VSIktLB2/sibFdKnOZBfSM6kNNxA/jlSyEvQ6n0H6XPONHwHb9/iLPvKS2D9Q+pc8
 d2S0v8N8UpVBJopYQ47beFRlwogGCSaoKEXPinxB2ikknWgz/bmPRzHDlf+d0CNVqkhp
 m9Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742982205; x=1743587005;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WkvrQoMrvjsHqzsqcjVC3gBmiVStangpBdsuc3yW3Gc=;
 b=ru/uTRPuwQPgG139ApP8Dj/cIlI0dUVzdfSpVYEWBOnB2/yym+I7BGRRrVMoO9QieZ
 oOGCAu9Nwu4dsWgEYVrdwsYC4Ku0UBLlsSGKvBzR/Pf29nWxleL01Jf5jQI1DgLR8iTa
 ZWfzahVE10cdCyu2yzGq3XbmHJ+q1VVDklB7RwFcPqEIa3yk5MfsdK8IjqvA7QEH4hxM
 WEszDCsotopqTs0dpShUZErPJsNyiDvENljYeAtlB8TXlTgPTZamtZr16SMyOR5m+HYe
 dolaGCY3YQw69FtjuidJQerrwwughSHe4EN5V27N0TCI/Qq8E/8VstLydAgbhGMt76b7
 x0FQ==
X-Gm-Message-State: AOJu0YxZXFDDfxLZ2OCZfzT1swYQYTWa0hnbUXHR0HjVSkLizpKjbRGM
 So1CRGl2w8N/Eo4rLirk+vnEvWTsi+wm6YjofUyWbHfpmToijO8XgVQKqG8DPdLlhIlUAA7FTf+
 FOeTp9OtorzigKA3TLKcccD9ziBc=
X-Gm-Gg: ASbGncsiSJbiH4SXCOpdxptoSxk7a6LqtPJkskZEEg0c+5vAeNZuH6g56V6gwhYHgsX
 AM0z932al0jFPAkIcj+6xbA4NJq9jLxJOlsMpW9o/MiDgcDcC1QAL2bzcf6rJ3Ji2HIu6Qo9woU
 +7Zd9DFR0gnb+12EvTtA3A5R9TkvM=
X-Google-Smtp-Source: AGHT+IHDOVuznawCzr5PpINXhNo/O/HXxhRJC+kCXiBc39phqQoKkGcKRfEQ+99fU+BPDRUhcQ3G3AqgTrvNva1pMNE=
X-Received: by 2002:a2e:be0d:0:b0:30c:d32:aba8 with SMTP id
 38308e7fff4ca-30d7e2ffef2mr70493031fa.30.1742982204579; Wed, 26 Mar 2025
 02:43:24 -0700 (PDT)
MIME-Version: 1.0
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
In-Reply-To: <20250325071516.1239583-4-alec.r.brown@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 26 Mar 2025 12:43:15 +0300
X-Gm-Features: AQ5f1JpznuLDErxP3CiYJhrvhdrHNdEF0EkRTuo4bpnTBRGb9_QpeFvvaprsqNc
Message-ID: <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============1206061910086252191=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1206061910086252191==
Content-Type: multipart/alternative; boundary="0000000000002768b206313babbc"

--0000000000002768b206313babbc
Content-Type: text/plain; charset="UTF-8"

>
>
>
> +#ifdef GRUB_MACHINE_EFI
> +#include <grub/efi/efi.h>
> +#include <grub/efi/disk.h>
> +#include <grub/efi/pe32.h>
> +#endif
> +
>
Can UKI work without EFI? I think of scenario of putting e.g. EFI disk into
coreboot or BIOS machine.

>  GRUB_MOD_LICENSE ("GPLv3+");
>
>  #define GRUB_BLS_CONFIG_PATH "/loader/entries/"
> +#define GRUB_UKI_CONFIG_PATH "/EFI/Linux"
> +
> +#define GRUB_BLS_CMD 1
> +#define GRUB_UKI_CMD 2
> +
> +static int cmd_type = 0;
>
Can we make this into an enum?

>
>
>
> +  if (pe->optional_header.magic != GRUB_PE32_NATIVE_MAGIC)
> +    {
> +      err = grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "non-native image
> not supported");
>
Maybe it's a bad kernel and not not implemented yet? Later indicates that
sick a config is valid, just not supported yet. Is it so?

> +
> +static char *
> +uki_read_osrel (char *content, grub_off_t *pos, char **key_ret, char
> **val_ret)
> +{
> +  char *line;
> +  char *value;
> +  grub_size_t linelen;
> +
> + skip:
> +  line = content + *pos;
> +  if (*line == '\0')
> +    return NULL;
> +
> +  linelen = 0;
> +  while (line[linelen] != '\0' && !grub_strchr ("\n\r", line[linelen]))
>
While I recognize the elegance of strchr, we don't use this trick in the
code and it makes it more difficult to read. Can you use 2 comparisons
instead?

> +    linelen++;
> +
> +  /* Move pos to the next line */
> +  *pos += linelen;
> +  if (content[*pos] != '\0')
> +    (*pos)++;
> +
> +  /* Skip empty line */
> +  if (linelen == 0)
> +    goto skip;
> +
> +  line[linelen] = '\0';
> +
> +  /* Remove leading white space */
> +  while (grub_strchr (" \t", *line))
>
Ditto

> +    {
> +      line++;
> +      linelen--;
> +    }
> +
> +  /* Remove trailing whitespace */
> +  while (linelen > 0 && grub_strchr ("=", line[linelen - 1]))
> +    linelen--;
>
Comment doesn't match what really happens here. Also strchr with single
character string makes no sense.

> +  line[linelen] = '\0';
> +
> +  if (*line == '#')
> +    goto skip;
> +
> +  /* Split key/value */
> +  value = line;
> +  while (*value != '\0' && !grub_strchr ("=", *value))
> +    value++;
>
Ditto

> +  if (*value == '\0')
> +    goto skip;
> +  *value = '\0';
> +  value++;
> +  while (*value != '\0' && grub_strchr ("=", *value))
> +    value++;
>
Ditto

>
> +  if (grub_mul (argc + 1, sizeof (char *), &size))
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_RANGE, N_("overflow detected creating
> argv list"));
>
Not worth translating. Generally the code which is only to guard against
malicious input is not worth translating

+      goto finish;
> +    }
> +  argv = grub_malloc (size);
> +  if (argv == NULL)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "failed to allocate argv list");
>
Grub_malloc already sets err no.

> +      goto finish;
> +    }
> +  argv[0] = title;
> +  argv[argc] = NULL;
> +
> +  src = grub_xasprintf ("insmod chain\n"
>
Why do you need insmod? Didn't automatic insmod work?

+                       "chainloader (%s)%s/%s%s%s\n",
> +                       entry->devid, entry->dirname,
> +                       entry->filename, options ? " " : "", options ?
> options : "");
>
Can we have a Linux variant for non-EFI?

>
>
>    /*
>     * If we aren't able to find BLS entries in the directory given by
> info->dirname,
>     * we can fallback to the default location "/boot/loader/entries/" and
> see if we
> -   * can find the files there.
> +   * can find the files there. If we can't find UKI entries, fallback to
> +   * "/boot/efi/EFI/Linux".
>     */
>
What's the purpose of fallback? It's not what user/script has requested. It
needs to be at very least disableable

>
>
> +       }
> +      else if (cmd_type == GRUB_UKI_CMD)
> +       {
> +#ifdef GRUB_MACHINE_EFI
> +         grub_efi_loaded_image_t *image;
> +         image = grub_efi_get_loaded_image (grub_efi_image_handle);
> +         devid = grub_efidisk_get_device_name (image->device_handle);
> +#endif
>
This uses grub image location. What about a scenario when booted from
external drive and I want to boot into install on primary disk?

>
> +static grub_err_t
> +grub_cmd_blscfg (grub_extcmd_context_t ctxt, int argc __attribute__
> ((unused)),
> +                char **args __attribute__ ((unused)))
> +{
> +  cmd_type = GRUB_BLS_CMD;
> +  return blsuki_cmd (ctxt);
>
Do we really need a static variable? Maybe a parameter is more appropriate?

--0000000000002768b206313babbc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br>
<br>
+#ifdef GRUB_MACHINE_EFI<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/disk.h&gt;<br>
+#include &lt;grub/efi/pe32.h&gt;<br>
+#endif<br>
+<br></blockquote></div></div><div dir=3D"auto">Can UKI work without EFI? I=
 think of scenario of putting e.g. EFI disk into coreboot or BIOS machine.=
=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
=C2=A0#define GRUB_BLS_CONFIG_PATH &quot;/loader/entries/&quot;<br>
+#define GRUB_UKI_CONFIG_PATH &quot;/EFI/Linux&quot;<br>
+<br>
+#define GRUB_BLS_CMD 1<br>
+#define GRUB_UKI_CMD 2<br>
+<br>
+static int cmd_type =3D 0;<br></blockquote></div></div><div dir=3D"auto">C=
an we make this into an enum?</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
<br>=C2=A0<br>=C2=A0=C2=A0<br>
+=C2=A0 if (pe-&gt;optional_header.magic !=3D GRUB_PE32_NATIVE_MAGIC)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, &qu=
ot;non-native image not supported&quot;);<br></blockquote></div></div><div =
dir=3D"auto">Maybe it&#39;s a bad kernel and not not implemented yet? Later=
 indicates that sick a config is valid, just not supported yet. Is it so?</=
div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
+<br>
+static char *<br>
+uki_read_osrel (char *content, grub_off_t *pos, char **key_ret, char **val=
_ret)<br>
+{<br>
+=C2=A0 char *line;<br>
+=C2=A0 char *value;<br>
+=C2=A0 grub_size_t linelen;<br>
+<br>
+ skip:<br>
+=C2=A0 line =3D content + *pos;<br>
+=C2=A0 if (*line =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 linelen =3D 0;<br>
+=C2=A0 while (line[linelen] !=3D &#39;\0&#39; &amp;&amp; !grub_strchr (&qu=
ot;\n\r&quot;, line[linelen]))<br></blockquote></div></div><div dir=3D"auto=
">While I recognize the elegance of strchr, we don&#39;t use this trick in =
the code and it makes it more difficult to read. Can you use 2 comparisons =
instead?</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
+=C2=A0 =C2=A0 linelen++;<br>
+<br>
+=C2=A0 /* Move pos to the next line */<br>
+=C2=A0 *pos +=3D linelen;<br>
+=C2=A0 if (content[*pos] !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 (*pos)++;<br>
+<br>
+=C2=A0 /* Skip empty line */<br>
+=C2=A0 if (linelen =3D=3D 0)<br>
+=C2=A0 =C2=A0 goto skip;<br>
+<br>
+=C2=A0 line[linelen] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 /* Remove leading white space */<br>
+=C2=A0 while (grub_strchr (&quot; \t&quot;, *line))<br></blockquote></div>=
</div><div dir=3D"auto">Ditto</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 line++;<br>
+=C2=A0 =C2=A0 =C2=A0 linelen--;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Remove trailing whitespace */<br>
+=C2=A0 while (linelen &gt; 0 &amp;&amp; grub_strchr (&quot;=3D&quot;, line=
[linelen - 1]))<br>
+=C2=A0 =C2=A0 linelen--;<br></blockquote></div></div><div dir=3D"auto">Com=
ment doesn&#39;t match what really happens here. Also strchr with single ch=
aracter string makes no sense.</div><div dir=3D"auto"><div class=3D"gmail_q=
uote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
+=C2=A0 line[linelen] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 if (*line =3D=3D &#39;#&#39;)<br>
+=C2=A0 =C2=A0 goto skip;<br>
+<br>
+=C2=A0 /* Split key/value */<br>
+=C2=A0 value =3D line;<br>
+=C2=A0 while (*value !=3D &#39;\0&#39; &amp;&amp; !grub_strchr (&quot;=3D&=
quot;, *value))<br>
+=C2=A0 =C2=A0 value++;<br></blockquote></div></div><div dir=3D"auto">Ditto=
</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
+=C2=A0 if (*value =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 goto skip;<br>
+=C2=A0 *value =3D &#39;\0&#39;;<br>
+=C2=A0 value++;<br>
+=C2=A0 while (*value !=3D &#39;\0&#39; &amp;&amp; grub_strchr (&quot;=3D&q=
uot;, *value))<br>
+=C2=A0 =C2=A0 value++;<br></blockquote></div></div><div dir=3D"auto">Ditto=
</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex"><br>
+=C2=A0 if (grub_mul (argc + 1, sizeof (char *), &amp;size))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_RANGE, N_(&quot;overflow =
detected creating argv list&quot;));<br></blockquote></div></div><div dir=
=3D"auto">Not worth translating. Generally the code which is only to guard =
against malicious input is not worth translating</div><div dir=3D"auto"><br=
></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
+=C2=A0 =C2=A0 =C2=A0 goto finish;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 argv =3D grub_malloc (size);<br>
+=C2=A0 if (argv =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;failed to a=
llocate argv list&quot;);<br></blockquote></div></div><div dir=3D"auto">Gru=
b_malloc already sets err no.</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 goto finish;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 argv[0] =3D title;<br>
+=C2=A0 argv[argc] =3D NULL;<br>
+<br>
+=C2=A0 src =3D grub_xasprintf (&quot;insmod chain\n&quot;<br></blockquote>=
</div></div><div dir=3D"auto">Why do you need insmod? Didn&#39;t automatic =
insmod work?=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;chainloader (%s)%s/%s%s%s\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0entry-&gt;devid, entry-&gt;dirname,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0entry-&gt;filename, options ? &quot; &quot; : &quot;&quot;, optio=
ns ? options : &quot;&quot;);<br></blockquote></div></div><div dir=3D"auto"=
>Can we have a Linux variant for non-EFI?</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><br>=C2=A0<br>
=C2=A0 =C2=A0/*<br>
=C2=A0 =C2=A0 * If we aren&#39;t able to find BLS entries in the directory =
given by info-&gt;dirname,<br>
=C2=A0 =C2=A0 * we can fallback to the default location &quot;/boot/loader/=
entries/&quot; and see if we<br>
-=C2=A0 =C2=A0* can find the files there.<br>
+=C2=A0 =C2=A0* can find the files there. If we can&#39;t find UKI entries,=
 fallback to<br>
+=C2=A0 =C2=A0* &quot;/boot/efi/EFI/Linux&quot;.<br>
=C2=A0 =C2=A0 */<br></blockquote></div></div><div dir=3D"auto">What&#39;s t=
he purpose of fallback? It&#39;s not what user/script has requested. It nee=
ds to be at very least disableable</div><div dir=3D"auto"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">=C2=A0<br><br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (cmd_type =3D=3D GRUB_UKI_CMD)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_loaded_image_t *image;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D grub_efi_get_loaded_image (gru=
b_efi_image_handle);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0devid =3D grub_efidisk_get_device_name (=
image-&gt;device_handle);<br>
+#endif<br></blockquote></div></div><div dir=3D"auto">This uses grub image =
location. What about a scenario when booted from external drive and I want =
to boot into install on primary disk?</div><div dir=3D"auto"><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><br>
+static grub_err_t<br>
+grub_cmd_blscfg (grub_extcmd_context_t ctxt, int argc __attribute__ ((unus=
ed)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char **args __attr=
ibute__ ((unused)))<br>
+{<br>
+=C2=A0 cmd_type =3D GRUB_BLS_CMD;<br>
+=C2=A0 return blsuki_cmd (ctxt);<br></blockquote></div></div><div dir=3D"a=
uto">Do we really need a static variable? Maybe a parameter is more appropr=
iate?</div></div>

--0000000000002768b206313babbc--


--===============1206061910086252191==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1206061910086252191==--

