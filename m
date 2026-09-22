Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1ABFAC982FA
	for <grub-devel@archiver.kernel.org>; Tue, 22 Sep 2026 14:33:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x91YI-0001l3-Tk; Tue, 22 Sep 2026 10:32:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1x91YH-0001kt-NQ
 for grub-devel@gnu.org; Tue, 22 Sep 2026 10:32:57 -0400
Received: from mail-ed2-x1b.google.com ([2a00:1450:4864:33::1b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1x91YF-0004oQ-UR
 for grub-devel@gnu.org; Tue, 22 Sep 2026 10:32:57 -0400
Received: by mail-ed2-x1b.google.com with SMTP id
 4fb4d7f45d1cf-6a803458ba0so5669321a12.0
 for <grub-devel@gnu.org>; Tue, 22 Sep 2026 07:32:55 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790087574; cv=none;
 d=google.com; s=arc-20260327;
 b=HUtwpXYYdNcdZbJiNmbyXa5avrhg1wsIeSbJXBekkcAb+SQrf/vSFOfedmpqgLJLVq
 E6SwRkg7uLwEdzV8+odKP4e5GqjkykWl7MMu4B0MRXWJghyEHVP8TnIG03P0izfCtp0b
 V7V5hNQPUyP/h+AXNf3aB5+VQoL+97AjruLo1jEC4yCBKXzbP8p12CypAZoBvm6NMbg/
 Bry3arXxJfLFfMJ1MsJ/OOO5/wO5JSFKuk/v+M4SGorgjGZ2XS8bBfVaV7TO4uEMOF/O
 oNOKZm8zp0eiKYMiymYIXOKa+koUg9/BMdS4gXVJzLemTPqeAb34ZAn63SQBBD2I7yI9
 soew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=iNHBNE92HsI8p9zLo0GK/GlqBoH1Bh7GO5K8Q762l6U=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=P0n4lagG6GCGTvRwgKKYKg/M1/hFtPVvOJBH+2SmKoFMuw0gDt1FmDEeljsLLAEgF2
 WZNa1QwHb84z+IN8wfbxcVnH3nEb7dWqNqMTbJ6S3yQiIqNS/Nm2E/tjoLcXWn3l0SpB
 zwW9fSMy4VUPz1SKNqWmlAFCt5743q6oqQlPAQFIPQBzwn6GPo+AVP2irZ0qxmwC7RA8
 S/bg8dtXrmE0DI5X5sXsu3BrIxhX9Vo/1RdEFLu7htKg+SQtVWe/KpWdvhi3lzQj+ZJP
 4KsLKgy+XdEyjjQFKuQsNpZKT6PHYeGoeoEzROgNMnSF0/FtfYnJ7ybbyEfGqHd1xC8a
 s1mQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1790087574; x=1790692374; darn=gnu.org;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iNHBNE92HsI8p9zLo0GK/GlqBoH1Bh7GO5K8Q762l6U=;
 b=hrA6sHwlG6sXMQx9X5gNgly5KOeiaJkrQJ++H3ovNa/ezY2D/Q+42Qx+MLXXHGZXLc
 mALew+RXiYJd9Jy25Gd3ULXDKeD0h4//AQr20TTmKa4X5YroigLhSRNXUiAS1Ch/4juf
 4izbnbDwqAsR150d5ChXip83Z3bwyd80W9zjXee9ifRGKZ0OlzRitkSAu/5NNE0Almf8
 OreJ7ji33UAnxq0ltRT25e9iRlPubmwmSS1ziSfp3iAC9ndJ93Cz8cTn1xRygUw3+JYg
 rbEL9cxcpI6g43ZeLuuWgSpiRQvpx927CLt0tYSgGFr6Ja7Z/dScMgPjfyjOZq0a0MVi
 BwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1790087574; x=1790692374;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iNHBNE92HsI8p9zLo0GK/GlqBoH1Bh7GO5K8Q762l6U=;
 b=QoLzHxuRxgN+kkKRHW2DOPVjDBZHKi3a7BvaQB5TquXxQjBFhsM+mEygSp8/4MffbX
 nTwIK1OWsQFlR1/LXHJCVlKdCb1l3/n02/j5Vv+3yE3FmbXV3r3X8H7Rj+5o1QD3SwlG
 3jUAZcrXEPHgt5unzz7FUoYE/RMLVFb/K4kWv/UVKMz18XvYUpqwMYWZobgbHHSdtM92
 J0x/Q9c5mmTb9CghzRYUuUtbuBdXJtHUAh8gIJSXQKHdsNTXEDRg/SXxcuYcZ8aDw9U6
 k5K0NiLhxd3wzWMF/aG4DbSsiQSipFNuMGZY31YEHt04M6YYT6GOELdCRgKIomip2RNQ
 srCA==
X-Gm-Message-State: AFuF++kMx+X2F8QboD0CJAyxqv+MezSKX9HP96JI2LFmjqG8I1oOeOBn
 5HpnUwa/FVtxCa+evHBsDpJRGIjx7OI+Usf7zaSTv0xDbLAxeFicStzt93P5yKUOqkPp6L89pN/
 /xhjOxpe9a8xxzxP9W1Lc96rVuNOCnWYDmmas
X-Gm-Gg: AYBFou1+nTA7VCGSvyJ+Wylay9LeLLlKElHeyswVkpTnwdJW7+Bm+Zft6O9FypWU6pC
 tjzGsaDROB1ZqgiBuU62ZHdmoDXFJ5nHao91Wb+azoIYMdR0W3Fr0SYoA5gc544/QHs51NdIDi1
 pQBzbxb2MJu7qsi2kcH5yWCAcfR01vrxnbIaqTYkhYF1kEwSChoSWHYmAdEPhh7jSRThF2AHLCJ
 vu9W+kNPoN8rbhGVCZzlff9w1eRhWSY5lGv49a5BZE5QDd8CJByladS5oYhxXyucY+hU5AswR2r
 JVtHX+L41VQLz1vrZUIZgsbj3WgOD/JsnbRc8fTPIJDe22FeTOYgK1o=
X-Received: by 2002:a17:907:e895:b0:c26:19e3:e982 with SMTP id
 a640c23a62f3a-c2a157fd031mr1205065866b.34.1790087573843; Tue, 22 Sep 2026
 07:32:53 -0700 (PDT)
MIME-Version: 1.0
References: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
In-Reply-To: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Sep 2026 17:32:42 +0300
X-Gm-Features: AcwNN1UWy5rlfqXSb5L0UkaxgX0o9IAYMrsdAWu3HoLT-i-3zflXHFRDirDLyj0
Message-ID: <CAEaD8JMzw82bOvh42wpeXvPbvr7198OpzvPWnMUo_NTGaVuKag@mail.gmail.com>
Subject: Re: Delete GRUB 6.18. And give back GRUB 0.97!
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:33::1b;
 envelope-from=phcoder@gmail.com; helo=mail-ed2-x1b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============5016369787035557396=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5016369787035557396==
Content-Type: multipart/alternative; boundary="000000000000f4b2dd065c133da6"

--000000000000f4b2dd065c133da6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

1) menu.lst config is still supported
2) insmod's are optional except for partmap
3) you don't have to use grub-mkconfig. In fact I use manual grub.cfg on my
machine. Then your grub.cfg could look like
root=3Dhd0,1
linux /boot/vmlinuz root=3Dsda1
initrd /boot/initrd
boot

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 22 sept. 2026, 15:21, Kavish Jain <kavishoffical20@gmail.com> a
=C3=A9crit :

