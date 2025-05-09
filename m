Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3434C3ABBC
	for <grub-devel@archiver.kernel.org>; Fri,  9 May 2025 17:48:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDRp9-0006H1-Ad; Fri, 09 May 2025 13:47:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDRp8-0006E9-4K
 for grub-devel@gnu.org; Fri, 09 May 2025 13:47:50 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDRp5-0000c0-7t
 for grub-devel@gnu.org; Fri, 09 May 2025 13:47:49 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30db1bc464dso22383151fa.0
 for <grub-devel@gnu.org>; Fri, 09 May 2025 10:47:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746812864; x=1747417664; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kkADP1C3Y1DoGrTQw+AyxtS9zRKOiEJqWNabYl6SvoE=;
 b=JPJpOB8jabIgfXdFKFBdzm6iILENBxph3ISm7PjyWYYoZIpP8F504W61+F6NdoJvza
 TSKwK2/YXCAek4Wj4SXCB4V9iCbDa9M1dzDUD5l6O3R1I+jGdy8ExUklns8MOmjqei9d
 Dyr6VkTugOxDjUcWcoTeO60NGzRbscmATcDqznz0dptO1konFLJ4FPvvg0GVuGvHckMS
 Q8kxLhhtQr1NvGVf2sVO73rjOngLvX/hFfQXjbYuNMeALV9fjzx/9IinBYa22SP1+Rap
 SwxHIwqZAaZTtwA/gGu5mGpscD3RFqGmJq2z9P0+es0aVQtlEXqpoqZsIGM25RYp2osb
 HbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746812864; x=1747417664;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=kkADP1C3Y1DoGrTQw+AyxtS9zRKOiEJqWNabYl6SvoE=;
 b=VwXuVd16cHvQOazk4Xs3qYfOfqgjRb0tBRxi+dP4NDH1xwFvowrBWsr5V16WFakU1+
 jtX8ur+cpJQ5WCVep802k47JTlDSRclMxnO5sX6H0wslvYsYUQKdBS9aomVmYsiOnJRi
 kwOdlpqEfcAeksVb0IDtQbMQlSpWiN2ybfZ25E2ffcylFsGxN8URUoTvuviDOnfR653H
 Xz8g6Ss0nAe9PTeQgDkGdtta1KZmFnuiiVG18Ipjs9o1gSw9qXO3izUg4iaQDLSph8Qy
 nNWlO2SxhuQh0X8FjzMSvzhtK4PFko3G0dL7GeGnVCdyGNCklcLtmJjnQ3r6q4G+aPPK
 3zpg==
X-Gm-Message-State: AOJu0Yzg0QSnUK54L4CaQLo0j8iRc4U81PZch+ZchZXsAQQiCjdHIraC
 l5JHm3cxUSP5iFNm3TUk4mbzDWAFOkf9B5T0xjmJlN+VP0cpyXSGP1QGsR7s7vRL3o9jZbH2M3N
 x8w7L5Ge7fgOKhds3F3sL513LUElfgLivE7I=
X-Gm-Gg: ASbGnctxEphPVfaXyscDSGHDYYQJpFklRMBPjaIyj5uYWd9f5CsObd9dIHSleIMfGzl
 gXce7pyO07UWTj2fLba740LdtwbCHGNcR+tFwPDeVqEzyNSizm3RskMGnKzHWtfz3AQ910wUlC0
 IFv5f1IHm/8lDMcn/go61ACQ==
X-Google-Smtp-Source: AGHT+IGGBzrUbqSOQsQAnqQAmPzF6Hux7otTKnyZgc7enlD2M5/sGovcLqtazqX1hv8q/EsS+cXM+QpfK8XBCnqd7P4=
X-Received: by 2002:a2e:a991:0:b0:31a:1e23:a46e with SMTP id
 38308e7fff4ca-326c456b80amr15679171fa.14.1746812863882; Fri, 09 May 2025
 10:47:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250509100649.732-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250509100649.732-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 May 2025 20:47:30 +0300
