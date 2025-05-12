Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3ABAC3ABCD
	for <grub-devel@archiver.kernel.org>; Mon, 12 May 2025 12:43:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uESUS-0002YW-BD; Mon, 12 May 2025 08:42:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uESUQ-0002YA-Ku
 for grub-devel@gnu.org; Mon, 12 May 2025 08:42:38 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uESUL-0004VF-9l
 for grub-devel@gnu.org; Mon, 12 May 2025 08:42:38 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-30bfe0d2b6dso41370741fa.3
 for <grub-devel@gnu.org>; Mon, 12 May 2025 05:42:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747053750; x=1747658550; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1tL74TjR1S+xoRPZKc28QodJNQ6pOok/fKod5iUb6t8=;
 b=ZaUxy8Fz+P7RnX6x3MOTRM1Id02BcTjwsrwtWIlOTv9exI/lTfIIIdLdB7khaaJc8f
 I+FrkMeZ9h/eDzvwLxj87CncSRBzEgVDuk9pCb3OlmlNwip66+DSPTcOIitsITdQiW4W
 LDZLx182HLnXBOa3Nn+1eF+MKdAkBmEqm7P8WPy/PuvLdcN5W3ncd6zbREF0swyojRER
 w0AcMXctr5W3VduoNuKfRkrDrfTteMAEjKVAlHdodQ95LzKxhmxUxYEfaOFihuzeeGzz
 hshIqqcoDkpAwx6Ho6hQSbnckV0lpQEZZuZTxCEx6X7DtouUDI+BAmzjtwnQHcC/vAWk
 WVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747053750; x=1747658550;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1tL74TjR1S+xoRPZKc28QodJNQ6pOok/fKod5iUb6t8=;
 b=D/3JOnMbgGTkvnNlTPHiHro9lrvinjA4tCzjaMVWxBZkylJM67JEhynOyjNAaQekUu
 KhAZgneWlo7nv/YJ6sQvYZZcn0CYVdOdHeY5YV3iEGCQZLF2NpsiZrALiERgn66co2FU
 eDzacLUH+BnbdRHVOosXXCXP/FwaDxmhvua5icpJXF9IK323LR4/f2f6onnMwNgCDTyI
 PoTkTy21FrXbx3qua9BDlBLGVm4VWXrXRNBC0rHcQmWNZqXz9wUXkxtlsFOXcWeM2VJl
 nlN550ETVy2OIgPwQguI6UGSR12ucanxlQxjaxiUh83G9+pk8klwJk+uYsKVJl40+X5h
 +gVQ==
X-Gm-Message-State: AOJu0Ywt1yKZwvA+rgc0BPIbkLsAtNUfXEoNUXKly+rGb/3DgarnngpE
 5UMewbxZmByBCg1mbHU3scAoQv2UvOpllGIxr7f/EBn/xN9GdntcryJeS30I70/3jFsn7aJRpyn
 1zpnx0NFGlgdexYnas3KTR601Gt+uBVE0
X-Gm-Gg: ASbGncuNLMNoSWSiiqYzkQgkSXeLKWze3nXsAq+nyJDbbpDfBAV+50zP1fv9iJ4glHi
 uQ4qtEcbkkE/MYTP/3lFcxsxsE+p7VJuXDqqhxSq2nM4BC+NJsBeKTi9boPwn1qqEMkfEUOoTRX
 Zi3BoPUj3nGnNDjMmJ2mi9RyLLQ0Gcm4AkoB2Ju4lpW+uY
X-Google-Smtp-Source: AGHT+IGlON6kB1bqvN8kz0vcUeC6HGLcZ4M7xBQDFxgOQKYpfU57cNJBbJwKUzMfYdLUFeA+KNZYvy/kWmAP1hdKJow=
X-Received: by 2002:a05:651c:a11:b0:30c:1fc4:418e with SMTP id
 38308e7fff4ca-326c4624f92mr48917631fa.26.1747053750075; Mon, 12 May 2025
 05:42:30 -0700 (PDT)
