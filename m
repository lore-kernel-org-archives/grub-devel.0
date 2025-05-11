Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A665C3ABC5
	for <grub-devel@archiver.kernel.org>; Sun, 11 May 2025 09:32:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uE32b-0004hZ-83; Sun, 11 May 2025 05:32:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uE32a-0004hR-8Y
 for grub-devel@gnu.org; Sun, 11 May 2025 05:32:12 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uE32X-0006ZI-RJ
 for grub-devel@gnu.org; Sun, 11 May 2025 05:32:11 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-326d67aacc4so9609271fa.3
 for <grub-devel@gnu.org>; Sun, 11 May 2025 02:32:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746955926; x=1747560726; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=J5K+WVoZQCW2rdDLoUGargeQAr5k2wBEEJ9MfWsXDs8=;
 b=d90h051SCMUGCAOstCrFoQRj3t4Nlk2J5ti4xY8K9JyZnP0uaboj5ajNkeUsuFcI3h
 AfDOmgtv8Roquod+jbkld+Csj/O9iRlTDKK1OIUV/+p/m/1ZuYCbNg9SbKB0ScyFhKY5
 nTTz/idMiWvyR1fT6fAla4RyTDNcbFU3M50udXWfX7OvckHQyRBIFHyJeL08PmCQwaeb
 OXglI1JOwr95pc6PKHezt1qwYlSS5ElQ3FM5huo6TdlFyCnILiDXAtCvxN6dqsUqZon/
 HafBE1cfr4B8xBZ/xlSgv3pVodaDj8tiYsYdH9pYHEFFRs6IWsBAqzhbNlz1nIFYIZA3
 d+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746955926; x=1747560726;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=J5K+WVoZQCW2rdDLoUGargeQAr5k2wBEEJ9MfWsXDs8=;
 b=d/uPvTmV6e3/YIrylb3hIgAPDWP+g1IFcWioxBm70QlMTQUZISO07XB0xAz4CHhb6g
 IlDNvFgdLwNR0fpfqOvVobWaZoG1hlMJQOMogK/F+IozIF4DxfskU+WK3xeObc/21MDO
 EUCsUZ+KX2l7CUoN1L6IuSF+7puB1v9f0Mkt6Ibub4vYOoV5QaxFNbcT+pRE5+4fg1k3
 kVX/RuMB/UKEWwVMCnyA4BIgXMLxGFs9I4KRPdkBIv3dCURHGIo32YLJz4W34/+Zcqwd
 Z9hdGan9zRHh98nOGyo7RMCkdUfKAuK+TIhqVHDJ38g2Z8iM1Vnsp5bVsSWGgyv+4/co
 fldQ==
X-Gm-Message-State: AOJu0YxQgj5KCY5XPR/gBzIzXXixZGR/Pk4PPdgyD82BlEZL0HEhhRdH
 v/vFw9iYLgO4R23kvhGWDt7Vm+YAuBzGY0shkkTJVA8q6LL08L8kMNmm50sXyHNO9Vl/E7e6hX8
 kQvBZymzWyCaoYHnjZrzeQHQTBMbNKeFW
X-Gm-Gg: ASbGncsTAa0xBbVPiW6CPgdLyihBQvvzGJaCeBxEapq1QvaBn1NhGz0i4mgQoJfIUWs
 V4Fmnf2kCLIdyFoaRFWbcGeUxIYatin/Z2qZ/hpFW+hdT7Y/hKmGnVrvn3xXAeYPc7nUSB1r4w4
 ifnShDpubxBvWXsQv0Fj9fffHnuwXAuQXLPffXtTTV8avn
X-Google-Smtp-Source: AGHT+IHyYp+DUxJu5K1zi9sYFjcW7RbWAy575PBdRke5un3JZgC1wnZoC5AvoagAhVIx9wcep6P7QkoFDmljH9DRcyk=
X-Received: by 2002:a05:651c:30c6:b0:30b:b908:ce06 with SMTP id
 38308e7fff4ca-326c4619b5amr39963161fa.19.1746955925693; Sun, 11 May 2025
 02:32:05 -0700 (PDT)
