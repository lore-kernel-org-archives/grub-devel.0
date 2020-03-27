Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHnqB-0006aN-NK
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 08:11:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35737)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jHnq9-0006T7-62
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:11:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jHnq4-0004ZB-TW
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:11:56 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:37672)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jHnq4-0004U9-Jr
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:11:52 -0400
Received: by mail-ed1-x533.google.com with SMTP id de14so10791807edb.4
 for <grub-devel@gnu.org>; Fri, 27 Mar 2020 05:11:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=rnyPPp5wxGWrVb41l9ztprOzWs5zrFcZkC/NF5S/EK0=;
 b=sJ+hWpVZkAeNzU/UPtiWy8i+jSab8FZm/BsNGSe77HBqjqNmmVxak01fW91b1WrcO5
 g7j2PITUIW0maiu9s7pbT4jsj9Zk6EjDobexkFO72CzmO0xpu0+t/Z4D5MdQkyq6IU6e
 aLyGyh/9VB6gYNk+Tvjeni9RmBrHlqvyTpChZk7edQT0HETF8p+sblj1z4mghd3XJDn/
 1JmoO6x1vrlKI3hdqAw2aMouf3BDxzNxeIH0zr6eB38uMKHAxEkaZSpYEPS/Vivw5DyD
 HG7uNIA/UANzw6t17Hn0PNU2cDtam5f7EUTIkwGt8DUDELIKc7fm6MgfHTEG+p6BzW14
 XXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=rnyPPp5wxGWrVb41l9ztprOzWs5zrFcZkC/NF5S/EK0=;
 b=lFJwR3wA1GWCjX0qkjse9LMo6YoPFIzlhyDP7Lf2e557Vs07bSdQ9FXYSM+GsNR9Lf
 s4A69zI7B9L5aTjCOMT39ed4oepzLn4pNNfS1zJjYABF2yCniuXILg38Smw9zOnqEQMO
 PHO/WxMUF9MQukaxflIUMY0DQvDdDZL2CMoYkZofdYuakEgf4DoX25a8K3ru+5l2t1Nl
 Ey4gRGXY+kZnt2fM2Q7B3YcxdhngYIl2qDztfvT5rqWd28r5o5tU5Eh5OpKqKQzqZ3lM
 GtG2cr/rgpyFSThR1MiqqQ38iWGA/TGratuu9h1SwJKp8ADGNi4hfugPQOrYAg78lb/4
 qG+Q==
X-Gm-Message-State: ANhLgQ2RbcSH+c6bkp67Z97XDIpT/Wnt2yKvJhw/MtzcTR7ZWkFWbz2g
 eUX5ZjGkJ8pOp4qP7plJEi0DgpaK+KN6DeLOxQsgYA==
X-Google-Smtp-Source: ADFU+vupwcaZTQkPRKxSVKk4L6dmJBRaUeQwEQ3cxg0Xh3CXGalOFnJjnMiZqkOlGJesf+JGEXfteUgyqqZRDb2YChc=
X-Received: by 2002:a17:906:d209:: with SMTP id
 w9mr11790717ejz.315.1585311110459; 
 Fri, 27 Mar 2020 05:11:50 -0700 (PDT)
MIME-Version: 1.0
References: <1585306489-1220-1-git-send-email-f.suligoi@asem.it>
In-Reply-To: <1585306489-1220-1-git-send-email-f.suligoi@asem.it>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 27 Mar 2020 13:11:38 +0100
Message-ID: <CAEaD8JN3OL4TEDD8mP+t1E=hmCm=5bGoXs4D5XEG0qSWmxHcPg@mail.gmail.com>
Subject: Re: [PATCH] efi: add missed space in GRUB_EFI_GLOBAL_VARIABLE_GUID
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000098f55105a1d5010a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::533
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Mar 2020 12:11:58 -0000

--00000000000098f55105a1d5010a
Content-Type: text/plain; charset="UTF-8"

Could you explain why we would need this patch? It changes nothing AFAICT

On Fri, Mar 27, 2020, 12:01 Flavio Suligoi <f.suligoi@asem.it> wrote:

> Signed-off-by: Flavio Suligoi <f.suligoi@asem.it>
> ---
>  include/grub/efi/api.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index d6f4de1..937058d 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -1295,7 +1295,7 @@ struct grub_efi_runtime_services
>    (*convert_pointer) (grub_efi_uintn_t debug_disposition, void **address);
>
>  #define GRUB_EFI_GLOBAL_VARIABLE_GUID \
> -  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,
> 0x2B,0x8C }}
> +  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,
> 0x2B, 0x8C }}
>
>
>    grub_efi_status_t
> --
> 2.7.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000098f55105a1d5010a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Could you explain why we would need this patch? It change=
s nothing AFAICT</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Fri, Mar 27, 2020, 12:01 Flavio Suligoi &lt;<a href=3D"m=
ailto:f.suligoi@asem.it">f.suligoi@asem.it</a>&gt; wrote:<br></div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">Signed-off-by: Flavio Suligoi &lt;<a href=3D"mailto:=
f.suligoi@asem.it" target=3D"_blank" rel=3D"noreferrer">f.suligoi@asem.it</=
a>&gt;<br>
---<br>
=C2=A0include/grub/efi/api.h | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
index d6f4de1..937058d 100644<br>
--- a/include/grub/efi/api.h<br>
+++ b/include/grub/efi/api.h<br>
@@ -1295,7 +1295,7 @@ struct grub_efi_runtime_services<br>
=C2=A0 =C2=A0(*convert_pointer) (grub_efi_uintn_t debug_disposition, void *=
*address);<br>
<br>
=C2=A0#define GRUB_EFI_GLOBAL_VARIABLE_GUID \<br>
-=C2=A0 { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,=
 0x2B,0x8C }}<br>
+=C2=A0 { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,=
 0x2B, 0x8C }}<br>
<br>
<br>
=C2=A0 =C2=A0grub_efi_status_t<br>
-- <br>
2.7.4<br>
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

--00000000000098f55105a1d5010a--

