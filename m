Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CAEC0E77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 17:33:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOKOh-0003uV-Ct; Thu, 19 Dec 2024 12:33:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tOKOf-0003tr-Tz
 for grub-devel@gnu.org; Thu, 19 Dec 2024 12:33:13 -0500
Received: from mail-yb1-xb32.google.com ([2607:f8b0:4864:20::b32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tOKOd-00012W-Mv
 for grub-devel@gnu.org; Thu, 19 Dec 2024 12:33:13 -0500
Received: by mail-yb1-xb32.google.com with SMTP id
 3f1490d57ef6-e3988fdb580so875142276.2
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 09:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1734629590; x=1735234390; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=5FqMp3ohZPh+v56IxGEOc+Uli0gnRBH9brIartxCris=;
 b=SJH1dByHC1pHvOIVpDoYvfiK1B9uarQWw+VvAnbHIHnSMwarlJxL+B3o3lZdclhSJQ
 8pta064EvBb8VfSrjt0pnmPUUBUvF2O2hFmxBC7WIXZS2dbxN0vywbg+RWCDy5AeX4zU
 O5NgTKZdzjqD7U2ki/xvi8H0VjordRZOUfAZxzYjMQu/Qf24il7MmTrzhCF8NVt2ALlV
 q3dSBR4cgRcNGtVGbnKkJ3G5Gp9UyQPrSSNCNOtiigjzQz+1oqTBHFY8VZJ5G8FJwiDW
 Q9i4ECz+oKSKyyK2jsJjVEMADl5EDMFr0WP6VJIfbr+X1nhA1K/Jk0zxDLk4SwiaJYsR
 /wuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734629590; x=1735234390;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5FqMp3ohZPh+v56IxGEOc+Uli0gnRBH9brIartxCris=;
 b=tMX79qZYx9sCrP6+o0JmDmZCd5GZA59q8m9OeycCk/+g2ONzNkLOeWKjTQI/pmtBI7
 faHbxnNyOWk0OcOkT/QOjJc+tbIdH1l9uhHBj0AV1/LEQgNHzH6EzwYsWm+ktxU/dVp4
 DCWPi+o8gxx0UguhsDviTMeCBdoFb9ei3kN9nil8l9qQQfm/hVr4VBZLl70GuDdDdzuw
 qN0djvr3FKZGazktIjEWmCbGXWABs1ZMN54AFWPkunKR6c2HSRu3xQrNwFA8ZTgDNkgo
 ltzyDFXs2VEhZpVk5+x3anwoP25UAeugbEFd5FvaW7GumtGcSLKMEo0Dgna+Pb+uSeEs
 oH0A==
X-Gm-Message-State: AOJu0YxZ1SvI1aa5p5G8PrT+kZ6jFeNdkw2B0mMISBPfKGDpM68qfF0t
 WgLMqu5QbjYVEtOmIC6r8MVses5kb00ZPGnGe/QJXD/BUPPnYkHIZKz9ckOH83FLP6+F6Cu3y1d
 qiDauZDorrY+DDweoHTfmLoDGr0Swzg==
X-Gm-Gg: ASbGncvtB50gSL8Nnog5pir1W9mM6/DOZeXynD91Pa2SKllwRotVes4lJoJwDyI9O3+
 UFqBoKZdYpQk9CU4atVfxnWuLrv27x1wrEZd9po6l
X-Google-Smtp-Source: AGHT+IG8ArAx3sOQuOznmfq6rOP01jiOZEFbKoIPVxKZNEkTAHUi3X+2aooEM3E4E/AmDQQos6gbys6A3G2a2O28D3k=
X-Received: by 2002:a05:6902:2413:b0:e39:9764:4f62 with SMTP id
 3f1490d57ef6-e53764db5aemr3758170276.10.1734629589975; Thu, 19 Dec 2024
 09:33:09 -0800 (PST)
MIME-Version: 1.0
References: <20241128184142.270109-1-adhamilt@gmail.com>
In-Reply-To: <20241128184142.270109-1-adhamilt@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 19 Dec 2024 11:32:59 -0600
Message-ID: <CA+04=Dbv4Z7D8u99JKr=7d17WfSrovSPTxS8LCXGmKhJCD3kpQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] Implement virtio-net Driver Support
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::b32;
 envelope-from=adhamilt@gmail.com; helo=mail-yb1-xb32.google.com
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
Content-Type: multipart/mixed; boundary="===============7750259243649283807=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7750259243649283807==
Content-Type: multipart/alternative; boundary="0000000000008709aa0629a2ec62"

--0000000000008709aa0629a2ec62
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Any interest in this patch set?

Thanks,
Andrew

On Thu, Nov 28, 2024 at 12:42=E2=80=AFPM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Implement a virtio-net driver (using an in-built virtio-pci
> driver) to allow GRUB to have network support in virtual
> environments such as Qemu without a dependency on the BIOS,
> UEFI, etc. This provides a virtio-net driver implementation
> targetting the 1.x virtio specification (using just the
> minimal required features of the specification to get this
> working in GRUB).
>
> Also add a net_http_transfer_test to provide an integration
> test of the new driver running under Qemu and also exercise
> some of the network stack code as well.
>
> Right now this implementation has been tested on i386-pc and
> x86_64-efi, so the module is only built for those architectures.
> With additional architecture testing, this can likely be enabled
> on other configurations as well.
>
> For the user perspective, this patch will provide GRUB network
> capability in a wider variety of virtualized configurations. It
> will also improve test coverage of the network code in GRUB. This
> driver should provide a basis for building upon this initial small
> test for the network code in the future.
>
> Andrew Hamilton (3):
>   docs: Document Module virtionet
>   net: Implement virtio-net Driver for Qemu in GRUB
>   tests: Add net_http_transfer_test
>
>  .gitignore                               |    2 +
>  Makefile.util.def                        |   12 +
>  docs/grub.texi                           |   16 +
>  grub-core/Makefile.core.def              |   12 +
>  grub-core/net/drivers/virtio/virtionet.c | 1000 ++++++++++++++++++++++
>  tests/net_http_transfer_test.in          |  107 +++
>  tests/util/grub-shell.in                 |    3 +
>  tests/util/qemu-linkup.in                |   21 +
>  8 files changed, 1173 insertions(+)
>  create mode 100644 grub-core/net/drivers/virtio/virtionet.c
>  create mode 100755 tests/net_http_transfer_test.in
>  create mode 100755 tests/util/qemu-linkup.in
>
> --
> 2.39.5
>
>

--0000000000008709aa0629a2ec62
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Any interest in this patch set?</div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew=C2=A0</div>=
<div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" =
class=3D"gmail_attr">On Thu, Nov 28, 2024 at 12:42=E2=80=AFPM Andrew Hamilt=
on &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">Implement a virtio-net driver (=
using an in-built virtio-pci<br>
driver) to allow GRUB to have network support in virtual <br>
environments such as Qemu without a dependency on the BIOS,<br>
UEFI, etc. This provides a virtio-net driver implementation<br>
targetting the 1.x virtio specification (using just the <br>
minimal required features of the specification to get this<br>
working in GRUB).<br>
<br>
Also add a net_http_transfer_test to provide an integration<br>
test of the new driver running under Qemu and also exercise<br>
some of the network stack code as well.<br>
<br>
Right now this implementation has been tested on i386-pc and<br>
x86_64-efi, so the module is only built for those architectures.<br>
With additional architecture testing, this can likely be enabled<br>
on other configurations as well.<br>
<br>
For the user perspective, this patch will provide GRUB network<br>
capability in a wider variety of virtualized configurations. It<br>
will also improve test coverage of the network code in GRUB. This<br>
driver should provide a basis for building upon this initial small<br>
test for the network code in the future.<br>
<br>
Andrew Hamilton (3):<br>
=C2=A0 docs: Document Module virtionet<br>
=C2=A0 net: Implement virtio-net Driver for Qemu in GRUB<br>
=C2=A0 tests: Add net_http_transfer_test<br>
<br>
=C2=A0.gitignore=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A012 +<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A016 +<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A012 +<br>
=C2=A0grub-core/net/drivers/virtio/virtionet.c | 1000 +++++++++++++++++++++=
+<br>
=C2=A0tests/<a href=3D"http://net_http_transfer_test.in" rel=3D"noreferrer"=
 target=3D"_blank">net_http_transfer_test.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 |=C2=A0 107 +++<br>
=C2=A0tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer" target=
=3D"_blank">grub-shell.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +<br>
=C2=A0tests/util/<a href=3D"http://qemu-linkup.in" rel=3D"noreferrer" targe=
t=3D"_blank">qemu-linkup.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 =C2=A021 +<br>
=C2=A08 files changed, 1173 insertions(+)<br>
=C2=A0create mode 100644 grub-core/net/drivers/virtio/virtionet.c<br>
=C2=A0create mode 100755 tests/<a href=3D"http://net_http_transfer_test.in"=
 rel=3D"noreferrer" target=3D"_blank">net_http_transfer_test.in</a><br>
=C2=A0create mode 100755 tests/util/<a href=3D"http://qemu-linkup.in" rel=
=3D"noreferrer" target=3D"_blank">qemu-linkup.in</a><br>
<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div>

--0000000000008709aa0629a2ec62--


--===============7750259243649283807==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7750259243649283807==--