MIME-Version: 1.0
References: <20250511064636.635-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250511064636.635-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 11 May 2025 12:31:57 +0300
X-Gm-Features: AX0GCFsNk9_kdlzsMDr6JSWNeOtHyNeGHydNo89KVDOzoS-RNc_mdZeiIUlTrCg
Message-ID: <CAEaD8JPGcg_CwCU-idtSmphFkt2+CQB9-F+DX5F8BJujZ+bhhQ@mail.gmail.com>
Subject: Re: [PATCH v3] commands/efi: add command to dump all uefi runtime
 variables
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: khaalid <khaliidcaly@gmail.com>, Khalid Ali <khaliidcaliy@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============7440477511093138118=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7440477511093138118==
Content-Type: multipart/alternative; boundary="00000000000063aafc0634d8df8c"

--00000000000063aafc0634d8df8c
Content-Type: text/plain; charset="UTF-8"

>
>
>
> Changes in v3:
>   - Command arguments, maybe this command is better if it doesn't have
>     any command argument, since we are printing only. Command options is
>     just unneccessary. And this is how many grub commands does, so it
>     should align.
>
Options are good. Just use extcmd to parse them, not manual parsing.

+static void
>
Better to return grub_err_t here and properly propagate it

> +dump_variable_data(const char *variable_name, grub_guid_t *variable_guid)
> +{
> +    grub_efi_status_t status;
> +    grub_efi_uint32_t attributes;
> +    grub_size_t data_size;
> +    void *data;
> +
> +    status = grub_efi_get_variable_with_attributes(variable_name,
> variable_guid,
> +                                                   &data_size, &data,
> &attributes);
> +    if (status != GRUB_EFI_SUCCESS)
> +    {
> +        grub_error(GRUB_ERR_IO, "failed to retrieve variable data 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
> +        return;
> +    }
> +
> +    grub_printf(_("Attributes:\n"));
> +    if (attributes & GRUB_EFI_VARIABLE_NON_VOLATILE)
> +        grub_printf(_("\tNon-Volatile\n"));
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
> +       grub_efi_uintn_t variable_name_size = 512;
> +       grub_efi_char16_t *variable_name;
> +       grub_uint8_t *variable_name_string = NULL;
> +       grub_guid_t vendor_guid;
> +
> +       r = grub_efi_system_table->runtime_services;
> +
> +       variable_name = grub_calloc(variable_name_size,
> sizeof(grub_efi_char16_t));
> +       if (variable_name == NULL)
> +               return grub_errno;
> +       *variable_name = 0; /* Start with empty string */
> +
> +       while (1)
> +       {
> +               status = r->get_next_variable_name(&variable_name_size,
> variable_name, &vendor_guid);
> +               if (status == GRUB_EFI_NOT_FOUND)
> +                       break;
> +               else if (status == GRUB_EFI_BUFFER_TOO_SMALL)
> +               {
> +                       grub_dprintf("lsefivar", "buffer isn't enough,
> enlarging up to %ld bytes\n",variable_name_size *
> sizeof(grub_efi_char16_t));
> +                       variable_name = grub_realloc(variable_name,
> variable_name_size * sizeof(grub_efi_char16_t));
> +                       if (variable_name == NULL)
> +                       {
> +                               grub_free(variable_name);
>
This free of NULL does absolutely nothing. Please fix it.

> +                               return grub_errno;
> +                       }
> +               }
> +               variable_name_string = grub_calloc(variable_name_size,
> GRUB_MAX_UTF8_PER_UTF16);
>
This is not enough. You need 1 byte more.

> +               if (variable_name_string == NULL)
> +               {
> +                       grub_free(variable_name);
> +                       return grub_errno;
> +               }
> +               *grub_utf16_to_utf8(variable_name_string, variable_name,
> variable_name_size) = '\0';
> +               grub_printf("%pG-%s\n",&vendor_guid, variable_name_string);
> +               dump_variable_data((char*)variable_name_string,
> &vendor_guid);
> +       }
> +
> +       grub_free(variable_name);
> +       if (variable_name_string)
> +               grub_free(variable_name_string);
>
grub_free already checks for null.

+       return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_lsefivar (grub_command_t cmd __attribute__((unused)),
> +                int argc __attribute__((unused)), char **argv
> __attribute__((unused)))
> +{
> +       return dump_efi_variables();
>
As I said: options and extcmd. Like normal ls command

> +}
> +
> +static grub_command_t cmd;
> +
> +GRUB_MOD_INIT(lsefivar)
> +{
> +       cmd = grub_register_command("lsefivar", grub_cmd_lsefivar, NULL,
> N_("Display UEFI variables."));
> +}
> +GRUB_MOD_FINI(lsefivar)
> +{
> +       grub_unregister_command(cmd);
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

--00000000000063aafc0634d8df8c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote gmail_quote_container"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><br>
<br>
Changes in v3:<br>
=C2=A0 - Command arguments, maybe this command is better if it doesn&#39;t =
have<br>
=C2=A0 =C2=A0 any command argument, since we are printing only. Command opt=
ions is<br>
=C2=A0 =C2=A0 just unneccessary. And this is how many grub commands does, s=
o it<br>
=C2=A0 =C2=A0 should align.<br></blockquote></div></div><div dir=3D"auto">O=
ptions are good. Just use extcmd to parse them, not manual parsing.=C2=A0</=
div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote=
 gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+static void<br></blockquote></div></div><div dir=3D"auto">Better to return=
 grub_err_t here and properly propagate it</div><div dir=3D"auto"><div clas=
s=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_printf(_(&quot;Attributes:\n&quot;));<br>
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_NON_VOLATILE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(_(&quot;\tNon-Volatile\n&quot;));<=
br>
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
=A0 =C2=A0grub_dprintf(&quot;lsefivar&quot;, &quot;buffer isn&#39;t enough,=
 enlarging up to %ld bytes\n&quot;,variable_name_size * sizeof(grub_efi_cha=
r16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0variable_name =3D grub_realloc(variable_name, variable_name_size =
* sizeof(grub_efi_char16_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (variable_name =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_name);<br></blockq=
uote></div></div><div dir=3D"auto">This free of NULL does absolutely nothin=
g. Please fix it.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_qu=
ote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex=
;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name_strin=
g =3D grub_calloc(variable_name_size, GRUB_MAX_UTF8_PER_UTF16);<br></blockq=
uote></div></div><div dir=3D"auto">This is not enough. You need 1 byte more=
.</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (variable_name_string)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(variable_=
name_string);<br></blockquote></div></div><div dir=3D"auto">grub_free alrea=
dy checks for null.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div=
 class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
+}=C2=A0 =C2=A0 =C2=A0 <br>
+<br>
+static grub_err_t<br>
+grub_cmd_lsefivar (grub_command_t cmd __attribute__((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc __attribu=
te__((unused)), char **argv __attribute__((unused)))<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return dump_efi_variables();<br></blockquote></=
div></div><div dir=3D"auto">As I said: options and extcmd. Like normal ls c=
ommand</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_contain=
er"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
+}<br>
+<br>
+static grub_command_t cmd;<br>
+<br>
+GRUB_MOD_INIT(lsefivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cmd =3D grub_register_command(&quot;lsefivar&qu=
ot;, grub_cmd_lsefivar, NULL, N_(&quot;Display UEFI variables.&quot;));<br>
+}<br>
+GRUB_MOD_FINI(lsefivar)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_unregister_command(cmd);<br>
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

--00000000000063aafc0634d8df8c--


--===============7440477511093138118==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7440477511093138118==--

