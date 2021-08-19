Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mGlPY-000843-LP
	for mharc-grub-devel@gnu.org; Thu, 19 Aug 2021 13:01:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjsbeaton@gmail.com>)
 id 1mGlPX-00083q-0s
 for grub-devel@gnu.org; Thu, 19 Aug 2021 13:00:59 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536]:36432)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mjsbeaton@gmail.com>)
 id 1mGlPU-00074g-7U
 for grub-devel@gnu.org; Thu, 19 Aug 2021 13:00:57 -0400
Received: by mail-ed1-x536.google.com with SMTP id b7so9879643edu.3
 for <grub-devel@gnu.org>; Thu, 19 Aug 2021 10:00:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=dMYoE/Wu14DTHmutc9Tiav36O6pNTtFNMeff2OX2frw=;
 b=YgFp+M1oUIT6Mqh+CCOxFx6udJYXi3Ns4AOe7x22KiSDfPBAnDEGqYVKmdX+Y1Cjhf
 zfw14pijA2dwv+YVsZ0WjhyfsVu39bB9sRLyu7iCCJy7l4S2cDFCLPFAUH1lEB+klfh+
 qaoaDlKEDCBjOaK/JuLCk1npZtlogisyAvlcRECtXG2hZlqru2mz62/YPksLgu26/8fR
 Pt9CX298fUVgBLb2xqTQpEd9s7lUeXwoOjyo8vu4/iimqFeBrU3zt3Y8npd3tZwB1EJY
 ZJceSeHwrVsZSn8JV0BXTktcZbPob/R7jKD63ALmGj5NGax1PllKC2ixkRA24JpwQmbA
 P5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=dMYoE/Wu14DTHmutc9Tiav36O6pNTtFNMeff2OX2frw=;
 b=QlxKkLjVvA5vqxI427f44toBAnwLa6Xq1Avh2l1No2r9UCSeq3nX1HJ/k+HJKCWtl9
 DuK4w8s3ZRCZZkcm0sYoOF+UN1F5s7o1HcHo1KPXNLuloFrPaNCtkRpSXmHSj6uMyDNx
 CkQ5Zrc2uOYC2NpHwFht2prWKjyt65t58yUIccbRRAUa7jvXZqygzhZg9lV8P26Gg4jN
 bDc/9aJCT0ZhyRgWPropoX+xlTV6B8d4XzNCJfTgnvXG03LBttgm7ioGpD31Z+Lyrp46
 Aux0LJRKzeb7d5ZcA6axyLKHemkVeIXkTnkjSNoaRA+t5KHNxNYxJ56GQ+3CC4dD9S54
 pAuQ==
X-Gm-Message-State: AOAM532pLDkIicPFZYJMd90V6GO6TfH5X1VpJqlEkxLgNkpO9zj8WemC
 4vZ1SZhUAQMYtrm0K659h2Fz2HDZH8tKkOr0rcxL8MlPgNA=
X-Google-Smtp-Source: ABdhPJxMIf8CC+K0ypKXxJTMpcdzJSsrEeDWRqMj+92ywTPcTsLtCLEaNN2yRw6/H6l7Xmxvl//gqE+lg0+wTn970m8=
X-Received: by 2002:a50:998f:: with SMTP id m15mr17114075edb.193.1629392451546; 
 Thu, 19 Aug 2021 10:00:51 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.90.1629302424.4936.grub-devel@gnu.org>
In-Reply-To: <mailman.90.1629302424.4936.grub-devel@gnu.org>
From: Mike Beaton <mjsbeaton@gmail.com>
Date: Thu, 19 Aug 2021 18:00:40 +0100
Message-ID: <CAHzAAWQrX-G1rX0UNPUuDXj+=mcKQRkMyQ3Xfzy4B+6o8RvjRw@mail.gmail.com>
Subject: Re: blscfg module $early_initrd and $default_kernelopts variables
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000046310305c9ec7e22"
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mjsbeaton@gmail.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 19 Aug 2021 17:00:59 -0000

--00000000000046310305c9ec7e22
Content-Type: text/plain; charset="UTF-8"

Dear Javier,

Many thanks for your very helpful answer.

With regards to whether $default_kernelopts is still used, it is definitely
still used in CentOS 8 - wider than that I cannot yet report.

I will attempt to look for a more appropriate forum for discussion!

Mike

