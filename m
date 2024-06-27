Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68C00C2BD09
	for <grub-devel@archiver.kernel.org>; Thu, 27 Jun 2024 16:32:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMs2j-0000sn-AN; Thu, 27 Jun 2024 12:32:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sMs2h-0000sb-85
 for grub-devel@gnu.org; Thu, 27 Jun 2024 12:32:15 -0400
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sMs2e-0004Fh-AK
 for grub-devel@gnu.org; Thu, 27 Jun 2024 12:32:14 -0400
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-64a8a3fdf39so413117b3.1
 for <grub-devel@gnu.org>; Thu, 27 Jun 2024 09:32:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719505930; x=1720110730; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=mCF2zJHGxmMGh4qRS8wuRhrz8ssn+c8eCMja1luN3Is=;
 b=JuH4/O/5acxBuwGoKAncuONaVo5+a/AMIMSY2UillmmSjojC28Mvdg9LSjJpvuYeZz
 r74DMSqECn3IoFeV9wsYNF+K8dsXyynd2LZLiAGEspx+CvcgZSHXmcVty/1A5y2TBf9r
 2hB79RztX8kA+yNIcWMYHh2Vw/eTD5v+mACDU4NInQTnEHFcGZ7AlX3f8PqwenDzz8fZ
 h1cWpCwnliiNaQkx72iJTAvcoZrhM5ai2B4Zt1XE52wqY5SfrOTGgp4/PbXmsSglBFJe
 0Uzt/o5oW63oHATYhq8SJ3CKepyqs5aNfRB3q9POWXSoL+cEQrZXDl8g58+4ck1MLYNj
 Rxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719505930; x=1720110730;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=mCF2zJHGxmMGh4qRS8wuRhrz8ssn+c8eCMja1luN3Is=;
 b=vdYGsleIZbzX892Nm2J7g+mZHYFAMWxfe6buSv60GCr8adtKk5PNDaZOwnjRuniBlg
 F62yyZBGJnP8Jkvq2ONnM5DBgXhJTlQxaQYC8qASAjJgJY1lccAb4j6CBJ2MRGiXjCHy
 rkloE8fSRF7jDQ7nkH8EwB5ONCcMQgpjsFb1hRpb4LV8jNf42Apmo/tw7v5jcCyd/l82
 tjFJ+TZrwlsr/qrHL89BvQuzaed+AB05jHrLJ5R+qQ2pXdYIXnEdFNQv7ybXu/46B7az
 S4wIKSrxjkbG4XVOACdi3xYakdxtgh7+ACqPnR1lk6/7NbnTCg0M6fMA2lO9yvs/jAeq
 pajw==
X-Gm-Message-State: AOJu0YxPJntJ0rxhEYDOe7rlbBKqB6tENcW+d+3apzdCcjd/Pg1D76IO
 F76JIZgx2mkjuEq6BoXNH7rFLyKNe6u8KK3UJAMDxkL+dMFn1jV1Jq1+lUL5gtQDbhqtzof4+F6
 fu1WYqSD//CAjBvzLgsQsMW0bZ0G04J40
X-Google-Smtp-Source: AGHT+IEWs1LoV66GK8vWuGr8iilGEjQ9F6D/f7GPAFww2I5OSd0mWwGyEROpDbWONo0iQlNNCZjCqjqT8LDsvufeu8I=
X-Received: by 2002:a81:b649:0:b0:64a:8adc:f978 with SMTP id
 00721157ae682-64a8add1882mr1167417b3.12.1719505929863; Thu, 27 Jun 2024
 09:32:09 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 27 Jun 2024 11:31:59 -0500
Message-ID: <CA+04=DZs3sMVm+0HOBT8GXzi6J=mvX+rkFXi6xRQhejZ4AkgVw@mail.gmail.com>
Subject: Idea / Feedback Request: GRUB Manual - Modules Documentation
 Improvements
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x112b.google.com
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
Content-Type: multipart/mixed; boundary="===============9190510957903564906=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9190510957903564906==
Content-Type: multipart/alternative; boundary="0000000000002389b5061be1ac61"

--0000000000002389b5061be1ac61
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm interested in helping expand the documentation in the GRUB Manual
(section 16) regarding available modules and a description of each.
Currently this section is noted as "currently incomplete" - I'd like to
expand upon this and remove this note.

HTML version (for 2.12):
https://www.gnu.org/software/grub/manual/grub/grub.html#Modules

My understanding is this comes from "grub.texi" in GIT under the "docs"
directory.


My plan would be to document all the modules available in the GIT source
for GRUB and add descriptions similar to the existing BLI module.


Any feedback on whether this would be a useful addition to the GRUB
documentation would be welcome.

Sincerely,
Andrew Hamilton

--0000000000002389b5061be1ac61
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div><br></div><div>I&#39;m interested in=
 helping expand the documentation in the GRUB Manual (section 16) regarding=
 available modules and a description of each. Currently this section is not=
ed as &quot;currently incomplete&quot; - I&#39;d like to expand upon this a=
nd remove this note.</div><div><br></div><div>HTML version (for 2.12): <a h=
ref=3D"https://www.gnu.org/software/grub/manual/grub/grub.html#Modules">htt=
ps://www.gnu.org/software/grub/manual/grub/grub.html#Modules</a></div><div>=
<br></div><div>My understanding is this comes from &quot;grub.texi&quot; in=
 GIT under the &quot;docs&quot; directory.</div><div><br></div><div><br></d=
iv><div>My plan would be to document all the modules available in the GIT s=
ource for GRUB and add descriptions similar to the existing BLI module.</di=
v><div><br></div><div><br></div><div>Any feedback on whether this would be =
a useful addition to the GRUB documentation would be welcome.</div><div><br=
></div><div>Sincerely,</div><div>Andrew Hamilton<br></div></div>

--0000000000002389b5061be1ac61--


--===============9190510957903564906==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9190510957903564906==--

