Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A325C3ABC0
	for <grub-devel@archiver.kernel.org>; Thu,  8 May 2025 14:29:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uD2Ey-0005CV-R2; Thu, 08 May 2025 10:28:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uD2Ex-0005Bv-04
 for grub-devel@gnu.org; Thu, 08 May 2025 10:28:47 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uD2Et-00037V-SA
 for grub-devel@gnu.org; Thu, 08 May 2025 10:28:46 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30effbfaf61so13333391fa.0
 for <grub-devel@gnu.org>; Thu, 08 May 2025 07:28:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746714519; x=1747319319; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SUumWObpsX3sdgDAtcjvI90BOshko9DnGwFu7uHv+3Q=;
 b=hQmSwNcJ19JokHnkkrwU6hBh1xx1RarF06D8EyfcmI7TgnDgB5ml0WbOfjy+JWy+se
 fMFUgfVm7ahnSmljadOxKSAbNVYbxmDC+eCy3MinNkW89rdtwX8zxI6KZW5+P2Lbslpl
 ShxxDfHzHLBrTzwh8KblE+1ZcDmlyHQcAQvh/hVkRYYgOuGFDgx5pt5Jf1vUUf6mMq4j
 okTXceE2iN84zfWxjZrSQjsgIGjAPe2v4ADO3jg9cr1ESO8EAdqu4Sq7M++dSq7wIj1z
 PRGsDIqABO+ng6rAQEtIU53O+ofmVv31X2Y68ysVVed9m28luo1PheVP7pklGBP+XVbN
 4N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746714519; x=1747319319;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=SUumWObpsX3sdgDAtcjvI90BOshko9DnGwFu7uHv+3Q=;
 b=g3f2rR0m9kQtLvIP8qrq9M+isfppYphymN2fMTwwDVlhXJwXEeQCUlpxVE2Dcja3dH
 YZRGLJ3fwQNZ4avriU6neb+4DAat1a12xF94dJJzc2T3MI3GZGFNi1Ih/LNek4C7YCtF
 edlJWR9MLtMICyoMajWFeY4kSQl4LuIn4S71e6Kb7Xgx6v7lyEycd4HLafasnUeM7MYs
 22mx8YqcDYWe3ASQ8V1rtqW+zSG80w3EmPmBeyZhOtcvFnwPCXnNQ5MuGNH+LsLhgQx4
 x1bMwdaZHOpJlGsEDlpZfl8X6QNMNRm1uKEp8xRWl8DtSHdBJ7nB+xJycOZlt9Bb+ONe
 /kZw==
X-Gm-Message-State: AOJu0Ywaj+3wIE5fB+MdsTOtc+pY/78PYVyH+BxkAiwdrYf42k91PmvM
 +BgnMqOxiXVcjuGwSYHpVR9fAHoiiqgVVQx9IgBbOl5Ye9VVCcUcxxrEH4rYsHQArCgD0nWCMJN
 lGqE4DQtnQ1XHwqfmw8tkxEDRed8UQRB5sVM=
X-Gm-Gg: ASbGncv5kHU2XyT2pTOPM3kCQuXaX92YHjhd5L0HI3KAQCv9cUMDGi21mj8uXmWWdoH
 NUqHjS2F9UoNglW8tFyqiY/k06XxuATdR7zAQkHxLvSxm8a797qebzQ+JmKIcb78W1ASdGSd/BO
 s1MLjD3Q42zs/OVgd0pR9ghQ==
X-Google-Smtp-Source: AGHT+IFCrkgXPAlf/MCTWsitmfbZpsW0rXsHlSn9LQbpkK4UmQISpzXfmwAXDSQfHc1qua7SgF5ydCu33hOtFxrqaZs=
X-Received: by 2002:a05:651c:2112:b0:30b:aaca:9b2e with SMTP id
 38308e7fff4ca-326b6c022edmr15675481fa.0.1746714519085; Thu, 08 May 2025
 07:28:39 -0700 (PDT)