---------- Forwarded message ----------
> From: Javier Martinez Canillas <javier@dowhile0.org>
> To: The development of GNU GRUB <grub-devel@gnu.org>, mjsbeaton@gmail.com
> Cc:
> Bcc:
> Date: Wed, 18 Aug 2021 09:03:15 +0200
> Subject: Re: blscfg module $early_initrd and $default_kernelopts variables
> Hello Mike,
>
> On Wed, Aug 11, 2021 at 3:17 PM Mike Beaton <mjsbeaton@gmail.com> wrote:
> >
> > I was wondering if anybody could possibly help out and clarify, is there
> any official documentation around the existence, and correct use, of the
> blscfg $early_initrd and $default_kernelopts variables?
> >
>
> The blscfg module is not in upstream GRUB yet and it's only present in
> the downstream package of some distros (e.g: Fedora Linux, Endless
> OS). The mailing list is not a proper venue to discuss downstream
> specific features and instead should be reported for your distribution
> (i.e: Fedora's bugzilla).
>
> >
> https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L764
>
> This variable is not used anymore and is only there for backward
> compatibility. Now in Fedora the kernel command line parameter is
> stored in the BLS snippets instead.
>
> >
> https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L788
> >
>
> The goal of this variable was to support the
> GRUB_EARLY_INITRD_LINUX_CUSTOM option in /etc/default/grub, and so the
> /etc/grub.d/10_linux script looks at this and sets the early_initrd
> variable. So the use should be to set that option and then run
> grub2-mkconfig as you would do on a non-BLS setup.
>
> But I believe that instead the correct way should be for the BLS
> snippet created to contain two devicetree options, and drop the
> $early_initrd variable as well.
>
> Best regards,
> Javier
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000046310305c9ec7e22
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Dear Javier,</div><div><br></div><div>Many thanks for=
 your very helpful=C2=A0answer.</div><div><br></div><div>With regards to wh=
ether $default_kernelopts is still used, it is definitely still used in Cen=
tOS 8 - wider than that I cannot yet report.</div><div><br></div><div>I wil=
l attempt to look for a more appropriate forum for discussion!</div><div><b=
r></div><div>Mike</div><div dir=3D"ltr"><br></div><div class=3D"gmail_quote=
"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex">---------- Forwarded me=
ssage ----------<br>From:=C2=A0Javier Martinez Canillas &lt;<a href=3D"mail=
to:javier@dowhile0.org" target=3D"_blank">javier@dowhile0.org</a>&gt;<br>To=
:=C2=A0The development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org=
" target=3D"_blank">grub-devel@gnu.org</a>&gt;, <a href=3D"mailto:mjsbeaton=
@gmail.com" target=3D"_blank">mjsbeaton@gmail.com</a><br>Cc:=C2=A0<br>Bcc:=
=C2=A0<br>Date:=C2=A0Wed, 18 Aug 2021 09:03:15 +0200<br>Subject:=C2=A0Re: b=
lscfg module $early_initrd and $default_kernelopts variables<br>Hello Mike,=
<br>
<br>
On Wed, Aug 11, 2021 at 3:17 PM Mike Beaton &lt;<a href=3D"mailto:mjsbeaton=
@gmail.com" target=3D"_blank">mjsbeaton@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; I was wondering if anybody could possibly help out and clarify, is the=
re any official documentation around the existence, and correct use, of the=
 blscfg $early_initrd and $default_kernelopts variables?<br>
&gt;<br>
<br>
The blscfg module is not in upstream GRUB yet and it&#39;s only present in<=
br>
the downstream package of some distros (e.g: Fedora Linux, Endless<br>
OS). The mailing list is not a proper venue to discuss downstream<br>
specific features and instead should be reported for your distribution<br>
(i.e: Fedora&#39;s bugzilla).<br>
<br>
&gt; <a href=3D"https://github.com/rhboot/grub2/blob/fedora-35/grub-core/co=
mmands/blscfg.c#L764" rel=3D"noreferrer" target=3D"_blank">https://github.c=
om/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L764</a><br>
<br>
This variable is not used anymore and is only there for backward<br>
compatibility. Now in Fedora the kernel command line parameter is<br>
stored in the BLS snippets instead.<br>
<br>
&gt; <a href=3D"https://github.com/rhboot/grub2/blob/fedora-35/grub-core/co=
mmands/blscfg.c#L788" rel=3D"noreferrer" target=3D"_blank">https://github.c=
om/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L788</a><br>
&gt;<br>
<br>
The goal of this variable was to support the<br>
GRUB_EARLY_INITRD_LINUX_CUSTOM option in /etc/default/grub, and so the<br>
/etc/grub.d/10_linux script looks at this and sets the early_initrd<br>
variable. So the use should be to set that option and then run<br>
grub2-mkconfig as you would do on a non-BLS setup.<br>
<br>
But I believe that instead the correct way should be for the BLS<br>
snippet created to contain two devicetree options, and drop the<br>
$early_initrd variable as well.<br>
<br>
Best regards,<br>
Javier<br><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--00000000000046310305c9ec7e22--

