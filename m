Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEHyO-0006qw-Oe
	for mharc-grub-devel@gnu.org; Tue, 27 Jun 2023 19:19:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qEHyK-0006qc-Np
 for grub-devel@gnu.org; Tue, 27 Jun 2023 19:19:44 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qEHyI-0000yf-K8
 for grub-devel@gnu.org; Tue, 27 Jun 2023 19:19:44 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-3fa96fd79feso32959565e9.2
 for <grub-devel@gnu.org>; Tue, 27 Jun 2023 16:19:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687907980; x=1690499980;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=KGJJciar8Qd0yYxe4v5O24D6+P/SJbwkTrfh7qy01cU=;
 b=TADzvfHLrUAOnrUGULwcTMJwd8y0rxSRfJT4OIAT4D25/obHQTqW9HBZR1r70X8ZMO
 iCNVLx6d/73FQb3rPuzBF0fdvvCbdx9q80pSl/GynDMzGye36elEMQsvlUeJCENlaEw9
 kXWgXrAHZbV/mQZ2VxqZxOAaJTaLZjHzoaAeh5dlEIfYFMpqX2UyLv6USmXbsMpuKzsn
 9pfMp6TVIe8KPpXzvIhMgYPtC7R2cgtSndh67HpKJ1cIIXx2a1PmdcZegmSnLPxabdR2
 fsYQgOQic5u1mykKoj0m0v2e0AeKw7O70Xh/jgV3e91+S3a6i1BYqgfR+ykAb0ogJxGX
 gGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687907980; x=1690499980;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=KGJJciar8Qd0yYxe4v5O24D6+P/SJbwkTrfh7qy01cU=;
 b=VrU+fNnEoT38XrhxcyyyLqpXZw/DBl0jGnYfbshLqsrLnE3F+EueV+UmQnVg1UUtXN
 xgviFCH6d5CCJa3zda5S9zfD2UmOtYKX2uiIXFnderlApMQXLG0w1YBDpgrM2SDn6hhJ
 aD8y7N2XOrZP9itBJj6orIkztP96Yjck8j4zD7GiNucZaOxsX+5ZqYTq/SgmuEJraURk
 bfnraRpLKLb+dDGVnWaBGkf2rebe6DWX8USGfZBS41GEQqWCw8DK8XK2Mk2LmLVu1lOV
 So9wF7oTBsTYrXDQGUcvZbRhgJo5hjxQKK3X8LLVPHT4y5JrBirKTlS0iKBDeAP/zTB3
 B0VA==
X-Gm-Message-State: AC+VfDzeSZVSKKqFwi4wh3Oo0opobeQPdXeqtdOHA0IAdKl076YGIuhQ
 QA/8TxT+toUZpydeUmdsnYME9vn66I/U+aH+QCXB0NB+xUE=
X-Google-Smtp-Source: ACHHUZ4Ek6qPsERnizMLhwjIa4uLercF8kQDGx7yApCIs1QKzwMAQd+KG+W/qCkmNXjrPxJeo+2jNciQqFEiOWdlbjc=
X-Received: by 2002:a05:600c:acd:b0:3fa:9850:8b12 with SMTP id
 c13-20020a05600c0acd00b003fa98508b12mr4941668wmr.21.1687907979764; Tue, 27
 Jun 2023 16:19:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230627191852.17504-1-development@efficientek.com>
 <CAMj1kXGmSr1=X2_0f9yDfnXF6XeMSNVKV+Z5j2xF7W0DusnR6Q@mail.gmail.com>
In-Reply-To: <CAMj1kXGmSr1=X2_0f9yDfnXF6XeMSNVKV+Z5j2xF7W0DusnR6Q@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 28 Jun 2023 01:19:27 +0200
Message-ID: <CAEaD8JOUsCiAYKanDyK6Nnmp9=wkEqttHra08+orYs-Obj+Lbw@mail.gmail.com>
Subject: Re: [PATCH] efi: Print EFI status as hex number instead of uint
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000008c299705ff24b313"
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32e.google.com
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
X-List-Received-Date: Tue, 27 Jun 2023 23:19:46 -0000