MIME-Version: 1.0
References: <20250512115345.2029311-1-irush@cs.huji.ac.il>
In-Reply-To: <20250512115345.2029311-1-irush@cs.huji.ac.il>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 12 May 2025 15:42:20 +0300
X-Gm-Features: AX0GCFsAPbpnOfrljDyIiOcRBESeiRg1HW7VTXAUWlJvPWe4cbqNQVmQNa0JDEE
Message-ID: <CAEaD8JNtGeqUQC7-YtoAW51nWFhK1u_TM59_JuNSLSZnXh69mg@mail.gmail.com>
Subject: Re: [PATCH v2] testpci: initial module
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============4782147108866819673=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4782147108866819673==
Content-Type: multipart/alternative; boundary="0000000000002d46c60634efa66a"

--0000000000002d46c60634efa66a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good
Reviewed-by: Vladimir Serbinenko phcoder@gmail.com

Regards
Vladimir 'phcoder' Serbinenko

Le lun. 12 mai 2025, 14:55, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit :

> Initial testpci module and command used to query if PCI devices are
> present.
>
> ---
>  docs/grub.texi               |  39 +++++++
>  grub-core/Makefile.core.def  |   7 ++
>  grub-core/commands/testpci.c | 194 +++++++++++++++++++++++++++++++++++
>  grub-core/kern/efi/sb.c      |   1 +
>  include/grub/file.h          |   2 +
>  5 files changed, 243 insertions(+)
>  create mode 100644 grub-core/commands/testpci.c
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 2b3d536d3..a5712012e 100644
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
>  @node testspeed_module
>  @section testspeed
>  This module provides support for the @command{testspeed} command to test
> and
> @@ -8052,6 +8059,38 @@ either @var{expression1} or @var{expression2} is
> true
>  @end table
>  @end deffn
>
> +@node testpci
> +@subsection testpci
> +
> +@deffn Command testpci [@option{--file} device.lst] [@var{device} [...]]
> +Test if a PCI device is present.
> +
> +Gets a device list to check from command line arguments, and/or from the
> +@var{device.lst} file.
> +
> +If any of the devices in the list are present on the machine - the
> +command exits with zero status.
> +
> +If the list is empty; Or non of the devices in the list are present; Or
> +any error occurred (bad device format, missing file, memory, etc.) - a
> +non-zero exit code is returned.
> +
> +Each @var{device} should be in the format @code{xxxx:yyyy}, where
> +@code{xxxx} is the vendor id, and @code{yyyy} is the device id. All
> +lower case as appear in the output of the @command{lspci} command.
> +
> +If @var{device.lst} file is given, each line should contain a single
> +@var{device}. Space padding, comments starting with #, and empty lines
> +are ignored.
> +
> +For example:
> +@example
> +if testpci --file $prefix/device.lst 10de:233b 1002:74a5; then
> +   set somevar=3Dsomevalue
> +fi
> +@end example
> +@end deffn
> +
>  @node tpm2_key_protector_init
>  @subsection tpm2_key_protector_init
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index f70e02e69..f18d2304d 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1032,6 +1032,13 @@ module =3D {
>    enable =3D pci;
>  };
>
> +module =3D {
> +  name =3D testpci;
> +  common =3D commands/testpci.c;
> +
> +  enable =3D pci;
> +};
> +
>  module =3D {
>    name =3D memrw;
>    common =3D commands/memrw.c;
> diff --git a/grub-core/commands/testpci.c b/grub-core/commands/testpci.c
> new file mode 100644
> index 000000000..8af2a57a2
> --- /dev/null
> +++ b/grub-core/commands/testpci.c
> @@ -0,0 +1,194 @@
> +/* testpci.c - Test if PCI exists by ID.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2025  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/dl.h>
> +#include <grub/extcmd.h>
> +#include <grub/mm.h>
> +#include <grub/file.h>
> +#include <grub/normal.h>
> +#include <grub/pci.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static const struct grub_arg_option options[] =3D {
> +  {"file", 'f', 0, "read device list from file", "FILE", ARG_TYPE_STRING=
},
> +  {0, 0, 0, 0, 0, 0}
> +};
> +
> +struct grub_testpci_devlist {
> +  /* devices list */
> +  char** devices;
> +
> +  /* size of devices list */
> +  int devices_size;
> +
> +  /* number of allocated devices in the list <=3D devices_size */
> +  int n_devices;
> +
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
> +  char device[10];
> +
> +  grub_snprintf(device, sizeof(device),
> +                "%04x:%04x", pciid & 0xFFFF, pciid >> 16);
> +  for (int i =3D 0; i < devlist->n_devices; i++) {
> +    if (grub_strcasecmp(device, devlist->devices[i]) =3D=3D 0) {
> +      devlist->found =3D true;
> +      return 1;
> +    }
> +  }
> +
> +  return 0;
> +}
> +
> +static void
> +testpci_clear_device_list(struct grub_testpci_devlist* devlist)
> +{
> +  for (int i =3D 0; i < devlist->n_devices; i++) {
> +    grub_free(devlist->devices[i]);
> +  }
> +  grub_free(devlist->devices);
> +  devlist->n_devices =3D 0;
> +  devlist->devices_size =3D 0;
> +}
> +
> +static grub_err_t
> +testpci_add_device_to_list(struct grub_testpci_devlist* devlist,
> +                           char* device)
> +{
> +  if (devlist->n_devices =3D=3D devlist->devices_size) {
> +    devlist->devices_size *=3D 2;
> +    char** tmp =3D grub_realloc(devlist->devices,
> +                              devlist->devices_size * sizeof(char*));
> +    if (!tmp) {
> +      return grub_errno;
> +    }
> +    devlist->devices =3D tmp;
> +  }
> +  char* tmp =3D grub_strdup(device);
> +  if (!tmp) {
> +    return grub_errno;
> +  }
> +  devlist->devices[devlist->n_devices++] =3D tmp;
> +  return GRUB_ERR_NONE;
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
> +  devlist.devices_size =3D argc + (ctxt->state[0].set ? 5 : 0);
> +  devlist.devices =3D grub_malloc(devlist.devices_size * sizeof(char*));
> +  if (!(devlist.devices)) {
> +    return grub_errno;
> +  }
> +
> +  for (int i =3D 0; i < argc; i++) {
> +    grub_err_t err =3D testpci_add_device_to_list(&devlist, args[i]);
> +    if (err) {
> +      testpci_clear_device_list(&devlist);
> +      return err;
> +    }
> +  }
> +
> +  /* device list from file */
> +  if (ctxt->state[0].set) {
> +
> +    grub_file_t listfile =3D grub_file_open(ctxt->state[0].arg,
> GRUB_FILE_TYPE_DEVICE_LIST);
> +    if (listfile) {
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
> +        grub_err_t err =3D testpci_add_device_to_list(&devlist, p);
> +        if (err) {
> +          testpci_clear_device_list(&devlist);
> +          return err;
> +        }
> +      }
> +
> +      grub_file_close (listfile);
> +    } else {
> +      return grub_errno;
> +    }
> +  }
> +
> +  for (int d =3D 0 ; d < devlist.n_devices; d++) {
> +    if (grub_strlen(devlist.devices[d]) !=3D 9 || devlist.devices[d][4] =
!=3D
> ':') {
> +      grub_printf("invalid device (%d) \"%s\", expected xxxx:xxxx\n", d,
> devlist.devices[d]);
> +      testpci_clear_device_list(&devlist);
> +      return grub_error(GRUB_ERR_BAD_ARGUMENT, "invalid device");
> +    }
> +  }
> +
> +  grub_pci_iterate (grub_testpci_iter, (void*)&devlist);
> +
> +  testpci_clear_device_list(&devlist);
> +
> +  return devlist.found ?
> +    GRUB_ERR_NONE : grub_error(GRUB_ERR_TEST_FAILURE, "device not found"=
);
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
> diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> index 8d3e41360..0c7f45ec5 100644
> --- a/grub-core/kern/efi/sb.c
> +++ b/grub-core/kern/efi/sb.c
> @@ -168,6 +168,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__
> ((unused)),
>      case GRUB_FILE_TYPE_THEME:
>      case GRUB_FILE_TYPE_GETTEXT_CATALOG:
>      case GRUB_FILE_TYPE_FS_SEARCH:
> +    case GRUB_FILE_TYPE_DEVICE_LIST:
>      case GRUB_FILE_TYPE_LOADENV:
>      case GRUB_FILE_TYPE_SAVEENV:
>      case GRUB_FILE_TYPE_VERIFY_SIGNATURE:
> diff --git a/include/grub/file.h b/include/grub/file.h
> index a5bf3a792..80ebaba90 100644
> --- a/include/grub/file.h
> +++ b/include/grub/file.h
> @@ -126,6 +126,8 @@ enum grub_file_type
>      GRUB_FILE_TYPE_FS_SEARCH,
>      GRUB_FILE_TYPE_AUDIO,
>      GRUB_FILE_TYPE_VBE_DUMP,
> +    /* device list for testpci command */
> +    GRUB_FILE_TYPE_DEVICE_LIST,
>
>      GRUB_FILE_TYPE_LOADENV,
>      GRUB_FILE_TYPE_SAVEENV,
> --
> 2.39.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000002d46c60634efa66a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Looks good</div><div dir=3D"auto">Reviewed-by: Vladi=
mir Serbinenko <a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a></=
div><div><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quo=
te gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 12 =
mai 2025, 14:55, Yair Yarom &lt;<a href=3D"mailto:irush@cs.huji.ac.il">irus=
h@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">Initial testpci module and command used to query if PCI devices ar=
e present.<br>
<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 39 +++++++<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A07 ++<br>
=C2=A0grub-core/commands/testpci.c | 194 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0grub-core/kern/efi/sb.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A01 +<br>
=C2=A0include/grub/file.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02=
 +<br>