MIME-Version: 1.0
References: <20250508124748.574221-1-irush@cs.huji.ac.il>
In-Reply-To: <20250508124748.574221-1-irush@cs.huji.ac.il>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 8 May 2025 17:28:27 +0300
X-Gm-Features: ATxdqUGYC0P1hYSVQ_rAFAej0-OMexFdv5V0VRqNCDUQhEaOiSdWftOZkU5pgd0
Message-ID: <CAEaD8JOW58yY_DbegmCgKmGvGvE5YpAw0pm=OFOfdoyDmrxH-w@mail.gmail.com>
Subject: Re: [PATCH] testpci: initial module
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
Content-Type: multipart/mixed; boundary="===============0426961188174115158=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0426961188174115158==
Content-Type: multipart/alternative; boundary="0000000000006f27820634a0aa8b"

--0000000000006f27820634a0aa8b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 8 mai 2025, 15:49, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit :

> Initial testpci module and command used to query if PCI devices are
> present.
>
> ---
>  docs/grub.texi               |   8 ++
>  grub-core/Makefile.core.def  |   7 ++
>  grub-core/commands/testpci.c | 167 +++++++++++++++++++++++++++++++++++
>  3 files changed, 182 insertions(+)
>  create mode 100644 grub-core/commands/testpci.c
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 2b3d536d3..296c60b72 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4139,6 +4139,7 @@ Modules can be loaded via the @command{insmod}
> (@pxref{insmod}) command.
>  * test_module::
>  * test_blockarg_module::
>  * testload_module::
> +* testpci_module::
>  * testspeed_module::
>  * tftp_module::
>  * tga_module::
> @@ -5728,6 +5729,12 @@ argument function in GRUB internal functions via a
> test command
>  This module is intended for performing a functional test of some file
> reading /
>  seeking functions in GRUB internals via a test command @command{testload=
}.
>
> +@node testpci_module
> +@section testpci
> +This module provides support for the @command{testpci} command. This
> +command can be used to test if specific PCI / PCIe devices are found on
> +the system.
> +
>
This needs more details. How to use it, format of the arguments and format
of the file. Is possible to know it from reading the code but this
shouldn't be a requirement.

>
> +#include <grub/dl.h>
> +#include <grub/extcmd.h>
> +#include <grub/mm.h>
> +#include <grub/file.h>
> +#include <grub/normal.h>
>
What requires normal.h? Just curious

