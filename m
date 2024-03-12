Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C32A9C54E66
	for <grub-devel@archiver.kernel.org>; Tue, 12 Mar 2024 08:03:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rjx64-00081z-1K; Tue, 12 Mar 2024 04:02:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yong.huang@smartx.com>)
 id 1rjx5i-0007xQ-II
 for grub-devel@gnu.org; Tue, 12 Mar 2024 04:02:34 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yong.huang@smartx.com>)
 id 1rjx5e-0004YP-Gw
 for grub-devel@gnu.org; Tue, 12 Mar 2024 04:02:29 -0400
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-1dc3b4b9b62so31375815ad.1
 for <grub-devel@gnu.org>; Tue, 12 Mar 2024 01:00:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartx-com.20230601.gappssmtp.com; s=20230601; t=1710230422; x=1710835222;
 darn=gnu.org; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=0PpVj42p/iH1HtTudGZd/NWg2g4G3F9FTHZ5hSfQU34=;
 b=RNIgcGO7aCRXvBwO7fJx35MXACKD1V6aWGMIp4A94qRjsV801P9Ex+A8Z52lNss0ci
 iAaGZHC0We91j7k//r/assmpMgKRCSFrOqR71bhYsDmOGOo0Cr/QG3e54aaCzmSuok1m
 gcQG80Qu0vps6BuU6u9E4ZM7IJi4k6DTOvr1ICbIhddg4bjs435Dxrrf2Jw2NmHXgLHx
 SMT5Ffw3i24gFEPYgZNm2ZhOIaU3vCOLLK1kpbgUVlBaeFotX7mVzz8QvvuC5Y0amhXQ
 JrtQkmjjL+1Ox3zYkGI94C5/pt2brCepW6DkieXdP5Nhz1MWIuUqkMMxd3IKvXrJSYpi
 tTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710230422; x=1710835222;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0PpVj42p/iH1HtTudGZd/NWg2g4G3F9FTHZ5hSfQU34=;
 b=lWRbO4vW7D23YEgtYXre+DW9RPjxXot2aRNQ72FUQwCPdd4LYyLi8SFT8RPkEkqLGS
 53+rT17CisISQqV9lGNNdgjPTuc6V/eRv/NqeLpEa9FSuKUUFBQOkcCouu4AX3Ifr8KC
 i47WT5cabW6VsfXYpebg0400AbqS8iCKvDNa3aq8u+ooaxQcEm4/czm3zZBCTMNu6hfx
 uWVI4yn/sTFSG/FYuK9WQjW7hwdffBZGH5uylXgwf8dXLlH1Qy2RPmduZTMPKFLTfyHB
 fsZ6bo9FaQ2nOuR8rxvzk09R/VVKnA99+TMOCCuuQWv4aDk7rkV/xDNhsYQVB2ZNurFW
 YM4Q==
X-Gm-Message-State: AOJu0YxaJvZWsEkczZX2jco8HoOmR0uSsu/v6PpJcRMq6Tqk2VIdrGzw
 sOmaVGW9jLFsvMefHHAtFoTTz5nikfTfzonKoOW0THGylcZChvGPC6/Y61NSl6AttfpK3GKv3kp
 qeyO5Umkq5WwhVkCy3VbN6zw4US2Sh1vK/UW4lg==
X-Google-Smtp-Source: AGHT+IHn1+IW+E0IXM3aZgX7fKWXRrEtDw62HTp/grKEyYsaBlaERSDJjuuCZlLuERQyLRnln+LBVsNuB6Ji36oWnfQ=
X-Received: by 2002:a17:903:11ce:b0:1db:ea2b:d2c4 with SMTP id
 q14-20020a17090311ce00b001dbea2bd2c4mr12491916plh.15.1710230418418; Tue, 12
 Mar 2024 01:00:18 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1710208174.git.yong.huang@smartx.com>
 <20240312072825.qpzbxyxxssh4vvxc@GaryLaptop>
In-Reply-To: <20240312072825.qpzbxyxxssh4vvxc@GaryLaptop>
From: Yong Huang <yong.huang@smartx.com>
Date: Tue, 12 Mar 2024 16:00:02 +0800
Message-ID: <CAK9dgmbbDaFfNBax6+1MOrjD=Fds3S_zG+Z+iOhjokVc_b29RA@mail.gmail.com>
Subject: Re: [PATCH RFC 0/2] use confidential computing provisioned secrets
 for disk decryption
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 James Bottomley <jejb@linux.ibm.com>
Received-SPF: none client-ip=2607:f8b0:4864:20::62c;
 envelope-from=yong.huang@smartx.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============5557050055984546426=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5557050055984546426==
Content-Type: multipart/alternative; boundary="000000000000930b570613720c5b"

--000000000000930b570613720c5b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 12, 2024 at 3:28=E2=80=AFPM Gary Lin <glin@suse.com> wrote:

