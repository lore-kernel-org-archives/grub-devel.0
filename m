Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1DB97CCF9EC
	for <grub-devel@archiver.kernel.org>; Wed, 25 Sep 2024 19:27:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stXfP-0005ia-2e; Wed, 25 Sep 2024 15:27:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gabriel.barros@gmail.com>)
 id 1stX0o-0001Ym-Aj
 for grub-devel@gnu.org; Wed, 25 Sep 2024 14:45:19 -0400
Received: from mail-yb1-xb34.google.com ([2607:f8b0:4864:20::b34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gabriel.barros@gmail.com>)
 id 1stX0m-0003hF-Oa
 for grub-devel@gnu.org; Wed, 25 Sep 2024 14:45:18 -0400
Received: by mail-yb1-xb34.google.com with SMTP id
 3f1490d57ef6-e24985919c8so167185276.1
 for <grub-devel@gnu.org>; Wed, 25 Sep 2024 11:45:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727289915; x=1727894715; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=3sqdzqjxV1bN0ochSDdGCJuF2Ge7nmFnb04BHf4NmwE=;
 b=WchYfqXpmrbQrR/zNrsxKSQYUkNR9mGhzczM0anIOJRkmMEFSv4h3Oc+FVBHqPKkFg
 fbSC/7Kg+ahhSsWz1GAWUOFAGZYBj0dCNnRvmX94BIzaCRLq4ATj6ESPqJDX1AMz+9S3
 kuxI6bSO3o5R9uR40muW1MezBXmHkIwRfoxCz/Ni/2MsL+Xx4M7sbL5GU9czF+NC/1mO
 Z9xRRe1zDWiA10HldwC9arw6GkTpIWzIB+KVDGdmxtQ+QkRt+lzi0kROf6OOZfQ+v8lN
 kNHZNaIOBscLt/v4qvmHfkmV146GzF5SD4v2P3a5XvT3oO+BIHteHBxsiCa41FETl+Y0
 bXGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727289915; x=1727894715;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=3sqdzqjxV1bN0ochSDdGCJuF2Ge7nmFnb04BHf4NmwE=;
 b=HGeLPAfyicAvJP4cingxoFErWnf6eiLV/5Ys2JH4rcrOWgcNsowtF/Ag8BKy4who4L
 iAoZHznch2EUCc9aF7qoWGCGp/219wA3bYEvUOcwExvrZ+4bpOak6o0NYe0VplMJEBbs
 AUwcu4L/y5veJVeQ4h0QhDxA8XuxTW58ktJtTZL1TVB6RgAX94bcdayqPzFieNKBLxuP
 yVhPwvH32C6DjQmDdhFtUaFz99XHAzh3JVEd4c/ReXh9+bqWaB6lemlZZikeYpVwHvrI
 bBygvS7xVMDNTqmCW0jRUKTb8sMJrCLYmlFlaLDMgNT7BF4fJqZcuHumC7DFc5hqCOk1
 jswg==
X-Gm-Message-State: AOJu0YxFzUcgHizDbNasOu+HsryFBxzZKs0u6PBhgpVsEH9FNmK73iXv
 0I1p33lZJlzf7b+08dScodjYitb8MGBiMBQDLwpsGDIfP1A+N/jL67Tx/V/Ye2HQhh3Z5xquDko
 aVjzzT5cfNnixR/Otc068jsFmXf8F9Rn5gP0=
X-Google-Smtp-Source: AGHT+IFcKukC6Cw0p1cDrOyoRWhV8qTpO/WSN4ETw5fZLUuD8ehISemaA6FMxzJ2jwOOHfoLnmGdDWzqR891tb27uVE=
X-Received: by 2002:a05:6902:13c4:b0:e1d:13a3:87ae with SMTP id
 3f1490d57ef6-e24d7debcabmr3158012276.10.1727289915172; Wed, 25 Sep 2024
 11:45:15 -0700 (PDT)
MIME-Version: 1.0
From: "gabriel.barros" <gabriel.barros@gmail.com>
Date: Wed, 25 Sep 2024 18:45:04 +0000
Message-ID: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
Subject: small mkconfig patch
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=gabriel.barros@gmail.com; helo=mail-yb1-xb34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 25 Sep 2024 15:27:13 -0400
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
Content-Type: multipart/mixed; boundary="===============6122502792107542494=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6122502792107542494==
Content-Type: multipart/alternative; boundary="000000000000d170f10622f605f6"

--000000000000d170f10622f605f6
Content-Type: text/plain; charset="UTF-8"

Hi. With most every project using .conf nowadays, i happened to waste some
time when I had to install grub without my automation scripts yesterday. I
think this would help new users coming from the new-conf world.

--- util/grub-mkconfig.in
+++ util/grub-mkconfig.in
@@ -56,6 +56,7 @@ export TEXTDOMAINDIR="@localedir@"
 usage () {
     gettext_printf "Usage: %s [OPTION]\n" "$self"
     gettext "Generate a grub config file"; echo
+    gettext "Usually expected as /boot/grub/grub.cfg"; echo
     echo
     print_option_help "-o, --output=$(gettext FILE)" "$(gettext "output
generated config to FILE [default=stdout]")"
     print_option_help "-h, --help" "$(gettext "print this message and
exit")"


cheers,
-- gabriel

--000000000000d170f10622f605f6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi. With most every project using .conf nowadays, i h=
appened to waste some time when I had to install grub without my automation=
 scripts yesterday. I think this would help new users coming from the new-c=
onf world.</div><div><br></div><div>--- util/<a href=3D"http://grub-mkconfi=
g.in">grub-mkconfig.in</a><br>+++ util/<a href=3D"http://grub-mkconfig.in">=
grub-mkconfig.in</a><br>@@ -56,6 +56,7 @@ export TEXTDOMAINDIR=3D&quot;@loc=
aledir@&quot;<br>=C2=A0usage () {<br>=C2=A0 =C2=A0 =C2=A0gettext_printf &qu=
ot;Usage: %s [OPTION]\n&quot; &quot;$self&quot;<br>=C2=A0 =C2=A0 =C2=A0gett=
ext &quot;Generate a grub config file&quot;; echo<br>+ =C2=A0 =C2=A0gettext=
 &quot;Usually expected as /boot/grub/grub.cfg&quot;; echo<br>=C2=A0 =C2=A0=
 =C2=A0echo<br>=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D$=
(gettext FILE)&quot; &quot;$(gettext &quot;output generated config to FILE =
[default=3Dstdout]&quot;)&quot;<br>=C2=A0 =C2=A0 =C2=A0print_option_help &q=
uot;-h, --help&quot; &quot;$(gettext &quot;print this message and exit&quot=
;)&quot;</div><div><br></div><div><br></div><div>cheers,</div><div>-- gabri=
el<br></div></div>

--000000000000d170f10622f605f6--


--===============6122502792107542494==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6122502792107542494==--