> +static const struct grub_arg_option options[] =3D {
> +  {"file", 0, 0, "read device list from file", "FILE", ARG_TYPE_STRING},
>
You can also add a short option.

> +struct grub_testpci_devlist {
> +  char** devices;
> +  int n_devices;
> +  int s_devices;
>
What is s_devices? Maybe a more descriptive name? From reading code I see
that it's the number of allocated devices. Maybe name it allocated_devices?

> +  bool found;
> +};
> +
> +static int
> +grub_testpci_iter (grub_pci_device_t dev  __attribute__ ((unused)),
> +                   grub_pci_id_t pciid,
> +                   void *data) {
> +
> +  struct grub_testpci_devlist* devlist =3D (struct
> grub_testpci_devlist*)data;
> +
> +  char* device =3D grub_xasprintf ("%04x:%04x", pciid & 0xFFFF, pciid >>
> 16);
>
You forgot to check that allocation succeeded. The easiest way around it is
to allocate it on stack and use snprintf. 10 bytes should be enough

> +
> +static void
> +testpci_add_device_to_list(struct grub_testpci_devlist* devlist,
> +                           char* device)
> +{
> +  if (devlist->n_devices =3D=3D devlist->s_devices) {
> +    devlist->s_devices *=3D 2;
> +    devlist->devices =3D grub_realloc(devlist->devices,
> +                                    devlist->s_devices * sizeof(char*));
> +    if (!(devlist->devices)) {
>
Memory leak if I remember realloc semantics correctly.

> +      return;
> +    }
> +  }
> +  devlist->devices[devlist->n_devices++] =3D grub_strdup(device);
>
You forgot the check for the error.

> +}
> +
> +static grub_err_t
> +grub_cmd_testpci (grub_extcmd_context_t ctxt,
> +                  int argc, char **args)
> +{
> +
> +  struct grub_testpci_devlist devlist;
> +
> +  devlist.found =3D false;
> +  devlist.n_devices =3D 0;
> +  devlist.s_devices =3D argc + (ctxt->state[0].set ? 5 : 0);
> +  devlist.devices =3D grub_malloc(devlist.s_devices * sizeof(char*));
> +  if (!(devlist.devices)) {
> +    return GRUB_ERR_OUT_OF_MEMORY;
>
return grub_errno;

> +  }
> +
> +  for (int i =3D 0; i < argc; i++) {
> +    testpci_add_device_to_list(&devlist, args[i]);
> +    if (!(devlist.devices)) {
> +      return GRUB_ERR_OUT_OF_MEMORY;
>
Ditto

> +    }
> +  }
> +
> +  /* device list from file */
> +  if (ctxt->state[0].set) {
> +
> +    grub_file_t listfile =3D grub_file_open(ctxt->state[0].arg,
> GRUB_FILE_TYPE_NONE);
>
File type is wrong

> +    if (listfile) {
>
You need to pass on the error if the file fails to open. Not just do
without it

> +
> +      char *buf =3D NULL;
> +      while (grub_free (buf), (buf =3D grub_file_getline (listfile))) {
> +
> +        /* remove comments */
> +        char *p =3D grub_strchr(buf, '#');
> +        if (p) {
> +          *p =3D '\0';
> +        }
> +
> +        /* remove suffix spaces */
> +        p =3D buf + grub_strlen(buf) - 1;
> +        while (p >=3D buf && *p && grub_isspace(*p)) {
> +          *p-- =3D '\0';
> +        }
> +
> +        /* remove prefix spaces */
> +        p =3D buf;
> +        while (*p && grub_isspace(*p)) {
> +          p++;
> +        }
> +
> +        /* ignore empty */
> +        if (*p =3D=3D '\0')
> +          continue;
> +
> +        testpci_add_device_to_list(&devlist, p);
> +        if (!(devlist.devices)) {
> +          return GRUB_ERR_OUT_OF_MEMORY;
>
Ditto

> +        }
> +
> +      }
> +
> +      grub_file_close (listfile);
> +    }
> +  }
> +
> +  for (int d =3D 0 ; d < devlist.n_devices; d++) {
> +    if (grub_strlen(devlist.devices[d]) !=3D 9 || devlist.devices[d][4] =
!=3D
> ':') {
> +      grub_printf("bad input device (%d) \"%s\", expected xxxx:xxxx\n",
> d, devlist.devices[d]);
>
Return an error.

> +    }
> +  }
> +
> +  grub_pci_iterate (grub_testpci_iter, (void*)&devlist);
> +
> +  for (int i =3D 0; i < devlist.n_devices; i++) {
> +    grub_free(devlist.devices[i]);
> +  }
> +  grub_free(devlist.devices);
> +  return devlist.found ? GRUB_ERR_NONE : GRUB_ERR_TEST_FAILURE;
>
You need to call grub_error here

> +}
> +
> +static grub_extcmd_t cmd;
> +
> +GRUB_MOD_INIT(testpci)
> +{
> +  cmd =3D grub_register_extcmd ("testpci", grub_cmd_testpci, 0,
> +                              "[<devid> [...]] [--file <filename>]",
> +                              N_("Check if any of the PCI devices
> exist."), options);
> +}
> +
> +GRUB_MOD_FINI(testpci)
> +{
> +  grub_unregister_extcmd (cmd);
> +}
> --
> 2.39.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
Regards
Vladimir 'phcoder' Serbinenko

--0000000000006f27820634a0aa8b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote"><div d=
ir=3D"ltr" class=3D"gmail_attr">Le jeu. 8 mai 2025, 15:49, Yair Yarom &lt;<=
a href=3D"mailto:irush@cs.huji.ac.il" target=3D"_blank" rel=3D"noreferrer">=
irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Initial testpci module and command used to query if PCI devic=
es are<br>
present.<br>
<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 =C2=A08 ++<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A07 ++<br>
=C2=A0grub-core/commands/testpci.c | 167 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A03 files changed, 182 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/testpci.c<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 2b3d536d3..296c60b72 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -4139,6 +4139,7 @@ Modules can be loaded via the @command{insmod} (@pxre=
f{insmod}) command.<br>
=C2=A0* test_module::<br>
=C2=A0* test_blockarg_module::<br>
=C2=A0* testload_module::<br>
+* testpci_module::<br>
=C2=A0* testspeed_module::<br>
=C2=A0* tftp_module::<br>
=C2=A0* tga_module::<br>
@@ -5728,6 +5729,12 @@ argument function in GRUB internal functions via a t=
est command<br>
=C2=A0This module is intended for performing a functional test of some file=
 reading /<br>
=C2=A0seeking functions in GRUB internals via a test command @command{testl=
oad}.<br>
<br>
+@node testpci_module<br>
+@section testpci<br>
+This module provides support for the @command{testpci} command. This<br>
+command can be used to test if specific PCI / PCIe devices are found on<br=
>
+the system.<br>
+<br></blockquote></div></div><div dir=3D"auto">This needs more details. Ho=
w to use it, format of the arguments and format of the file. Is possible to=
 know it from reading the code but this shouldn&#39;t be a requirement.</di=
v><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x"><br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/file.h&gt;<br>
+#include &lt;grub/normal.h&gt;<br></blockquote></div></div><div dir=3D"aut=
o">What requires normal.h? Just curious=C2=A0</div><div dir=3D"auto"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+static const struct grub_arg_option options[] =3D {<br>
+=C2=A0 {&quot;file&quot;, 0, 0, &quot;read device list from file&quot;, &q=
uot;FILE&quot;, ARG_TYPE_STRING},<br></blockquote></div></div><div dir=3D"a=
uto">You can also add a short option.</div><div dir=3D"auto"><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
+struct grub_testpci_devlist {<br>
+=C2=A0 char** devices;<br>
+=C2=A0 int n_devices;<br>
+=C2=A0 int s_devices;<br></blockquote></div></div><div dir=3D"auto">What i=
s s_devices? Maybe a more descriptive name? From reading code I see that it=
&#39;s the number of allocated devices. Maybe name it allocated_devices?</d=
iv><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">
+=C2=A0 bool found;<br>
+};<br>
+<br>
+static int<br>
+grub_testpci_iter (grub_pci_device_t dev=C2=A0 __attribute__ ((unused)),<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
pci_id_t pciid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void =
*data) {<br>
+<br>
+=C2=A0 struct grub_testpci_devlist* devlist =3D (struct grub_testpci_devli=
st*)data;<br>
+<br>
+=C2=A0 char* device =3D grub_xasprintf (&quot;%04x:%04x&quot;, pciid &amp;=
 0xFFFF, pciid &gt;&gt; 16);<br></blockquote></div></div><div dir=3D"auto">=
You forgot to check that allocation succeeded. The easiest way around it is=
 to allocate it on stack and use snprintf. 10 bytes should be enough</div><=
div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
+static void<br>
+testpci_add_device_to_list(struct grub_testpci_devlist* devlist,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char* device)<br>
+{<br>
+=C2=A0 if (devlist-&gt;n_devices =3D=3D devlist-&gt;s_devices) {<br>
+=C2=A0 =C2=A0 devlist-&gt;s_devices *=3D 2;<br>
+=C2=A0 =C2=A0 devlist-&gt;devices =3D grub_realloc(devlist-&gt;devices,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 devlist-&gt;s_devices =
* sizeof(char*));<br>
+=C2=A0 =C2=A0 if (!(devlist-&gt;devices)) {<br></blockquote></div></div><d=
iv dir=3D"auto">Memory leak if I remember realloc semantics correctly.</div=
><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">
+=C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+=C2=A0 devlist-&gt;devices[devlist-&gt;n_devices++] =3D grub_strdup(device=
);<br></blockquote></div></div><div dir=3D"auto">You forgot the check for t=
he error.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_testpci (grub_extcmd_context_t ctxt,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, c=
har **args)<br>
+{<br>
+<br>
+=C2=A0 struct grub_testpci_devlist devlist;<br>
+<br>
+=C2=A0 devlist.found =3D false;<br>
+=C2=A0 devlist.n_devices =3D 0;<br>
+=C2=A0 devlist.s_devices =3D argc + (ctxt-&gt;state[0].set ? 5 : 0);<br>
+=C2=A0 devlist.devices =3D grub_malloc(devlist.s_devices * sizeof(char*));=
<br>
+=C2=A0 if (!(devlist.devices)) {<br>
+=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br></blockquote></div></div><=
div dir=3D"auto">return grub_errno;</div><div dir=3D"auto"><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 }<br>
+<br>
+=C2=A0 for (int i =3D 0; i &lt; argc; i++) {<br>
+=C2=A0 =C2=A0 testpci_add_device_to_list(&amp;devlist, args[i]);<br>
+=C2=A0 =C2=A0 if (!(devlist.devices)) {<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br></blockquote></div>=
</div><div dir=3D"auto">Ditto</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* device list from file */<br>
+=C2=A0 if (ctxt-&gt;state[0].set) {<br>
+<br>
+=C2=A0 =C2=A0 grub_file_t listfile =3D grub_file_open(ctxt-&gt;state[0].ar=
g, GRUB_FILE_TYPE_NONE);<br></blockquote></div></div><div dir=3D"auto">File=
 type is wrong</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
+=C2=A0 =C2=A0 if (listfile) {<br></blockquote></div></div><div dir=3D"auto=
">You need to pass on the error if the file fails to open. Not just do with=
out it</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
+<br>
+=C2=A0 =C2=A0 =C2=A0 char *buf =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 while (grub_free (buf), (buf =3D grub_file_getline (l=
istfile))) {<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* remove comments */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 char *p =3D grub_strchr(buf, &#39;#&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *p =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* remove suffix spaces */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D buf + grub_strlen(buf) - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (p &gt;=3D buf &amp;&amp; *p &amp;&amp; =
grub_isspace(*p)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *p-- =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* remove prefix spaces */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D buf;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (*p &amp;&amp; grub_isspace(*p)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* ignore empty */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*p =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 testpci_add_device_to_list(&amp;devlist, p);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!(devlist.devices)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br></blo=
ckquote></div></div><div dir=3D"auto">Ditto</div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_file_close (listfile);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 for (int d =3D 0 ; d &lt; devlist.n_devices; d++) {<br>
+=C2=A0 =C2=A0 if (grub_strlen(devlist.devices[d]) !=3D 9 || devlist.device=
s[d][4] !=3D &#39;:&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;bad input device (%d) \&quot;%s\&qu=
ot;, expected xxxx:xxxx\n&quot;, d, devlist.devices[d]);<br></blockquote></=
div></div><div dir=3D"auto">Return an error.</div><div dir=3D"auto"><div cl=
ass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 grub_pci_iterate (grub_testpci_iter, (void*)&amp;devlist);<br>
+<br>
+=C2=A0 for (int i =3D 0; i &lt; devlist.n_devices; i++) {<br>
+=C2=A0 =C2=A0 grub_free(devlist.devices[i]);<br>
+=C2=A0 }<br>
+=C2=A0 grub_free(devlist.devices);<br>
+=C2=A0 return devlist.found ? GRUB_ERR_NONE : GRUB_ERR_TEST_FAILURE;<br></=
blockquote></div></div><div dir=3D"auto">You need to call grub_error here</=
div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
+}<br>
+<br>
+static grub_extcmd_t cmd;<br>
+<br>
+GRUB_MOD_INIT(testpci)<br>
+{<br>
+=C2=A0 cmd =3D grub_register_extcmd (&quot;testpci&quot;, grub_cmd_testpci=
, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;[&lt;devid&gt; [...]] [--file &lt;fil=
ename&gt;]&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Check if any of the PCI devices ex=
ist.&quot;), options);<br>
+}<br>
+<br>
+GRUB_MOD_FINI(testpci)<br>
+{<br>
+=C2=A0 grub_unregister_extcmd (cmd);<br>
+}<br>
-- <br>
2.39.5<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div><div data-smartmail=3D"gmail_signature">Regards<br=
>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div>

--0000000000006f27820634a0aa8b--


--===============0426961188174115158==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0426961188174115158==--