=C2=A05 files changed, 243 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/testpci.c<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 2b3d536d3..a5712012e 100644<br>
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
+<br>
=C2=A0@node testspeed_module<br>
=C2=A0@section testspeed<br>
=C2=A0This module provides support for the @command{testspeed} command to t=
est and<br>
@@ -8052,6 +8059,38 @@ either @var{expression1} or @var{expression2} is tru=
e<br>
=C2=A0@end table<br>
=C2=A0@end deffn<br>
<br>
+@node testpci<br>
+@subsection testpci<br>
+<br>
+@deffn Command testpci [@option{--file} device.lst] [@var{device} [...]]<b=
r>
+Test if a PCI device is present.<br>
+<br>
+Gets a device list to check from command line arguments, and/or from the<b=
r>
+@var{device.lst} file.<br>
+<br>
+If any of the devices in the list are present on the machine - the<br>
+command exits with zero status.<br>
+<br>
+If the list is empty; Or non of the devices in the list are present; Or<br=
>
+any error occurred (bad device format, missing file, memory, etc.) - a<br>
+non-zero exit code is returned.<br>
+<br>
+Each @var{device} should be in the format @code{xxxx:yyyy}, where<br>
+@code{xxxx} is the vendor id, and @code{yyyy} is the device id. All<br>
+lower case as appear in the output of the @command{lspci} command.<br>
+<br>
+If @var{device.lst} file is given, each line should contain a single<br>
+@var{device}. Space padding, comments starting with #, and empty lines<br>
+are ignored.<br>
+<br>
+For example:<br>
+@example<br>
+if testpci --file $prefix/device.lst 10de:233b 1002:74a5; then<br>
+=C2=A0 =C2=A0set somevar=3Dsomevalue<br>
+fi<br>
+@end example<br>
+@end deffn<br>
+<br>
=C2=A0@node tpm2_key_protector_init<br>
=C2=A0@subsection tpm2_key_protector_init<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index f70e02e69..f18d2304d 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1032,6 +1032,13 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D pci;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D testpci;<br>
+=C2=A0 common =3D commands/testpci.c;<br>
+<br>
+=C2=A0 enable =3D pci;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D memrw;<br>
=C2=A0 =C2=A0common =3D commands/memrw.c;<br>
diff --git a/grub-core/commands/testpci.c b/grub-core/commands/testpci.c<br=
>
new file mode 100644<br>
index 000000000..8af2a57a2<br>
--- /dev/null<br>
+++ b/grub-core/commands/testpci.c<br>
@@ -0,0 +1,194 @@<br>
+/* testpci.c - Test if PCI exists by ID.=C2=A0 */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2025=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/file.h&gt;<br>
+#include &lt;grub/normal.h&gt;<br>
+#include &lt;grub/pci.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+static const struct grub_arg_option options[] =3D {<br>
+=C2=A0 {&quot;file&quot;, &#39;f&#39;, 0, &quot;read device list from file=
&quot;, &quot;FILE&quot;, ARG_TYPE_STRING},<br>
+=C2=A0 {0, 0, 0, 0, 0, 0}<br>
+};<br>
+<br>
+struct grub_testpci_devlist {<br>
+=C2=A0 /* devices list */<br>
+=C2=A0 char** devices;<br>
+<br>
+=C2=A0 /* size of devices list */<br>
+=C2=A0 int devices_size;<br>
+<br>
+=C2=A0 /* number of allocated devices in the list &lt;=3D devices_size */<=
br>
+=C2=A0 int n_devices;<br>
+<br>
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
+=C2=A0 char device[10];<br>
+<br>
+=C2=A0 grub_snprintf(device, sizeof(device),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;%04x:%04x&qu=
ot;, pciid &amp; 0xFFFF, pciid &gt;&gt; 16);<br>
+=C2=A0 for (int i =3D 0; i &lt; devlist-&gt;n_devices; i++) {<br>
+=C2=A0 =C2=A0 if (grub_strcasecmp(device, devlist-&gt;devices[i]) =3D=3D 0=
) {<br>
+=C2=A0 =C2=A0 =C2=A0 devlist-&gt;found =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 return 1;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static void<br>
+testpci_clear_device_list(struct grub_testpci_devlist* devlist)<br>
+{<br>
+=C2=A0 for (int i =3D 0; i &lt; devlist-&gt;n_devices; i++) {<br>
+=C2=A0 =C2=A0 grub_free(devlist-&gt;devices[i]);<br>
+=C2=A0 }<br>
+=C2=A0 grub_free(devlist-&gt;devices);<br>
+=C2=A0 devlist-&gt;n_devices =3D 0;<br>
+=C2=A0 devlist-&gt;devices_size =3D 0;<br>
+}<br>
+<br>
+static grub_err_t<br>
+testpci_add_device_to_list(struct grub_testpci_devlist* devlist,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char* device)<br>
+{<br>
+=C2=A0 if (devlist-&gt;n_devices =3D=3D devlist-&gt;devices_size) {<br>
+=C2=A0 =C2=A0 devlist-&gt;devices_size *=3D 2;<br>
+=C2=A0 =C2=A0 char** tmp =3D grub_realloc(devlist-&gt;devices,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 devlist-&gt;devices_size * sizeof(char*));<=
br>
+=C2=A0 =C2=A0 if (!tmp) {<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 devlist-&gt;devices =3D tmp;<br>
+=C2=A0 }<br>
+=C2=A0 char* tmp =3D grub_strdup(device);<br>
+=C2=A0 if (!tmp) {<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 }<br>
+=C2=A0 devlist-&gt;devices[devlist-&gt;n_devices++] =3D tmp;<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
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
+=C2=A0 devlist.devices_size =3D argc + (ctxt-&gt;state[0].set ? 5 : 0);<br=
>
+=C2=A0 devlist.devices =3D grub_malloc(devlist.devices_size * sizeof(char*=
));<br>
+=C2=A0 if (!(devlist.devices)) {<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 for (int i =3D 0; i &lt; argc; i++) {<br>
+=C2=A0 =C2=A0 grub_err_t err =3D testpci_add_device_to_list(&amp;devlist, =
args[i]);<br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 testpci_clear_device_list(&amp;devlist);<br>
+=C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* device list from file */<br>
+=C2=A0 if (ctxt-&gt;state[0].set) {<br>
+<br>
+=C2=A0 =C2=A0 grub_file_t listfile =3D grub_file_open(ctxt-&gt;state[0].ar=
g, GRUB_FILE_TYPE_DEVICE_LIST);<br>
+=C2=A0 =C2=A0 if (listfile) {<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_err_t err =3D testpci_add_device_to_list(=
&amp;devlist, p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 testpci_clear_device_list(&amp;devlist)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_file_close (listfile);<br>
+=C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 for (int d =3D 0 ; d &lt; devlist.n_devices; d++) {<br>
+=C2=A0 =C2=A0 if (grub_strlen(devlist.devices[d]) !=3D 9 || devlist.device=
s[d][4] !=3D &#39;:&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;invalid device (%d) \&quot;%s\&quot=
;, expected xxxx:xxxx\n&quot;, d, devlist.devices[d]);<br>
+=C2=A0 =C2=A0 =C2=A0 testpci_clear_device_list(&amp;devlist);<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_BAD_ARGUMENT, &quot;invali=
d device&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 grub_pci_iterate (grub_testpci_iter, (void*)&amp;devlist);<br>
+<br>
+=C2=A0 testpci_clear_device_list(&amp;devlist);<br>
+<br>
+=C2=A0 return devlist.found ?<br>
+=C2=A0 =C2=A0 GRUB_ERR_NONE : grub_error(GRUB_ERR_TEST_FAILURE, &quot;devi=
ce not found&quot;);<br>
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
diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c<br>
index 8d3e41360..0c7f45ec5 100644<br>
--- a/grub-core/kern/efi/sb.c<br>
+++ b/grub-core/kern/efi/sb.c<br>
@@ -168,6 +168,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ (=
(unused)),<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_THEME:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_GETTEXT_CATALOG:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_FS_SEARCH:<br>
+=C2=A0 =C2=A0 case GRUB_FILE_TYPE_DEVICE_LIST:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_LOADENV:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_SAVEENV:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_FILE_TYPE_VERIFY_SIGNATURE:<br>
diff --git a/include/grub/file.h b/include/grub/file.h<br>
index a5bf3a792..80ebaba90 100644<br>
--- a/include/grub/file.h<br>
+++ b/include/grub/file.h<br>
@@ -126,6 +126,8 @@ enum grub_file_type<br>
=C2=A0 =C2=A0 =C2=A0GRUB_FILE_TYPE_FS_SEARCH,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_FILE_TYPE_AUDIO,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_FILE_TYPE_VBE_DUMP,<br>
+=C2=A0 =C2=A0 /* device list for testpci command */<br>
+=C2=A0 =C2=A0 GRUB_FILE_TYPE_DEVICE_LIST,<br>
<br>
=C2=A0 =C2=A0 =C2=A0GRUB_FILE_TYPE_LOADENV,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_FILE_TYPE_SAVEENV,<br>
-- <br>
2.39.5<br>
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

--0000000000002d46c60634efa66a--


--===============4782147108866819673==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4782147108866819673==--