--0000000000008c299705ff24b313
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 27 juin 2023, 22:47, Ard Biesheuvel <ardb@kernel.org> a =C3=A9crit =
:

> On Tue, 27 Jun 2023 at 21:19, Glenn Washburn
> <development@efficientek.com> wrote:
> >
> > EFI status codes are of different classes depending on the first byte a=
nd
> > all error status codes defined in appendix D of the main spec start fro=
m
> 1
> > and have the high bit set. When printing as a uint, the decimal is a ve=
ry
> > large number that needs have the high bit cleared get the spec error
> code.
> > This can be easily visually done by a human if the number is printed as
> hex.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/loader/efi/linux.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.=
c
> > index c1eef7c9865f..ca6f60519d73 100644
> > --- a/grub-core/loader/efi/linux.c
> > +++ b/grub-core/loader/efi/linux.c
> > @@ -234,7 +234,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr,
> grub_size_t size, char *args)
> >    status =3D b->start_image (image_handle, 0, NULL);
> >
> >    /* When successful, not reached */
> > -  grub_error (GRUB_ERR_BAD_OS, "start_image() returned %"
> PRIuGRUB_EFI_UINTN_T, status);
> > +  grub_error (GRUB_ERR_BAD_OS, "start_image() returned %"
> PRIxGRUB_EFI_UINTN_T, status);
>
> Maybe add the 0x prefix to the format string as well?
>

Agreed. Otherwise distinguishing old version with decimal and new with hex
from bug reports will be a problem

>
> >    grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
> >                        GRUB_EFI_BYTES_TO_PAGES
> (loaded_image->load_options_size));
> >  unload:
> > --
> > 2.34.1
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008c299705ff24b313
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 27 juin 2023, 22:47, Ard Biesheuvel &lt;<a hre=
f=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; a =C3=A9crit=C2=A0:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">On Tue, 27 Jun 2023 at 21:19, Glenn W=
ashburn<br>
&lt;<a href=3D"mailto:development@efficientek.com" target=3D"_blank" rel=3D=
"noreferrer">development@efficientek.com</a>&gt; wrote:<br>
&gt;<br>
&gt; EFI status codes are of different classes depending on the first byte =
and<br>
&gt; all error status codes defined in appendix D of the main spec start fr=
om 1<br>
&gt; and have the high bit set. When printing as a uint, the decimal is a v=
ery<br>
&gt; large number that needs have the high bit cleared get the spec error c=
ode.<br>
&gt; This can be easily visually done by a human if the number is printed a=
s hex.<br>
&gt;<br>
&gt; Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:development@effici=
entek.com" target=3D"_blank" rel=3D"noreferrer">development@efficientek.com=
</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/efi/linux.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux=
.c<br>
&gt; index c1eef7c9865f..ca6f60519d73 100644<br>
&gt; --- a/grub-core/loader/efi/linux.c<br>
&gt; +++ b/grub-core/loader/efi/linux.c<br>
&gt; @@ -234,7 +234,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, =
grub_size_t size, char *args)<br>
&gt;=C2=A0 =C2=A0 status =3D b-&gt;start_image (image_handle, 0, NULL);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 /* When successful, not reached */<br>
&gt; -=C2=A0 grub_error (GRUB_ERR_BAD_OS, &quot;start_image() returned %&qu=
ot; PRIuGRUB_EFI_UINTN_T, status);<br>
&gt; +=C2=A0 grub_error (GRUB_ERR_BAD_OS, &quot;start_image() returned %&qu=
ot; PRIxGRUB_EFI_UINTN_T, status);<br>
<br>
Maybe add the 0x prefix to the format string as well?<br></blockquote></div=
></div><div dir=3D"auto"><br></div><div dir=3D"auto">Agreed. Otherwise dist=
inguishing old version with decimal and new with hex from bug reports will =
be a problem=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">
<br>
&gt;=C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) loaded_image-&gt;load_=
options,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 GRUB_EFI_BYTES_TO_PAGES (loaded_image-&gt;load_options_size))=
;<br>
&gt;=C2=A0 unload:<br>
&gt; --<br>
&gt; 2.34.1<br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000008c299705ff24b313--