X-Gm-Features: AX0GCFuuye91CseOYPPd_4WgbpGo4eilCWE7SxdpVCK_879driDh8ntgHEIKzlg
Message-ID: <CAEaD8JOcZQxXMBzWgJBX6Mhis+16rTHeH7VgUNW_zENC+qWqYw@mail.gmail.com>
Subject: Re: [RFC PATCH] commands/efi: add a command to dump all UEFI runtime
 variables
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============2130917272218214584=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2130917272218214584==
Content-Type: multipart/alternative; boundary="0000000000003dab560634b79009"

--0000000000003dab560634b79009
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 9 mai 2025, 13:15, khaalid cali <khaliidcaliy@gmail.com> a =C3=A9cr=
it :

> From: khaalid <khaliidcaliy@gmail.com>
>
> This command is intended to print or dump all UEFI runtime services.
> The structure will look like efivar tool, since visually most people are
> familiar with it. If the variable content is string then dump it as
> string, otherwise for non string variables print them as raw hex; just
> the way efivar command does.
>
> Signed-off-by: khaalid <khaliidcaliy@gmail.com>
>
Please use correct legal name in sign off.

> ---
>  grub-core/Makefile.core.def     |   6 ++
>  grub-core/commands/efi/efivar.c | 150 ++++++++++++++++++++++++++++++++
>  2 files changed, 156 insertions(+)
>  create mode 100644 grub-core/commands/efi/efivar.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index f70e02e69..ef3dc2dd0 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -840,6 +840,12 @@ module =3D {
>    enable =3D efi;
>  };
>
> +module =3D {
> +  name =3D efivar;
> +  efi =3D commands/efi/efivar.c;
> +  enable =3D efi;
> +};
> +
>  module =3D {
>    name =3D blocklist;
>    common =3D commands/blocklist.c;
> diff --git a/grub-core/commands/efi/efivar.c
> b/grub-core/commands/efi/efivar.c
> new file mode 100644
> index 000000000..8d81e01ab
> --- /dev/null
> +++ b/grub-core/commands/efi/efivar.c
> @@ -0,0 +1,150 @@
> +/* efivar.c - dump runtime uefi variables. */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2009  Free Software Foundation, Inc.
>
The date is wrong

>
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/command.h>
> +#include <grub/charset.h>
> +#include <grub/efi/efi.h>
> +#include <grub/efi/api.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +
> +/* Check if the data looks like UTF-16LE text */
> +static inline int
> +is_likely_utf16_string(grub_uint8_t *data, grub_size_t len)
> +{
> +    if (len < 4) return 0;
> +    for (grub_size_t i =3D 0; i < len; i +=3D 2) {
> +        if (data[i] =3D=3D 0 && data[i+1] =3D=3D 0) return 1; // Null te=
rminator
> in UTF-16
> +        if (data[i+1] !=3D 0 && data[i+1] !=3D 0x20) return 0; // High b=
yte
> must be 0 or space-like
> +    }
> +    return 1;
> +}
>
This function is weird. What do you mean by space-like? Why null terminator
inside the string makes it "UTF-16 like"? An array 00 00 00 00 00 FF FF 00
is clearly non-UTF-16 yet this function returns 1

> +
> +static void
> +get_variable_data(const char *variable_name, grub_guid_t *variable_guid)
> +{
>
This is a dump function. Not a getter.

> +    grub_efi_status_t status;
> +    grub_efi_uint32_t attributes;
> +    grub_size_t data_size;
> +    grub_uint8_t *data;
> +
> +    status =3D grub_efi_get_variable_with_attributes(variable_name,
> variable_guid,
> +                                                   &data_size, (void
> **)&data, &attributes);
> +    if (status !=3D GRUB_EFI_SUCCESS)
> +    {
> +        grub_error(GRUB_ERR_BAD_MODULE,

Bad module is for bad grub modules. It's wrong error code

"Failed to retrieve variable data 0x%" PRIxGRUB_EFI_UINTN_T, status);
> +        return;
> +    }
> +
> +    grub_printf("Attributes:\n");
>
Mark as translatable. Here and later.

> +    if (attributes & GRUB_EFI_VARIABLE_NON_VOLATILE)
> +        grub_printf("\tNon-Volatile\n");
> +    if (attributes & GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS)
> +        grub_printf("\tBoot Service Access\n");
> +    if (attributes & GRUB_EFI_VARIABLE_RUNTIME_ACCESS)
> +        grub_printf("\tRuntime Service Access\n");
> +
> +    if (is_likely_utf16_string(data, data_size))
> +    {
> +       grub_printf("Value (as UTF-16 string):\n");
> +       for (grub_size_t i =3D 0; i + 1 < data_size; i +=3D 2)
> +       {
> +               grub_uint16_t ch =3D data[i] | (data[i+1] << 8);
> +               if (ch =3D=3D 0) break;
> +               grub_printf("%c", (char)ch);  // crude but works if high
> byte is zero
>
We have a correct UTF-16 to UTF-8 converter.

> +       }
> +       grub_printf("\n");
> +    }
> +    else
> +    {
> +       grub_printf("Value (hex):\n");
> +       for (grub_size_t i =3D 0; i < data_size; i++)
> +       {
> +               grub_printf("%02x ", data[i]);
>
We have a good hexdump function.

> +               if ((i + 1) % 16 =3D=3D 0)
> +                       grub_printf("\n");
> +       }
> +       grub_printf("\n");
> +    }
> +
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
> +       variable_name =3D grub_malloc(variable_name_size);
> +       if (!variable_name)
> +               return grub_error(GRUB_ERR_OUT_OF_MEMORY, "initial malloc
> failed");
>
Just return grub_errno.

> +       *variable_name =3D 0; /* Start with empty string */
> +
> +       while (1)
> +       {
> +               status =3D r->get_next_variable_name(&variable_name_size,
> variable_name, &vendor_guid);
> +               if (status =3D=3D GRUB_EFI_NOT_FOUND)
> +                       break;
> +               variable_name_string =3D grub_realloc(variable_name_strin=
g,
> variable_name_size);
>
Missing error handling.

> +               grub_utf16_to_utf8(variable_name_string, variable_name,
> variable_name_size);
> +
>  grub_printf("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x-%s\n",
> vendor_guid.data1,
>
We have %pG qualifier.

> +
>      vendor_guid.data2,
> +
>      vendor_guid.data3,
> +
>      vendor_guid.data4[0], vendor_guid.data4[1],
> +
>      vendor_guid.data4[2], vendor_guid.data4[3],
> +
>      vendor_guid.data4[4], vendor_guid.data4[5],
> +
>      vendor_guid.data4[6], vendor_guid.data4[7],
> +
>      variable_name_string);
> +               get_variable_data((char*)variable_name_string,
> &vendor_guid);
> +       }
> +
> +       grub_free(variable_name);
> +       grub_free(variable_name_string);
> +       return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_efivar (grub_command_t cmd __attribute__((unused)),
> +                int argc __attribute__((unused)), char **argv
> __attribute__((unused)))
> +{
> +       return dump_efi_variables();
> +}
> +
> +static grub_command_t cmd;
> +
> +GRUB_MOD_INIT(efivar)
> +{
> +       cmd =3D grub_register_command("efivar", grub_cmd_efivar, NULL,
> N_("Display UEFI variables."));
>
I'd rather have function lsefivar [-l] to be consistent with other similar
GRUB commands. Without -l it would skip variable contents

> +}
> +GRUB_MOD_FINI(efivar)
> +{
> +       grub_unregister_command(cmd);
> +}
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003dab560634b79009
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 9 mai 202=
5, 13:15, khaalid cali &lt;<a href=3D"mailto:khaliidcaliy@gmail.com">khalii=
dcaliy@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">From: khaalid &lt;<a href=3D"mailto:khaliidcaliy@gmail.com" targe=
t=3D"_blank" rel=3D"noreferrer">khaliidcaliy@gmail.com</a>&gt;<br>
<br>
This command is intended to print or dump all UEFI runtime services.<br>
The structure will look like efivar tool, since visually most people are<br=
>
familiar with it. If the variable content is string then dump it as<br>
string, otherwise for non string variables print them as raw hex; just<br>
the way efivar command does.<br>
<br>
Signed-off-by: khaalid &lt;<a href=3D"mailto:khaliidcaliy@gmail.com" target=
=3D"_blank" rel=3D"noreferrer">khaliidcaliy@gmail.com</a>&gt;<br></blockquo=
te></div></div><div dir=3D"auto">Please use correct legal name in sign off.=
</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A06 ++<br>
=C2=A0grub-core/commands/efi/efivar.c | 150 +++++++++++++++++++++++++++++++=
+<br>
=C2=A02 files changed, 156 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/efi/efivar.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index f70e02e69..ef3dc2dd0 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -840,6 +840,12 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D efi;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D efivar;<br>
+=C2=A0 efi =3D commands/efi/efivar.c;<br>
+=C2=A0 enable =3D efi;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D blocklist;<br>
=C2=A0 =C2=A0common =3D commands/blocklist.c;<br>
diff --git a/grub-core/commands/efi/efivar.c b/grub-core/commands/efi/efiva=
r.c<br>
new file mode 100644<br>
index 000000000..8d81e01ab<br>
--- /dev/null<br>
+++ b/grub-core/commands/efi/efivar.c<br>
@@ -0,0 +1,150 @@<br>
+/* efivar.c - dump runtime uefi variables. */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2009=C2=A0 Free Software Foundation, Inc.<br></bloc=
kquote></div></div><div dir=3D"auto">The date is wrong</div><div dir=3D"aut=
o"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex"><br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/api.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+<br>
+/* Check if the data looks like UTF-16LE text */<br>
+static inline int <br>
+is_likely_utf16_string(grub_uint8_t *data, grub_size_t len) <br>
+{<br>
+=C2=A0 =C2=A0 if (len &lt; 4) return 0;<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; len; i +=3D 2) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data[i] =3D=3D 0 &amp;&amp; data[i+1] =3D=
=3D 0) return 1; // Null terminator in UTF-16<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data[i+1] !=3D 0 &amp;&amp; data[i+1] !=3D=
 0x20) return 0; // High byte must be 0 or space-like<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 return 1;<br>
+}<br></blockquote></div></div><div dir=3D"auto">This function is weird. Wh=
at do you mean by space-like? Why null terminator inside the string makes i=
t &quot;UTF-16 like&quot;? An array 00 00 00 00 00 FF FF 00 is clearly non-=
UTF-16 yet this function returns 1</div><div dir=3D"auto"><div class=3D"gma=
il_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
+static void<br>
+get_variable_data(const char *variable_name, grub_guid_t *variable_guid)<b=
r>
+{<br></blockquote></div></div><div dir=3D"auto">This is a dump function. N=
ot a getter.=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_q=
uote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 grub_efi_status_t status;<br>
+=C2=A0 =C2=A0 grub_efi_uint32_t attributes;<br>
+=C2=A0 =C2=A0 grub_size_t data_size;<br>
+=C2=A0 =C2=A0 grub_uint8_t *data;<br>
+<br>
+=C2=A0 =C2=A0 status =3D grub_efi_get_variable_with_attributes(variable_na=
me, variable_guid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;data_size, (void **)&amp;data, &amp;=
attributes);<br>
+=C2=A0 =C2=A0 if (status !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error(GRUB_ERR_BAD_MODULE,</blockquote></=
div></div><div dir=3D"auto">Bad module is for bad grub modules. It&#39;s wr=
ong error code</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div clas=
s=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"> &qu=
ot;Failed to retrieve variable data 0x%&quot; PRIxGRUB_EFI_UINTN_T, status)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_printf(&quot;Attributes:\n&quot;);<br></blockquote></di=
v></div><div dir=3D"auto">Mark as translatable. Here and later.</div><div d=
ir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_NON_VOLATILE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;\tNon-Volatile\n&quot;);<br>
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;\tBoot Service Access\n&quot=
;);<br>
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_RUNTIME_ACCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;\tRuntime Service Access\n&q=
uot;);<br>
+<br>
+=C2=A0 =C2=A0 if (is_likely_utf16_string(data, data_size))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;Value (as UTF-16 string):\n&q=
uot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (grub_size_t i =3D 0; i + 1 &lt; data_size;=
 i +=3D 2) <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t ch =
