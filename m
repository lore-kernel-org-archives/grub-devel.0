Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4BBCC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 18:35:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ryyVY-0001hX-S8; Mon, 22 Apr 2024 14:35:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1ryyVS-0001hL-LD
 for grub-devel@gnu.org; Mon, 22 Apr 2024 14:35:10 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1ryyVQ-0002zG-W7
 for grub-devel@gnu.org; Mon, 22 Apr 2024 14:35:10 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2db7c6b5598so63072691fa.1
 for <grub-devel@gnu.org>; Mon, 22 Apr 2024 11:35:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1713810906; x=1714415706; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=yFO0D7Myo9yjpCifc11pAd/RI9HHIj2rCgeO9Y+NrNk=;
 b=lj5EgvztlRGBKjrJRMT1B0IdzizTVjrYQL6bHwiWz9W8xDw0lKefqW1h805JVy0Tkp
 iPod9/60brinClstG22ZIQ/qDHb+L7m2C4BAFCMdY941DCIG4yF2ZbV4x08FmPOszBjW
 GOaE4jbeQlU1apyQQeeqYiypKOyCeT9IbyOzEhqP5CVdbA1qHHWTd+Nl+s1Il8rKk2Mf
 NcpiDpfgFcCUJwH8OOhLcp0lh8sAWUyrF6Cu5KVZbfqDxePrGUTIhIP/XNE0Dqc8Rd8W
 NAuLTSldUvp3FbQpz5hkJ/KU5+sVyl42QmZXgk2HD1AB/yfUQx7SHgNGeUzXgdUFjSvm
 YBpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713810906; x=1714415706;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yFO0D7Myo9yjpCifc11pAd/RI9HHIj2rCgeO9Y+NrNk=;
 b=Y2lplskR+PuCGFyjQukGDnGkgYmhXnhr0R88MSSbgcAs0ljW+Q3Vcjs2CXoS2SJQEA
 r6VmrvtFa4VEcyjTSrA52XloQ+CZcVitlaiuQB+58mQe//S9C+Gb5YtRrBvzOm0TVON8
 mhjRc/r4nJw/6Rc2mi12FiKzuWVKWCIDBpscHrdlz4JpCkwen/FMgmLzlhRqkGvPaTHp
 udKcFqMyaTFGbvTr2djTXXvhGF3NAhLa2BnuTkfrXIK08ZiBkweXveTETqPB8z6VsUhI
 THPnOVNZ8EFGesrjq7cn86rSU98qgCkWGkpUmmrMUEJu11wGQljYsrK7MnJy/Rvwa2Dh
 +Kxw==
X-Gm-Message-State: AOJu0YyQ3BV1fcm0iRy+PedrR6fiWRaN9+cCBGO79WOueCrwh5j0hEEh
 VpNSjw/NaxHlXG/0sAJV5HihoE3O+z1pbBQxsXS6QKDRRV7AHPeNVBKX0CmfQocVzvmYCur6uwn
 fvNoKOcEkv/wLl/jZigNZBs9cNbnnhg==
X-Google-Smtp-Source: AGHT+IFrwdXeSW9D8J4vNbsEMDHWcGahbfAW7KVFD+BGVKAC1rIHD9hl48Y8A15oyTOfjbUUQWliDyPALDHL6E62SuM=
X-Received: by 2002:a05:651c:317:b0:2dc:b1c7:514e with SMTP id
 a23-20020a05651c031700b002dcb1c7514emr7290473ljp.8.1713810905796; Mon, 22 Apr
 2024 11:35:05 -0700 (PDT)
MIME-Version: 1.0
References: <97561jd84or7mmdeugqh05lkdq168be1s5@sonic.net>
 <lu6d2jdffiuksomjl4ki3vohur85d55pfc@sonic.net>
In-Reply-To: <lu6d2jdffiuksomjl4ki3vohur85d55pfc@sonic.net>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 22 Apr 2024 14:34:54 -0400
Message-ID: <CAOCpoWdHRQ0iYvKati-sP6+HFHgu5qe2bXLjhxMQm2Qc-FdZuA@mail.gmail.com>
Subject: Re: [PATCH v2] cryptodisk: allow the user to retry failed passphrases
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: development@efficientek.com
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============0039417941754742502=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0039417941754742502==
Content-Type: multipart/alternative; boundary="00000000000040988b0616b3b23d"

--00000000000040988b0616b3b23d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Apr 22, 2024 at 1:48=E2=80=AFPM Forest <forestix@nom.one> wrote:

> On Sun, 07 Apr 2024 14:52:32 -0700, Forest wrote:
>
> >Changes since last rev:
> >- replace some spaces with tabs
> >- better explain the clearing of grub_errno
> >- let an environment variable override the number of passphrase tries
>
> As a new contributor, is there something I should do to ensure my patch
> isn't overlooked?  I'm not sure what the development cadence here is like=
,
> and since new patches to the same code have arrived in the weeks since I
> submitted this one, I'm starting to worry that I might have to start all
> over again on a new code base.
>
>
As another new contributor, I'm also curious about this. I've been waiting
since january & febuary, for any update on my patch, though

Patrick

--00000000000040988b0616b3b23d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"g=
mail_attr">On Mon, Apr 22, 2024 at 1:48=E2=80=AFPM Forest &lt;forestix@nom.=
one&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">O=
n Sun, 07 Apr 2024 14:52:32 -0700, Forest wrote:<br>
<br>
&gt;Changes since last rev:<br>
&gt;- replace some spaces with tabs<br>
&gt;- better explain the clearing of grub_errno<br>
&gt;- let an environment variable override the number of passphrase tries<b=
r>
<br>
As a new contributor, is there something I should do to ensure my patch<br>
isn&#39;t overlooked?=C2=A0 I&#39;m not sure what the development cadence h=
ere is like,<br>
and since new patches to the same code have arrived in the weeks since I<br=
>
submitted this one, I&#39;m starting to worry that I might have to start al=
l<br>
over again on a new code base.<br>
<br></blockquote><div><br></div><div>As another new contributor, I&#39;m al=
so curious about this. I&#39;ve been waiting since january &amp; febuary, f=
or any update on my patch, though<br></div><div><br></div><div>Patrick<br><=
/div></div></div>

--00000000000040988b0616b3b23d--


--===============0039417941754742502==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0039417941754742502==--

