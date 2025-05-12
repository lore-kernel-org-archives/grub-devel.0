Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB83DC3ABBC
	for <grub-devel@archiver.kernel.org>; Mon, 12 May 2025 08:13:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEOHG-00066E-Oj; Mon, 12 May 2025 04:12:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEOHC-00065v-78
 for grub-devel@gnu.org; Mon, 12 May 2025 04:12:42 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uEOH7-0007Sx-QQ
 for grub-devel@gnu.org; Mon, 12 May 2025 04:12:40 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-326c1795b8bso38375051fa.1
 for <grub-devel@gnu.org>; Mon, 12 May 2025 01:12:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747037554; x=1747642354; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ESdEzm8PsFoy2Lsz032TU3tv0207pY3saxpCP/RvhKI=;
 b=DaPfpG4qNPSkLbR1OXrb4e4A3sDqWNYwMVQ8YREErpP3eC3ZtWulVaIRKEIpRi6l/F
 ztCTX8y9BXNGO2AooexuNQwQnklFF3wTVbqPmC1gNOVBBjLFMH69hQpRTG6BVnaF/9KB
 VFxBnDY8t2TDfyhyW7LWyvrMcQgOo5ndcE9F8+ZGOcONhUjFs1czFR0a/XKRNXl2Ty60
 16fnIxG7gkJKu/s7SGSeucKloUoY8vTU5r7exkfc1I1xeTb9GZEHlQr2ZyrktWkzmhty
 VMk4tacHZTtp+GbXETv67XQyeZKeyv+HMCgiPAcch+xLWPkqSBlaks8yV9zC6az25Oa9
 ynRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747037554; x=1747642354;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ESdEzm8PsFoy2Lsz032TU3tv0207pY3saxpCP/RvhKI=;
 b=hOzfzkt1kRphIu/FgL3/sf4leaFKP+CoxA6e/1RfTv8o32oOo6lrANk5ykG6nV0iwK
 yZguEPPLnlNI7U0yOxyFcekirubdHtsoQoUKJzBdb1xOb8bbNbLW6JcreEZtDHQjXBfL
 MO9BLREfqA0up6zCCnbJxSjypSqFvA5hCQH8QgNKDVw7ruxHGqrobBKmDhZXfBAWijL5
 BbLExNt1iXmG/j8UMlnHsuDUdL25FCvn8HSPT9iconRJdufIAwc/5cjkafd5qWbGE/1x
 Z9P909yN+mnGsZ9SL0sI2ssJpO+8oqln+Pp7rCQYCl8z+g+OPqlXLFd/k1KWN3ZGaPbE
 HcVw==
X-Gm-Message-State: AOJu0YxLFeAS0P8x3N7yu3qTfYyep34aauzsImQolzGj+StOarAr90TH
 ptgfOgy88MCJXjZgIckS/RFQiawGrcPz6uYK+avL/zY691G+wNnLTcOhPfD/k+BaSh9Vw6z//W9
 xRjN93v9/niYb61f7pDxM19vmY3Kb9r3w
X-Gm-Gg: ASbGncszrtxbleSTZkClfIRfOSP5PxaLN9FeASY9LzkoDujd2ACh2RHIQoCDd2evmok
 zbMbxO1oYOTA3vUHktrYZizOXoeWkqEMA55Rm0yPrO3TeMNsx6gO8wXkGE4LCdiJk1h2kauKvfb
 iL8j/U7tOf/e+9z4YsEVnBIJfPv6XpP445Ng==
X-Google-Smtp-Source: AGHT+IFvzPy3oGukiVu0MDI3cv60yx2V5TY/KS1qAqQd9wNlQt6aPtw+1EbXukesoEBVieJ6d5AMqqm5Bf14y3SDgpw=
X-Received: by 2002:a2e:be27:0:b0:30b:e73e:e472 with SMTP id
 38308e7fff4ca-326b764f07fmr55084021fa.14.1747037553892; Mon, 12 May 2025
 01:12:33 -0700 (PDT)
MIME-Version: 1.0
References: <20250512073533.654-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250512073533.654-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 12 May 2025 11:12:24 +0300
X-Gm-Features: AX0GCFsp_U04Y1jrxKYLx8lLOW_MmFtZeLO5D2THJZCXTA8jbocLwtjd4nicioM
Message-ID: <CAEaD8JPg1c9HasojzjkFuCjNepx7u2i5w6pvrV3v+htRbXT22A@mail.gmail.com>
Subject: Re: [PATCH v5] commands/efi: dump all uefi runtime variables
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============2270934486170774201=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2270934486170774201==
Content-Type: multipart/alternative; boundary="000000000000cf20af0634ebe08f"