> On Tue, Mar 12, 2024 at 11:03:17AM +0800, Hyman Huang wrote:
> Hi Hyman,
>
> > This patchset aims to supplement James's previous work, please refer to
> > the following link for details:
> > https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00257.html
> >
> > The alterations listed below were made in light of earlier research:
> > 1. As Glenn advised, remove the first commit ([PATCH v3 1/3] cryptodisk=
:
> >    make the password getter and additional argument to recover_key) whi=
le
> >    maintaining the original recover key function declaration.
> >
> > 2. To decrypt the disk, use the password that was retrieved from the EF=
I
> >    secret area and store it in the key_data field of the
> >    grub_cryptomount_args_t. Then, pass the password to the
> >    grub_cryptodisk_scan_device function.
> >
> > 3. Modify the put method's function definition in struct
> >    grub_secret_entry, and use grub_errno to log method errors.
> >
> > We uploaded this series with the intention of receiving feedback, as
> > the title suggests. Any suggestions and feedback regarding this patchse=
t
> > are welcom.
> >
> I'm working on disk unlocking with TPM2 and it's a bit similar to your
> work. Here is my v9 patchset:
> https://lists.gnu.org/archive/html/grub-devel/2024-02/msg00007.html
>
> The original patch author, Herman, introduced the key protectors
> framework, and it may be useful in your case:
>
I take it that the AMD SEV secret inject can be implemented using
the key protector framework feature once it's ready?


>
> - key protectors framework
>   https://lists.gnu.org/archive/html/grub-devel/2024-02/msg00014.html
> - cryptodisk change
>   https://lists.gnu.org/archive/html/grub-devel/2024-02/msg00016.html


So, Should I post version 2 and rebase on the patchset then?


>
> - TPM2 key protector
>   https://lists.gnu.org/archive/html/grub-devel/2024-02/msg00017.html
>
> In short, it unlocks the disk with the commands like this:
>
>   tpm2_key_protector_init --tpm2key=3D(hd0,gpt1)/efi/grub2/sealed-1.tpm
>   cryptomount -u <PART1_UUID> -P tpm2
>
> Maybe we can work together to support various disk unlocking mechanisms.
>

Sure, of course, yes.


> Cheers,
>
> Gary Lin
>
> > Thanks,
> >
> > Yong
> >
> > Hyman Huang (2):
> >   cryptodisk: add OS provided secret support
> >   efi: Add API for retrieving the EFI secret for cryptodisk
> >
> >  grub-core/Makefile.core.def    |   8 +++
> >  grub-core/disk/cryptodisk.c    |  49 ++++++++++++-
> >  grub-core/disk/efi/efisecret.c | 123 +++++++++++++++++++++++++++++++++
> >  include/grub/cryptodisk.h      |  14 ++++
> >  include/grub/efi/api.h         |  15 ++++
> >  5 files changed, 206 insertions(+), 3 deletions(-)
> >  create mode 100644 grub-core/disk/efi/efisecret.c
> >
> > --
> > 2.39.3
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>

Thanks for the comments, :)

Yong

--=20
Best regards

