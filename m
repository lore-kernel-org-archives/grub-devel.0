Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB055D6B6AD
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 17:04:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6C6k-0006Cu-7o; Wed, 30 Oct 2024 13:03:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6C6h-0006CQ-TQ
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:03:43 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6C6g-0000OH-7h
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:03:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730307820;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QF2HA83g3qa05bG+LE5DlOyJniKMB5ugZEzqO1fBgQY=;
 b=TBOjAg/5Dodmz01ZHqI8jQyhZVL0WNoOHU/hWYMKlpC1p5SHk1rpufD2Ld9kCdxI8SkbRP
 +S1SJKg9IVORtxSUhRhWqpTK7BFZYFnhukEXEYc1PirgZR3eJv6Il6ScdoVq/AlnuqREkT
 bfmMsr+OQbmKFz8qZGEyBSjRCzYQlrU=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-576-39KIHnaAPjqPaIquc0Kb9w-1; Wed, 30 Oct 2024 13:03:38 -0400
X-MC-Unique: 39KIHnaAPjqPaIquc0Kb9w-1
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-50de86db16fso25123e0c.1
 for <grub-devel@gnu.org>; Wed, 30 Oct 2024 10:03:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730307818; x=1730912618;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QF2HA83g3qa05bG+LE5DlOyJniKMB5ugZEzqO1fBgQY=;
 b=owO+4r0PfmyaawHxgm1IUVw3RaXZe/6HNloVhB5VG2l4qkfhQTMmYnm+Bl+wH32pNU
 6pvUSXqbIp91K0E1CkWPE/iSmlqD8ahwz6Rs0KoV+3Ep2wkv1in1pXMLboD+23Cz/9Zz
 ShxeC1I2/BG95TeWX5bxhAXZCKeR9e79yQb9uIpg34KE3zNuxriqktd9R8sXCrjxxBfF
 R9GkfOVDiokldS87FVyQ5PRhgQzB9fAl5M9qErc3geWWN61dqDX4PEtjbQyRzqfxu+BQ
 IZRNT1vag93NwpUQy0DobGvTG9DT9GOpExl/MacwDKnSVJVq/jqdmWleqskvkcpOuVpf
 DVQQ==
X-Gm-Message-State: AOJu0YxVKpiacN0iaBCLWTvr/b3Wa2ZSOOnvTjwJxiU1Iw6o+/IyTfzL
 vU3i9Uirg+yha7d/95Isdh9dM8Heuxq/YG7x29SFkHscjMTVEvsNX/nsPZebNws2U+8HeC2S5Uu
 izVFkMiRyUjS044mod6mKZgv4MhMIk/1/pccfDgvirQaP6Xd5SdYDXXvEXwDxAdRj4gFXDZISfc
 6596u47qe0btsJTP9FJniiIer/uMNj0bU=
X-Received: by 2002:a05:6122:458c:b0:50a:cbdb:b929 with SMTP id
 71dfb90a1353d-51050cb47afmr5668718e0c.2.1730307817784; 
 Wed, 30 Oct 2024 10:03:37 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH7I8kqFeVqJM0r3b5umB8scgwcz7at59L14P3UkSc+MghrVLwezxR7lJ41i+qGVOjU+CYB62qxJhB/FAlTMkk=
X-Received: by 2002:a05:6122:458c:b0:50a:cbdb:b929 with SMTP id
 71dfb90a1353d-51050cb47afmr5668685e0c.2.1730307817504; Wed, 30 Oct 2024
 10:03:37 -0700 (PDT)
MIME-Version: 1.0
References: <20241010214334.1749167-1-lsandova@redhat.com>
 <20241030163957.4hydi57jagra7nag@tomti.i.net-space.pl>
In-Reply-To: <20241030163957.4hydi57jagra7nag@tomti.i.net-space.pl>
From: Leo Sandoval <lsandova@redhat.com>
Date: Wed, 30 Oct 2024 11:03:26 -0600
Message-ID: <CACF7NTgeZpGEEx6G+s7odJACSJXk6LXUK8q8_aEj05NWF=1wUA@mail.gmail.com>
Subject: Re: [PATCH v3 00/16] First Distro-agnostic series taken from Fedora
 Rawhide
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1395428617996396553=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1395428617996396553==
Content-Type: multipart/alternative; boundary="000000000000d09f940625b4aed2"

--000000000000d09f940625b4aed2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

Thanks for your feedback, comment inline.

On Wed, Oct 30, 2024 at 10:40=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl>=
 wrote:

> Leo,
>
> On Thu, Oct 10, 2024 at 03:43:18PM -0600, Leo Sandoval wrote:
> > This is the first patch series, taken from Fedora Rawhide spec [1] that
> > is distro-agnostic. The goal is to merge most of them so all the
> community/distros
> > would benefit.
>
> I think it will be much easier to deal with patches if series contain
> just somehow related ones. So, I think we should focus on EFI and Btrfs
> changes first. Just post two series containing these two things only. We
> can get back to other patches from series you sent when we merge the EFI
> and Btrfs stuff.
>

sounds like a better approach. Once I started this work last month, I tried
creating series per area for all Fedora patches but patch dependencies
between areas created merge issues so I abandoned this idea.

Let me try it again with these two sets, EFI and BTRFS and see how it goes.


>
> Anyway, thank you for taking a stab at this.
>

> Daniel
>
>

--000000000000d09f940625b4aed2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Daniel,</div><div><br></div><div>Thanks for your f=
eedback, comment inline.</div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Wed, Oct 30, 2024 at 10:40=E2=80=AFAM Daniel Kip=
er &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; w=
rote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Leo,<br>
<br>
On Thu, Oct 10, 2024 at 03:43:18PM -0600, Leo Sandoval wrote:<br>
&gt; This is the first patch series, taken from Fedora Rawhide spec [1] tha=
t<br>
&gt; is distro-agnostic. The goal is to merge most of them so all the commu=
nity/distros<br>
&gt; would benefit.<br>
<br>
I think it will be much easier to deal with patches if series contain<br>
just somehow related ones. So, I think we should focus on EFI and Btrfs<br>
changes first. Just post two series containing these two things only. We<br=
>
can get back to other patches from series you sent when we merge the EFI<br=
>
and Btrfs stuff.<br></blockquote><div><br></div><div>sounds like a better a=
pproach. Once I started this work last month, I tried creating series per a=
rea for all Fedora patches but patch dependencies between areas created mer=
ge issues so I=C2=A0abandoned this idea.</div><div><br></div><div>Let=C2=A0=
me try it again=C2=A0with these two sets, EFI and BTRFS and see how it goes=
.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Anyway, thank you for taking a stab at this.<br></blockquote><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><br>
Daniel<br>
<br>
</blockquote></div></div>

--000000000000d09f940625b4aed2--



--===============1395428617996396553==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1395428617996396553==--


