Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E26FC6FA8F
	for <grub-devel@archiver.kernel.org>; Thu, 24 Aug 2023 23:25:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZJhP-0004x2-Kf; Thu, 24 Aug 2023 19:25:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qZJhN-0004qG-Kn
 for grub-devel@gnu.org; Thu, 24 Aug 2023 19:25:09 -0400
Received: from mail-yb1-xb35.google.com ([2607:f8b0:4864:20::b35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qZJhL-0002K4-AV
 for grub-devel@gnu.org; Thu, 24 Aug 2023 19:25:09 -0400
Received: by mail-yb1-xb35.google.com with SMTP id
 3f1490d57ef6-d749f57cb22so371230276.3
 for <grub-devel@gnu.org>; Thu, 24 Aug 2023 16:25:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692919506; x=1693524306;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=IdqdYR1OYdPmQKaud8RJWmO5jG0Wt9yvvwIpHwSt2eI=;
 b=sRhQ05CANI19OZOfkrysfIC7W4PDhElO5KYhXnkULeKjRy/zJM1fdRCMvaCsrKTZCE
 H2Et/jitYqp+JR4n6H8xPTQdylGLieWgqquo4EO3OrOBxQ0JnFzheC/Q+2HPqFyI2cne
 lLGR6+Bds8MokXq5aXs3BQLww+AXNs90A797t2TqL0KKs4pyikyuOOYREPmE3lJJS2DR
 nZ83epZWwVLRBAQmNXJqgGd/YCWyA+jhlSvhmhQquBHCqGKBXiTsIsJB0wxQ6lQloQPN
 5EN/Byags234Q38p25dA9owM+UOSa7RNsMUdA6i0JucBSPJ4cWXdWK4VY4aMzgu9pLWF
 DRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692919506; x=1693524306;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=IdqdYR1OYdPmQKaud8RJWmO5jG0Wt9yvvwIpHwSt2eI=;
 b=C36GmM1YtOAmSQmswk1mGSRplcvvnQjbQp+kLHc82GyipP26rp4pNXU8GqchpB044Z
 oLA+XtwLhqYCdTfdwtkRkEBXUg5XUKD+5ATdsD3doN7qoEGlWgn50ILn6ohOQWytC3WF
 rw1gvYkpqfSHE27AIwXIbM/zZJPxk+emZjbMfbGVGCF0as9hvIaFXOpCnEK84vy0d5qS
 DY27Y11rDFwDto7DemfDvcSucipNxA49tS5H9c/Wigixr+i8ECM13tRHdBQtDgw3iWEV
 8WCKb9OupMln9KTPubvwr9VLlUh6bZA6lXDY6Nfk/L54oci5wiFpnukIxCqIf2de/DvV
 ioZQ==
X-Gm-Message-State: AOJu0YzAH11M6SDnmx5kQWRgrUFYWhYvCOFQDggYB9Xh8PSbQVHV1c0Q
 suvV3mtIZnlXcU+AvvP6TexrYfpGNVACN3cTLUJ3xCjkSYFheQ==
X-Google-Smtp-Source: AGHT+IFc2LOY7E6IjINW6n39PURM7lyENUSA49YfL81xU3832QgmHYVkmgMK40WWeabdXFMhw5DG7gnZ/DUrpWlvung=
X-Received: by 2002:a25:a049:0:b0:d44:a90b:ba50 with SMTP id
 x67-20020a25a049000000b00d44a90bba50mr17184364ybh.5.1692919505640; Thu, 24
 Aug 2023 16:25:05 -0700 (PDT)
MIME-Version: 1.0
References: <CA+pKbR=+so3KVAMR+hr34v_f6XB8fEgeJrpLqkNF3kY8++XDAQ@mail.gmail.com>
In-Reply-To: <CA+pKbR=+so3KVAMR+hr34v_f6XB8fEgeJrpLqkNF3kY8++XDAQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 25 Aug 2023 01:24:53 +0200
Message-ID: <CAEaD8JNV3-Mu0eXeEkj7CWiXjQuwD+h+qQOWUsWV2of1b3DaJw@mail.gmail.com>
Subject: Re: [PATCH] fs/ext2: Ignore checksum seed incompat feature support
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b35;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb35.google.com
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
Content-Type: multipart/mixed; boundary="===============1030752670173617051=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1030752670173617051==
Content-Type: multipart/alternative; boundary="000000000000c462560603b389af"

--000000000000c462560603b389af
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le ven. 25 ao=C3=BBt 2023, 00:09, St=C3=A9phane Fontaine <esselfe16@gmail.c=
om> a
=C3=A9crit :

> The patch had to be regenerated for grub 2.06
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c462560603b389af
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">Le ven. 25 ao=C3=BBt 2023, 00:09, St=C3=A9phane Fonta=
ine &lt;<a href=3D"mailto:esselfe16@gmail.com">esselfe16@gmail.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The patch had t=
o be regenerated for grub 2.06<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000c462560603b389af--


--===============1030752670173617051==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1030752670173617051==--