=3D data[i] | (data[i+1] &lt;&lt; 8);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ch =3D=3D 0) br=
eak;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;%=
c&quot;, (char)ch);=C2=A0 // crude but works if high byte is zero<br></bloc=
kquote></div></div><div dir=3D"auto">We have a correct UTF-16 to UTF-8 conv=
erter.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_contain=
er"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;\n&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;Value (hex):\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (grub_size_t i =3D 0; i &lt; data_size; i++=
) <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;%=
02x &quot;, data[i]);<br></blockquote></div></div><div dir=3D"auto">We have=
 a good hexdump function.=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_=
quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((i + 1) % 16 =
=3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_printf(&quot;\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;\n&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name =3D grub_malloc(variable_name_siz=
e);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!variable_name)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error(G=
RUB_ERR_OUT_OF_MEMORY, &quot;initial malloc failed&quot;);<br></blockquote>=
</div></div><div dir=3D"auto">Just return grub_errno.</div><div dir=3D"auto=
"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name_strin=
g =3D grub_realloc(variable_name_string, variable_name_size);<br></blockquo=
te></div></div><div dir=3D"auto">Missing error handling.</div><div dir=3D"a=
uto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_utf16_to_utf8(=
variable_name_string, variable_name, variable_name_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;%=
08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x-%s\n&quot;, vendor_guid.dat=
a1,<br></blockquote></div></div><div dir=3D"auto">We have %pG qualifier.</d=
iv><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
2,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
3,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
4[0], vendor_guid.data4[1],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
4[2], vendor_guid.data4[3],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
4[4], vendor_guid.data4[5],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor_guid.data=
4[6], vendor_guid.data4[7],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name_st=
ring);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0get_variable_data((=
char*)variable_name_string, &amp;vendor_guid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_name_string);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
+}=C2=A0 =C2=A0 =C2=A0 <br>
+<br>
+static grub_err_t<br>
+grub_cmd_efivar (grub_command_t cmd __attribute__((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc __attribu=
te__((unused)), char **argv __attribute__((unused)))<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return dump_efi_variables();<br>
+}<br>
+<br>
+static grub_command_t cmd;<br>
+<br>
+GRUB_MOD_INIT(efivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cmd =3D grub_register_command(&quot;efivar&quot=
;, grub_cmd_efivar, NULL, N_(&quot;Display UEFI variables.&quot;));<br></bl=
ockquote></div></div><div dir=3D"auto">I&#39;d rather have function lsefiva=
r [-l] to be consistent with other similar GRUB commands. Without -l it wou=
ld skip variable contents</div><div dir=3D"auto"><div class=3D"gmail_quote =
gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+}<br>
+GRUB_MOD_FINI(efivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_unregister_command(cmd);<br>
+}<br>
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

--0000000000003dab560634b79009--


--===============2130917272218214584==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2130917272218214584==--