--000000000000930b570613720c5b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:&quot;comic sans ms&quot;,sans-serif"><br></div></div><br><div cla=
ss=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Mar 12, 20=
24 at 3:28=E2=80=AFPM Gary Lin &lt;<a href=3D"mailto:glin@suse.com">glin@su=
se.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;borde=
r-left-color:rgb(204,204,204);padding-left:1ex">On Tue, Mar 12, 2024 at 11:=
03:17AM +0800, Hyman Huang wrote:<br>
Hi Hyman,<br>
<br>
&gt; This patchset aims to supplement James&#39;s previous work, please ref=
er to<br>
&gt; the following link for details:<br>
&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00=
257.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archiv=
e/html/grub-devel/2020-12/msg00257.html</a><br>
&gt; <br>
&gt; The alterations listed below were made in light of earlier research:<b=
r>
&gt; 1. As Glenn advised, remove the first commit ([PATCH v3 1/3] cryptodis=
k:<br>
&gt;=C2=A0 =C2=A0 make the password getter and additional argument to recov=
er_key) while<br>
&gt;=C2=A0 =C2=A0 maintaining the original recover key function declaration=
.<br>
&gt; <br>
&gt; 2. To decrypt the disk, use the password that was retrieved from the E=
FI<br>
&gt;=C2=A0 =C2=A0 secret area and store it in the key_data field of the<br>
&gt;=C2=A0 =C2=A0 grub_cryptomount_args_t. Then, pass the password to the<b=
r>
&gt;=C2=A0 =C2=A0 grub_cryptodisk_scan_device function.<br>
&gt; <br>
&gt; 3. Modify the put method&#39;s function definition in struct<br>
&gt;=C2=A0 =C2=A0 grub_secret_entry, and use grub_errno to log method error=
s.<br>
&gt; <br>
&gt; We uploaded this series with the intention of receiving feedback, as<b=
r>
&gt; the title suggests. Any suggestions and feedback regarding this patchs=
et<br>
&gt; are welcom. <br>
&gt; <br>
I&#39;m working on disk unlocking with TPM2 and it&#39;s a bit similar to y=
our<br>
work. Here is my v9 patchset:<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-02/msg00007.h=
tml" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive/htm=
l/grub-devel/2024-02/msg00007.html</a><br>
<br>
The original patch author, Herman, introduced the key protectors<br>
framework, and it may be useful in your case:<br></blockquote><div><div cla=
ss=3D"gmail_default" style=3D"font-family:&quot;comic sans ms&quot;,sans-se=
rif"></div><div class=3D"gmail_default" style=3D"font-family:&quot;comic sa=
ns ms&quot;,sans-serif">I take it that the AMD SEV secret inject can be imp=
lemented using</div><div class=3D"gmail_default" style=3D"font-family:&quot=
;comic sans ms&quot;,sans-serif">the key protector framework feature once i=
t&#39;s ready?<br></div></div><div>=C2=A0</div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-s=
tyle:solid;border-left-color:rgb(204,204,204);padding-left:1ex">
<br>
- key protectors framework<br>
=C2=A0 <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-02/msg=
00014.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/arch=
ive/html/grub-devel/2024-02/msg00014.html</a><br>
- cryptodisk change<br>
=C2=A0 <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-02/msg=
00016.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/arch=
ive/html/grub-devel/2024-02/msg00016.html</a></blockquote><div><br></div><d=
iv><span class=3D"gmail_default"><font face=3D"comic sans ms, sans-serif">S=
o, Should I post version 2 and rebase on the patchset then?=C2=A0</font></s=
pan></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;border-le=
ft-color:rgb(204,204,204);padding-left:1ex"><br>
- TPM2 key protector<br>
=C2=A0 <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2024-02/msg=
00017.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/arch=
ive/html/grub-devel/2024-02/msg00017.html</a><br>
<br>
In short, it unlocks the disk with the commands like this:<br>
<br>
=C2=A0 tpm2_key_protector_init --tpm2key=3D(hd0,gpt1)/efi/grub2/sealed-1.tp=
m<br>
=C2=A0 cryptomount -u &lt;PART1_UUID&gt; -P tpm2<br>
<br>
Maybe we can work together to support various disk unlocking mechanisms.<br=
></blockquote><div><br></div><div><div class=3D"gmail_default" style=3D"fon=
t-family:&quot;comic sans ms&quot;,sans-serif">Sure, of course, yes.</div><=
/div><div class=3D"gmail_default" style=3D"font-family:&quot;comic sans ms&=
quot;,sans-serif"><br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;border-l=
eft-color:rgb(204,204,204);padding-left:1ex">
<br>
Cheers,<br>
<br>
Gary Lin<br>
<br>
&gt; Thanks,<br>
&gt; <br>
&gt; Yong<br>
&gt; <br>
&gt; Hyman Huang (2):<br>
&gt;=C2=A0 =C2=A0cryptodisk: add OS provided secret support<br>
&gt;=C2=A0 =C2=A0efi: Add API for retrieving the EFI secret for cryptodisk<=
br>
&gt; <br>
&gt;=C2=A0 grub-core/Makefile.core.def=C2=A0 =C2=A0 |=C2=A0 =C2=A08 +++<br>
&gt;=C2=A0 grub-core/disk/cryptodisk.c=C2=A0 =C2=A0 |=C2=A0 49 ++++++++++++=
-<br>
&gt;=C2=A0 grub-core/disk/efi/efisecret.c | 123 +++++++++++++++++++++++++++=
++++++<br>
&gt;=C2=A0 include/grub/cryptodisk.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 14 ++++<br=
>
&gt;=C2=A0 include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =
15 ++++<br>
&gt;=C2=A0 5 files changed, 206 insertions(+), 3 deletions(-)<br>
&gt;=C2=A0 create mode 100644 grub-core/disk/efi/efisecret.c<br>
&gt; <br>
&gt; -- <br>
&gt; 2.39.3<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
</blockquote></div><div><br></div><div class=3D"gmail_default" style=3D"fon=
t-family:&quot;comic sans ms&quot;,sans-serif">Thanks for the comments, :)<=
/div><div class=3D"gmail_default" style=3D"font-family:&quot;comic sans ms&=
quot;,sans-serif"><br></div><div class=3D"gmail_default" style=3D"font-fami=
ly:&quot;comic sans ms&quot;,sans-serif">Yong</div><div><br></div><span cla=
ss=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail=
_signature"><div dir=3D"ltr"><font face=3D"comic sans ms, sans-serif">Best =
regards</font></div></div></div>

--000000000000930b570613720c5b--


--===============5557050055984546426==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5557050055984546426==--

