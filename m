Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5473CE6FE53
	for <grub-devel@archiver.kernel.org>; Sat,  7 Sep 2024 07:53:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smqGA-00018q-Nj; Sat, 07 Sep 2024 03:53:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smqG8-00018M-TS
 for grub-devel@gnu.org; Sat, 07 Sep 2024 03:53:28 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smqG7-0001Fo-7i
 for grub-devel@gnu.org; Sat, 07 Sep 2024 03:53:28 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2f75de9a503so1260571fa.0
 for <grub-devel@gnu.org>; Sat, 07 Sep 2024 00:53:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725695605; x=1726300405; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=T01zpOhT7y4W9BZa4ORimwo/BF25qhVM5ggGdaQlOlU=;
 b=Yy0g1zvLIV1/nBWmCOvmtFu8nFybCGWWDx+X53tqCUJUPcR96NZz2ZCeunbNfGtKsf
 r0ISGbVshcnYVz0NPnfkVdMj5KPaqOSxTkM6BFF1fFhAoMU6SAf/5ZfZBIHVMSwGNfbw
 a47onKztLWpsUKzp3wYxpw69uKzdaDVUEIubQYvbQjqPFEuKyXgNtkbRxF9zVjcJvBMx
 sCWrxqwqKSjA99/xoFRp4yrbF+3+YLylR2FPcVv8ofN1Ct2ETlW6aBwg+oZeCyWpO6ZQ
 78Q+skAHR9VxwQgCtQ5X+l0cXwdtXRFN1tE3i4MFlDw87sayuq/+wdp94hbRyTmCWRO4
 gwcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725695605; x=1726300405;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=T01zpOhT7y4W9BZa4ORimwo/BF25qhVM5ggGdaQlOlU=;
 b=veVLd8ooddOZICj6zeZKKBOvOCq3pGcm4CHlaF4BGT/0nl85BD3aRNEaj5N+z7ya1G
 HX5Hlc9K61LuSQXIxS9RxonkoxWJLNO0yeWqeizt4BXJyYQvMrUA0DqB1H7Wt3s1kvoM
 /mpjpnDHZac7PhiJ0bFLZb71YRhDblkTmEL0NHDumsBzxSV5JjW6mIyuTdXmGTHt7IBE
 y8N3ZwTca2nOSuWhJcymDq2AqxewOifPEoOxuhAD/YhXCn6vq1243dI38RCM5zeJtMIT
 gC/QZBH/Lz52jO5tGCt9XM8JGkJHWMKTf0TdqkLq5HEai3KWnZQb/yCWL0Ro7veUi52b
 Tq4g==
X-Gm-Message-State: AOJu0YyAefea3n8t2xP5ejQ67jzwmYKIG2LJx6kQ95KVYR+ZCsYLW0T+
 rOIlM59zWp6M5g/3/UthRkY95E8r/VvE3OfpqrEh5Z2uoKeI++acstSttYCnASh6UbfdIPja4HM
 ZHOIbXaNeVz0IcngjLUDeyiOuxUcgl1BhBPI=
X-Google-Smtp-Source: AGHT+IFBiXkO+ZNdOOZQ3S9lXdKHxLSjIVj7sS05bRmybK9HtD34Fqoe93xywAp9ye5ncY7wEfRD+9ql2yUStNUO6r8=
X-Received: by 2002:a2e:a983:0:b0:2ef:1db2:c02a with SMTP id
 38308e7fff4ca-2f751eb2464mr42032681fa.6.1725695604791; Sat, 07 Sep 2024
 00:53:24 -0700 (PDT)
MIME-Version: 1.0
References: <20240906132914.27842-1-safinaskar@zohomail.com>
In-Reply-To: <20240906132914.27842-1-safinaskar@zohomail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 7 Sep 2024 10:53:15 +0300
Message-ID: <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, pete@akeo.ie, 
 Thomas Schmitt <scdbackup@gmx.net>, adrian15sgd@gmail.com,
 adrian.gibanel@btactic.com
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2285546963866309528=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2285546963866309528==
Content-Type: multipart/alternative; boundary="00000000000083a2d7062182d13e"

--00000000000083a2d7062182d13e
Content-Type: text/plain; charset="UTF-8"

>
>
>
> And main argument: I'm aware of one example when "EFI" is hard-coded in
> signed secure boot GRUB binary. Debian has 4 signed GRUB binaries. All they
> are generated here:
> https://sources.debian.org/src/grub2/2.12-5/debian/build-efi-images/ .
> One of them, grubx64.efi is created using "grub-mkimage ... -p /EFI/debian".


Why do they use /EFI if it doesn't even work? The question is who needs to
change this.

--00000000000083a2d7062182d13e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br>
<br>
And main argument: I&#39;m aware of one example when &quot;EFI&quot; is har=
d-coded in signed secure boot GRUB binary. Debian has 4 signed GRUB binarie=
s. All they are generated here: <a href=3D"https://sources.debian.org/src/g=
rub2/2.12-5/debian/build-efi-images/" rel=3D"noreferrer noreferrer" target=
=3D"_blank">https://sources.debian.org/src/grub2/2.12-5/debian/build-efi-im=
ages/</a> . One of them, grubx64.efi is created using &quot;grub-mkimage ..=
. -p /EFI/debian&quot;.</blockquote></div></div><div dir=3D"auto"><br></div=
><div dir=3D"auto">Why do they use /EFI if it doesn&#39;t even work? The qu=
estion is who needs to change this.</div></div>

--00000000000083a2d7062182d13e--


--===============2285546963866309528==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2285546963866309528==--

