Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2FF0C3ABC3
	for <grub-devel@archiver.kernel.org>; Sat, 10 May 2025 15:08:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uDloI-0005Fu-Gj; Sat, 10 May 2025 11:08:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDloF-0005Fi-Ev
 for grub-devel@gnu.org; Sat, 10 May 2025 11:08:15 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uDloD-0007WF-9A
 for grub-devel@gnu.org; Sat, 10 May 2025 11:08:15 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-326cf24aa35so12141881fa.2
 for <grub-devel@gnu.org>; Sat, 10 May 2025 08:08:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746889690; x=1747494490; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uptaupP3SXfjfPnnAOhn3cUcwOhMgFENU2N0vma/kAA=;
 b=SLRiPAk4GH6QJdCwBi+U7EvfhFGYjwNePm9m+KZV5Ehz1G0pQiKpoh4cG81WjlNZV0
 BFlcjHSHddM33/0u/2WynDdEfmiofUYAL/pBenSvlbitx+Fc6yiicBuFUaXRFojmO7DW
 o52TN6RvrQ4s/v6SXTFgIc+FytbYqhf6XoIB/F7t8qc6HRDwdSRz3k6TwMPVTziG7wNF
 ZTa4/CEox6KtAw6XN6+5x6CjSfOXb8KCcyh6bZiu/vJMtv2mBJLufhrm8nWVWQqU1CiQ
 SLLzm2xjLPzXSaJuyqZaDWr/sQspWcPpDNXekmGMWO0oxga8s5dfX7oaq3MjbxCsaWPw
 8w/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746889690; x=1747494490;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=uptaupP3SXfjfPnnAOhn3cUcwOhMgFENU2N0vma/kAA=;
 b=F9/Xjn3CcbsCMS9uSbTnNji4GsCMrTKNp4dAvaH1z/M5Mv5hoTrzGtw5cOHwFocB/Z
 dvJq0y4b/ZHYDIKpwh7mYWe3BXXZx1140BrOAJHn8zFOsl7jWoc5ukOIGz1/3xFdlZ92
 wG1gPMZtetcv2x+Xq0wNQmMIMD46NZkO+4mRrSa4gtJo0Ay21yA52Bp1IZKg8xH0lflL
 8/j2P1JfotGxn+3tTFRCh+TgwMwGXKdAp8UHoFyrvBDiiQvPaXUFDW21TAzMiy4Ze5UW
 VAs1ONMnVq3lxWZnrYAchsHtKalB7lxf8jqeGTPrYJJ55Lw5E4c/1g2cuRk3/sbghUgb
 OxAg==
X-Gm-Message-State: AOJu0Yw8J3NXw1ZI+1ZoclAQQfOvppSIbHQCEVIicogy1zt7TFgeiLCK
 OTGMLLdVbx2u/ox0+779C3yOyklhCUWwLq7LqnCsnxQiyPZfTozNJ9aYOhOk53bWV678Jf6zf5a
 9emPhtdyIdY3K5qx+vuepErtZpDBitwpY2Fg=
X-Gm-Gg: ASbGncvbptepE6KDeC9Pt/ImmM+v+JSl4iHvjbog6FGfFsc+ycTqs8nR5VyABzjucRM
 o+5hkqDgcrQDzq7ysaJ9ihA3x0H7Q97J1IDmbcanin/vEU40NSI0jt5GFF6abq5gSAeSQgmH8Wd
 Q0fsX94UiQNXRveucudCulg6egz/Ps7+b4I1FRDAvkOcOev7naM3s+LQE=
X-Google-Smtp-Source: AGHT+IF5pNlAoWqw4T2oMVegC6G/DRW+Exc3+TerdmCsXfLQq6xCsexaObgQZlx5Cl5eMqkEMxX6DLQAjOriU48svQM=
X-Received: by 2002:a2e:a542:0:b0:30c:5c6:91e0 with SMTP id
 38308e7fff4ca-326c459a4abmr34255991fa.2.1746889689798; Sat, 10 May 2025
 08:08:09 -0700 (PDT)
MIME-Version: 1.0
References: <20250510140734.709-1-khaliidcaliy@gmail.com>
In-Reply-To: <20250510140734.709-1-khaliidcaliy@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 10 May 2025 18:07:59 +0300
X-Gm-Features: AX0GCFtamBBTGjI7SqcYMwzpDPVPE77RZ0z7UEoPVR_pGeclNkpQy6s9MjBkRBY
Message-ID: <CAEaD8JOUFe0tW03umtNsFDb2oEj5OJZV=HwKyWDHbXQbBwsGHw@mail.gmail.com>
Subject: Re: [PATCH v2] commands/efi: add a command to dump all uefi runtime
 variables
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============7384425151322120448=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7384425151322120448==
Content-Type: multipart/alternative; boundary="0000000000006c1d9c0634c9739b"

--0000000000006c1d9c0634c9739b
Content-Type: text/plain; charset="UTF-8"

>
>
>  - About error handling i changed a place being suggested to change
>    GRUB_ERR_BAD_MODULE, i changed to GRUB_ERR_BUG

ERR_BUG is for an internal bugs aka should never happen. ERR_IO is a better
possibility.

> +
> +
> +static void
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
> +        grub_error(GRUB_ERR_BUG, "Failed to retrieve variable data 0x%"
> PRIxGRUB_EFI_UINTN_T, status);
>
Error messages start with lowercase.

