Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4362EC54798
	for <grub-devel@archiver.kernel.org>; Tue, 27 Feb 2024 03:58:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1reobY-0002ZK-AI; Mon, 26 Feb 2024 22:58:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kuznetsov.alexey@gmail.com>)
 id 1reobP-0002YO-6E
 for grub-devel@gnu.org; Mon, 26 Feb 2024 22:58:00 -0500
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kuznetsov.alexey@gmail.com>)
 id 1reobM-000241-Tl
 for grub-devel@gnu.org; Mon, 26 Feb 2024 22:57:58 -0500
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-59fc31c57easo1292566eaf.1
 for <grub-devel@gnu.org>; Mon, 26 Feb 2024 19:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1709006274; x=1709611074; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=c26Rh4k5PFlaaBR3hSNgVUaLdAFt/61z/avcF83cC3I=;
 b=mgQ2gyIc/FspZTcDeABiFsTHY4rBRupMClUriFWyjMrVaprVLs3yqYOFPw/pXf/QJh
 nk4Z/E876bRixXl4W8HL95n36DCYWdvKbOXPtVp/hVHLOuo/dt0Q2Qdv8EqMlVi5bpVt
 fzr8Uhb0z9BFlhS4F4MsK+5NWTVY/4lhKweOfHtAPtwnOUKIr9CiozeEj1/iaEU/FwWt
 Y+q1FWZY1/aIt7UDJvLAwi3SaUMGKpCA9KO1lCuNjpIGYB/AF7ji0416Z7mxtgdTvB+7
 efVwms/8bE3qcD/8a2fcpmBXJWFQhxezXVJuLGl2XPrq90k0S2UwcV0J49Tg2VA0fv6h
 Ec4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709006274; x=1709611074;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=c26Rh4k5PFlaaBR3hSNgVUaLdAFt/61z/avcF83cC3I=;
 b=HnlPYeAC/L0ne/jHVLKbd7n6/eKdVOzeed0HHdQ9q+5a6h0kCoT0+BOlfkWT7tSzGk
 IB9RbwpbpJKgc3ltqKW5x4/5+R/jzMNRfC30fYOpOU70wqvyUY0tEqhre5ebQ2Cdmg6l
 pqVZd3Qsjv9eFDAoR9E0xaOb4scG9l5XLpdU3+e3grloljPN+W/ovYhPGug76Ob3dOt/
 22nckFJ4c/3MevmZhkAuuD7WSBtNFu+UtYTI2ddtrRNcKhj0Z4QuZkkTMbfU1ZSzZssN
 N9zUjtiA+54NhyPCVJogLUPkcMTdMW98+2IHic3sDl50DL+JKFQ5IpEwFqEJ+A16F3Ie
 hyJg==
X-Gm-Message-State: AOJu0Yw0/Oc7PgOJCAAiLFLmSBJn5v4KX4LjLeSIiIXTCq9TJ0yxDYNj
 EOy4GKvFrBK8cKLOh/ilanKZrlXCIPnHUQsecy3YrBVbY8lV6wUFogpn7lpUHlegHCGvD1UXYAz
 xw8pe/XEZlyJvd07K4tXeN9dJxGHs/IDR
X-Google-Smtp-Source: AGHT+IFw/yijBwDABYRGUqk6/cPewNmaOylDpmw9vidkJpVh8xJu00yrg1lwk2B0Aqsrum5CNyrzkQzO56aQsM9GM60=
X-Received: by 2002:a4a:d74a:0:b0:5a0:6ef3:ed8e with SMTP id
 h10-20020a4ad74a000000b005a06ef3ed8emr6353671oot.1.1709006274586; Mon, 26 Feb
 2024 19:57:54 -0800 (PST)
MIME-Version: 1.0
References: <8cbd6a207571c32420f654973e58412d7a174dbc.camel@gmail.com>
 <20240226214305.11398d0c@crass-HP-ZBook-15-G2>
In-Reply-To: <20240226214305.11398d0c@crass-HP-ZBook-15-G2>
From: Alexey Kuznetsov <kuznetsov.alexey@gmail.com>
Date: Tue, 27 Feb 2024 06:57:17 +0300
Message-ID: <CAO1Zr+rnZdjEsrj7a-016DYSL3dq4gYukw_OhEdVFdN4ixSH4g@mail.gmail.com>
Subject: Re: grub keyfile read errors support
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 John Lane <john@lane.uk.net>
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2e;
 envelope-from=kuznetsov.alexey@gmail.com; helo=mail-oo1-xc2e.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8297018523530070766=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8297018523530070766==
Content-Type: multipart/alternative; boundary="000000000000ea6bb30612550765"

--000000000000ea6bb30612550765
Content-Type: text/plain; charset="UTF-8"

> > If so. Then why does your allow users to remove a removable key?
>
> I don't understand this, can you rephrase the question?
>

I have two separate drives: a boot device and a usb flash drive with a key.
If I have a usb flash drive attached, grub should automatically unlock the
main drive using such a key, if usb flash isn't here - grub should ask for
a password for the main drive, not failing loading the whole system to the
grub rescue.

--000000000000ea6bb30612550765
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br>&gt; &gt; If so. Then why does your allow users to rem=
ove a removable key?<br>&gt;<br>&gt; I don&#39;t understand this, can you r=
ephrase the question?<br>&gt;<br><div><br></div><div>I have two separate dr=
ives: a boot device and a usb flash drive with a key. If I have a usb flash=
 drive attached, grub should automatically unlock the main drive using such=
 a key, if usb flash isn&#39;t here - grub should ask for a password for th=
e main drive, not failing loading the whole system to the grub rescue.<br><=
/div></div>

--000000000000ea6bb30612550765--


--===============8297018523530070766==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8297018523530070766==--