> Hello GRUB Maintainers,
>
> I am from Chittorgarh, Kavish Jain. Developer of InfinityOS 11.0 and 12.0=
.
>
> GRUB 2.12 / 6.18 is 412 lines, always gives grub rescue>.
>
> We want simple like GRUB 0.97:
>
> timeout 5
> kernel /boot/vmlinuz
> initrd /boot/initrd
>
> That was 50 bytes and 0% rescue. Please bring back menu.lst simplicity,
> or we are moving to SYSLINUX permanently.
>
> - No insmod
> - No search --fs-uuid
> - No DO NOT EDIT THIS FILE
>
> Thank You,
> Kavish Jain, Official.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f4b2dd065c133da6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">1) menu.lst config is still supported=
=C2=A0</div><div dir=3D"auto">2) insmod&#39;s are optional except for partm=
ap</div><div dir=3D"auto">3) you don&#39;t have to use grub-mkconfig. In fa=
ct I use manual grub.cfg on my machine. Then your grub.cfg could look like<=
/div><div dir=3D"auto">root=3Dhd0,1</div><div dir=3D"auto">linux /boot/vmli=
nuz root=3Dsda1</div><div dir=3D"auto">initrd /boot/initrd</div><div dir=3D=
"auto">boot</div><div dir=3D"auto"><br></div><div data-smartmail=3D"gmail_s=
ignature" dir=3D"auto">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>=
</div><br><div class=3D"gmail_quote gmail_quote_container" dir=3D"auto"><di=
v dir=3D"ltr" class=3D"gmail_attr">Le mar. 22 sept. 2026, 15:21, Kavish Jai=
n &lt;<a href=3D"mailto:kavishoffical20@gmail.com">kavishoffical20@gmail.co=
m</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div =
dir=3D"auto">Hello GRUB Maintainers,<div dir=3D"auto"><br></div><div dir=3D=
"auto">I am from Chittorgarh, Kavish Jain. Developer of InfinityOS 11.0 and=
 12.0.</div><div dir=3D"auto"><br></div><div dir=3D"auto">GRUB 2.12 / 6.18 =
is 412 lines, always gives grub rescue&gt;.</div><div dir=3D"auto"><br></di=
v><div dir=3D"auto">We want simple like GRUB 0.97:</div><div dir=3D"auto"><=
br></div><div dir=3D"auto">timeout 5</div><div dir=3D"auto">kernel /boot/vm=
linuz</div><div dir=3D"auto">initrd /boot/initrd</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">That was 50 bytes and 0% rescue. Please bring back=
 menu.lst simplicity,</div><div dir=3D"auto">or we are moving to SYSLINUX p=
ermanently.</div><div dir=3D"auto"><br></div><div dir=3D"auto">- No insmod<=
/div><div dir=3D"auto">- No search --fs-uuid</div><div dir=3D"auto">- No DO=
 NOT EDIT THIS FILE</div><div dir=3D"auto"><br></div><div dir=3D"auto">Than=
k You,</div><div dir=3D"auto">Kavish Jain, Official.</div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div>

--000000000000f4b2dd065c133da6--


--===============5016369787035557396==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5016369787035557396==--