+        return;
> +    }
> +
> +    grub_printf("Attributes:\n");
>
Needs translation

> +    if (attributes & GRUB_EFI_VARIABLE_NON_VOLATILE)
> +        grub_printf(N_("\tNon-Volatile\n"));
>
N_ doesn't translate, only marks for translation. You need to use printf_
or simple _. Here and following.

> +
> +       variable_name = grub_malloc(variable_name_size);
>
Here and in following: buffer size is in char16s, not bytes, so you need to
use calloc with size argument equal to size of(char16s)

> +       if (!variable_name)
> +               return grub_errno;
> +       *variable_name = 0; /* Start with empty string */
> +
> +       while (1)
> +       {
> +               status = r->get_next_variable_name(&variable_name_size,
> variable_name, &vendor_guid);
> +               if (status == GRUB_EFI_NOT_FOUND)
> +                       break;
>
You don't handle EFI_BUFFER_TOO_SMALL

> +               variable_name_string = grub_realloc(variable_name_string,
> variable_name_size);

You need variable_name_size * GRUB_MAX_UTF8_PER_UTF16 + 1 bytes to hold
UTF-8 string.

> +               if (variable_name_string == NULL)
> +                       return grub_errno;
>
Here you have a memory leak

> +               grub_utf16_to_utf8(variable_name_string, variable_name,
> variable_name_size);
>
You need to set last char to \0. Look at other users

> +               grub_printf("%pG-%s\n",&vendor_guid, variable_name_string);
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
> +grub_cmd_lsefivar (grub_command_t cmd __attribute__((unused)),
> +                int argc , char **argv)
> +{
> +       if (argc == 0)
> +       {
> +               grub_printf("Usage: lsefivar [-l]\n");
> +               return GRUB_ERR_BAD_ARGUMENT;
> +       }
>
Please use extcmd for argument parsing and documentation

> +       if (!grub_strcmp(argv[0], "-l"))
> +               return dump_efi_variables();
> +
> +       return GRUB_ERR_NONE;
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
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
Regards
Vladimir 'phcoder' Serbinenko

--0000000000006c1d9c0634c9739b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br>
=C2=A0- About error handling i changed a place being suggested to change<br=
>
=C2=A0 =C2=A0GRUB_ERR_BAD_MODULE, i changed to GRUB_ERR_BUG</blockquote></d=
iv></div><div dir=3D"auto">ERR_BUG is for an internal bugs aka should never=
 happen. ERR_IO is a better possibility.</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error(GRUB_ERR_BUG, &quot;Failed to retri=
eve variable data 0x%&quot; PRIxGRUB_EFI_UINTN_T, status);<br></blockquote>=
</div></div><div dir=3D"auto">Error messages start with lowercase.=C2=A0</d=
iv><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_printf(&quot;Attributes:\n&quot;);<br></blockquote></di=
v></div><div dir=3D"auto">Needs translation</div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 if (attributes &amp; GRUB_EFI_VARIABLE_NON_VOLATILE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(N_(&quot;\tNon-Volatile\n&quot;));=
<br></blockquote></div></div><div dir=3D"auto">N_ doesn&#39;t translate, on=
ly marks for translation. You need to use printf_ or simple _. Here and fol=
lowing.=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name =3D grub_malloc(variable_name_siz=
e);<br></blockquote></div></div><div dir=3D"auto">Here and in following: bu=
ffer size is in char16s, not bytes, so you need to use calloc with size arg=
ument equal to size of(char16s)</div><div dir=3D"auto"><div class=3D"gmail_=
quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!variable_name)<br>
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
=A0 =C2=A0break;<br></blockquote></div></div><div dir=3D"auto">You don&#39;=
t handle EFI_BUFFER_TOO_SMALL</div><div dir=3D"auto"><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0variable_name_strin=
g =3D grub_realloc(variable_name_string, variable_name_size);</blockquote><=
/div></div><div dir=3D"auto">You need variable_name_size *=C2=A0<span style=
=3D"background-color:rgb(255,255,255);color:rgb(0,0,0);font-size:13.3333px"=
>GRUB_MAX_UTF8_PER_UTF16</span>=C2=A0+ 1 bytes to hold UTF-8 string.<br></d=
iv><div dir=3D"auto"></div><div dir=3D"auto"><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (variable_name_s=
tring =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0return grub_errno;<br></blockquote></div></div><div dir=3D"auto">=
Here you have a memory leak</div><div dir=3D"auto"><div class=3D"gmail_quot=
e"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_utf16_to_utf8(=
variable_name_string, variable_name, variable_name_size);<br></blockquote><=
/div></div><div dir=3D"auto">You need to set last char to \0. Look at other=
 users</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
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
+grub_cmd_lsefivar (grub_command_t cmd __attribute__((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc , char **=
argv)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (argc =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf(&quot;U=
sage: lsefivar [-l]\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_BAD=
_ARGUMENT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br></blockquote></div></div><div dir=3D"auto"=
>Please use extcmd for argument parsing and documentation</div><div dir=3D"=
auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_strcmp(argv[0], &quot;-l&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return dump_efi_var=
iables();<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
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
-- <br>
2.49.0<br>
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

--0000000000006c1d9c0634c9739b--


--===============7384425151322120448==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7384425151322120448==--