--000000000000cf20af0634ebe08f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 12 mai 2025, 10:37, khaalid cali <khaliidcaliy@gmail.com> a =C3=A9c=
rit :

> From: khaalid <khaliidcaly@gmail.com>
>
> > Vladimir 'phcoder' Serbinenko wrote:
> > Please have a look at how to handle errors with realloc. You need to
> keep a copy of old pointer in case you have to free it. Some places in ou=
r
> codebase have similar memory leaks but it'> s not a reason to introduce
> more.
>
> Well, i followed style used on codebase mostly. And now fine.
>
> Signed-off-by: Khalid Ali <khaliidcaliy@gmail.com>
> ---
>  grub-core/Makefile.core.def       |   6 ++
>  grub-core/commands/efi/lsefivar.c | 139 ++++++++++++++++++++++++++++++
>  2 files changed, 145 insertions(+)
>  create mode 100644 grub-core/commands/efi/lsefivar.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index f70e02e69..8b9cf2a68 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -840,6 +840,12 @@ module =3D {
>    enable =3D efi;
>  };
>
> +module =3D {
> +  name =3D lsefivar;
> +  efi =3D commands/efi/lsefivar.c;
> +  enable =3D efi;
> +};
> +
>  module =3D {
>    name =3D blocklist;
>    common =3D commands/blocklist.c;
> diff --git a/grub-core/commands/efi/lsefivar.c
> b/grub-core/commands/efi/lsefivar.c
> new file mode 100644
> index 000000000..d18ca296b
> --- /dev/null
> +++ b/grub-core/commands/efi/lsefivar.c
> @@ -0,0 +1,139 @@
> +/* efivar.c - dump runtime uefi variables. */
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
> +
> +
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/charset.h>
> +#include <grub/extcmd.h>
> +#include <grub/efi/efi.h>
> +#include <grub/efi/api.h>
> +#include <grub/lib/hexdump.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static const struct grub_arg_option options[] =3D
> +{
> +       {0, 'l', 0, N_("Dump variable contents"), 0, 0},
> +       {0, 0, 0, 0, 0, 0}
> +};
> +
> +static void
> +dump_variable_data(const char *variable_name, grub_guid_t *variable_guid=
)
> +{
> +    grub_efi_status_t status;
> +    grub_efi_uint32_t attributes;
> +    grub_size_t data_size;
> +    void *data;
> +
> +    status =3D grub_efi_get_variable_with_attributes(variable_name,
> variable_guid,
> +                                                   &data_size, &data,
> &attributes);
> +    if (status !=3D GRUB_EFI_SUCCESS)
> +    {
> +        grub_error(GRUB_ERR_IO, "failed to retrieve variable data 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
> +        grub_errno =3D GRUB_ERR_NONE;
>
Do not call grub_error here.

> +        return;
> +    }
> +
> +    grub_puts_("Attributes:\n");
>
Puts_(N_(...))
Having to put N_ is unfortunate and I might fix it separately but for now,
is necessary.

> +    if (attributes & GRUB_EFI_VARIABLE_NON_VOLATILE)
> +        grub_printf(_("\tNon-Volatile\n"));
>
puts_

> +    if (attributes & GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS)
> +        grub_printf(_("\tBoot Service Access\n"));
> +    if (attributes & GRUB_EFI_VARIABLE_RUNTIME_ACCESS)
> +        grub_printf(_("\tRuntime Service Access\n"));
> +
> +    grub_printf(_("Value:\n"));
> +    hexdump(0, data, data_size);
> +    grub_free(data);
> +}
> +
> +static grub_err_t
> +dump_efi_variables(void)
> +{
> +       grub_efi_status_t status;
> +       grub_efi_runtime_services_t *r;
> +       grub_efi_uintn_t variable_name_size =3D 512;
> +       grub_efi_char16_t *variable_name;
> +       grub_uint8_t *variable_name_string =3D NULL;
> +       grub_guid_t vendor_guid;
> +
> +       r =3D grub_efi_system_table->runtime_services;
> +
> +       variable_name =3D grub_calloc(variable_name_size,
> sizeof(grub_efi_char16_t));
> +       if (variable_name =3D=3D NULL)
> +               return grub_errno;
> +       *variable_name =3D 0; /* Start with empty string */
> +
> +       while (1)
> +       {
> +               status =3D r->get_next_variable_name(&variable_name_size,
> variable_name, &vendor_guid);
> +               if (status =3D=3D GRUB_EFI_NOT_FOUND)
> +                       break;
> +               else if (status =3D=3D GRUB_EFI_BUFFER_TOO_SMALL)
> +               {
> +                       grub_efi_char16_t *tmp;
> +                       grub_dprintf("lsefivar", "buffer isn't enough,
> enlarging up to %ld bytes\n",variable_name_size *
> sizeof(grub_efi_char16_t));
> +                       tmp =3D grub_realloc(variable_name,
> variable_name_size * sizeof(grub_efi_char16_t));
> +                       if (tmp =3D=3D NULL)
> +                       {
> +                               grub_free (variable_name);
> +                               return grub_errno;
> +                       }
> +                       variable_name =3D tmp;
> +               }
> +               variable_name_string =3D grub_calloc(variable_name_size +=
 1,
> GRUB_MAX_UTF8_PER_UTF16);
> +               if (variable_name_string =3D=3D NULL)
> +               {
> +                       grub_free(variable_name);
> +                       return grub_errno;
> +               }
> +               *grub_utf16_to_utf8(variable_name_string, variable_name,
> variable_name_size) =3D '\0';
> +               grub_printf("%pG-%s\n",&vendor_guid, variable_name_string=
);
> +               dump_variable_data((char*)variable_name_string,
> &vendor_guid);
> +       }
> +
> +       grub_free(variable_name);
> +       grub_free(variable_name_string);
> +       return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_lsefivar (grub_extcmd_context_t ctxt,
> +                int argc __attribute__((unused)), char **argv
> __attribute__((unused)))
> +{
> +       if (ctxt->state[0].set)
> +               return dump_efi_variables();
>

Without -l it should print just the list of variables without their
contents, not throw an error

+
> +       return grub_error (GRUB_ERR_BAD_ARGUMENT, "one argument expected"=
);
> +}
> +
> +static grub_extcmd_t cmd;
> +
> +GRUB_MOD_INIT(lsefivar)
> +{
> +       cmd =3D grub_register_extcmd ("lsefivar", grub_cmd_lsefivar, 0,
> N_("[-l]"), N_("Display UEFI variables."), options);
> +}
> +GRUB_MOD_FINI(lsefivar)
> +{
> +       grub_unregister_extcmd (cmd);
> +}
> +
> +
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000cf20af0634ebe08f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 12 mai 2025, 10:37, khaa=
lid cali &lt;<a href=3D"mailto:khaliidcaliy@gmail.com">khaliidcaliy@gmail.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From=
: khaalid &lt;<a href=3D"mailto:khaliidcaly@gmail.com" target=3D"_blank" re=
l=3D"noreferrer">khaliidcaly@gmail.com</a>&gt;<br>
<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Please have a look at how to handle errors with realloc. You need to k=
eep a copy of old pointer in case you have to free it. Some places in our c=
odebase have similar memory leaks but it&#39;&gt; s not a reason to introdu=
ce more.<br>
<br>
Well, i followed style used on codebase mostly. And now fine.<br>
<br>
Signed-off-by: Khalid Ali &lt;<a href=3D"mailto:khaliidcaliy@gmail.com" tar=
get=3D"_blank" rel=3D"noreferrer">khaliidcaliy@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A06=
 ++<br>
=C2=A0grub-core/commands/efi/lsefivar.c | 139 +++++++++++++++++++++++++++++=
+<br>
=C2=A02 files changed, 145 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/efi/lsefivar.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index f70e02e69..8b9cf2a68 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -840,6 +840,12 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D efi;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D lsefivar;<br>
+=C2=A0 efi =3D commands/efi/lsefivar.c;<br>
+=C2=A0 enable =3D efi;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D blocklist;<br>
=C2=A0 =C2=A0common =3D commands/blocklist.c;<br>
diff --git a/grub-core/commands/efi/lsefivar.c b/grub-core/commands/efi/lse=
fivar.c<br>
new file mode 100644<br>
index 000000000..d18ca296b<br>
--- /dev/null<br>
+++ b/grub-core/commands/efi/lsefivar.c<br>
@@ -0,0 +1,139 @@<br>
+/* efivar.c - dump runtime uefi variables. */<br>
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
+<br>
+<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/api.h&gt;<br>
+#include &lt;grub/lib/hexdump.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+static const struct grub_arg_option options[] =3D <br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{0, &#39;l&#39;, 0, N_(&quot;Dump variable cont=
ents&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
+};<br>
+<br>
+static void<br>
+dump_variable_data(const char *variable_name, grub_guid_t *variable_guid)<=
br>
+{<br>
+=C2=A0 =C2=A0 grub_efi_status_t status;<br>
+=C2=A0 =C2=A0 grub_efi_uint32_t attributes;<br>
+=C2=A0 =C2=A0 grub_size_t data_size;<br>
+=C2=A0 =C2=A0 void *data;<br>
+<br>
+=C2=A0 =C2=A0 status =3D grub_efi_get_variable_with_attributes(variable_na=
me, variable_guid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;data_size, &amp;data, &amp;attribute=
s);<br>
+=C2=A0 =C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error(GRUB_ERR_IO, &quot;failed to retrie=
ve variable data 0x%&quot; PRIxGRUB_EFI_UINTN_T, status);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br></blockquote>=
</div></div><div dir=3D"auto">Do not call grub_error here.</div><div dir=3D=
"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_puts_(&quot;Attributes:\n&quot;);<br></blockquote></div=
></div><div dir=3D"auto">Puts_(N_(...))</div><div dir=3D"auto">Having to pu=
t N_ is unfortunate and I might fix it separately but for now, is necessary=
.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_NON_VOLATILE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(_(&quot;\tNon-Volatile\n&quot;));<=
br></blockquote></div></div><div dir=3D"auto">puts_</div><div dir=3D"auto">=
<div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(_(&quot;\tBoot Service Access\n&qu=
ot;));<br>
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_RUNTIME_ACCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(_(&quot;\tRuntime Service Access\n=
&quot;));<br>
+<br>
+=C2=A0 =C2=A0 grub_printf(_(&quot;Value:\n&quot;));<br>
+=C2=A0 =C2=A0 hexdump(0, data, data_size);<br>
+=C2=A0 =C2=A0 grub_free(data);<br>
+}<br>
+<br>
+static grub_err_t <br>
+dump_efi_variables(void)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_status_t status;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_runtime_services_t *r;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t variable_name_size =3D 512;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_char16_t *variable_name;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t *variable_name_string =3D NULL;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_guid_t vendor_guid;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0r =3D grub_efi_system_table-&gt;runtime_service=
s;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name =3D grub_calloc(variable_name_siz=
e, sizeof(grub_efi_char16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (variable_name =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*variable_name =3D 0; /* Start with empty strin=
g */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0while (1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0status =3D r-&gt;ge=
t_next_variable_name(&amp;variable_name_size, variable_name, &amp;vendor_gu=
id);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (status =3D=3D G=
RUB_EFI_NOT_FOUND)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (status =3D=
=3D GRUB_EFI_BUFFER_TOO_SMALL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_efi_char16_t *tmp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_dprintf(&quot;lsefivar&quot;, &quot;buffer isn&#39;t enough,=
 enlarging up to %ld bytes\n&quot;,variable_name_size * sizeof(grub_efi_cha=
r16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0tmp =3D grub_realloc(variable_name, variable_name_size * sizeof(g=
rub_efi_char16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (tmp =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (variable_name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0variable_name =3D tmp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name_strin=
g =3D grub_calloc(variable_name_size + 1, GRUB_MAX_UTF8_PER_UTF16);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (variable_name_s=
tring =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_free(variable_name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*grub_utf16_to_utf8=
(variable_name_string, variable_name, variable_name_size) =3D &#39;\0&#39;;=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;%=
pG-%s\n&quot;,&amp;vendor_guid, variable_name_string);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dump_variable_data(=
(char*)variable_name_string, &amp;vendor_guid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_name_string);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
+}=C2=A0 =C2=A0 =C2=A0 <br>
+<br>
+static grub_err_t<br>
+grub_cmd_lsefivar (grub_extcmd_context_t ctxt,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc __attribu=
te__((unused)), char **argv __attribute__((unused)))<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ctxt-&gt;state[0].set)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return dump_efi_var=
iables();<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">Without -l it should print just the list of variables without the=
ir contents, not throw an error</div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot=
;one argument expected&quot;);<br>
+}<br>
+<br>
+static grub_extcmd_t cmd;<br>
+<br>
+GRUB_MOD_INIT(lsefivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cmd =3D grub_register_extcmd (&quot;lsefivar&qu=
ot;, grub_cmd_lsefivar, 0, N_(&quot;[-l]&quot;), N_(&quot;Display UEFI vari=
ables.&quot;), options);<br>
+}<br>
+GRUB_MOD_FINI(lsefivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_unregister_extcmd (cmd);<br>
+}<br>
+<br>
+<br>
-- <br>
2.49.0<br>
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

--000000000000cf20af0634ebe08f--


--===============2270934486170774201==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2270934486170774201==--

