Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3865C8302B
	for <grub-devel@archiver.kernel.org>; Mon, 30 Jun 2025 14:35:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWFap-00034d-1x; Mon, 30 Jun 2025 10:34:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atod101101@gmail.com>)
 id 1uWEfU-0005Xz-VU
 for grub-devel@gnu.org; Mon, 30 Jun 2025 09:35:33 -0400
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atod101101@gmail.com>)
 id 1uWEfS-0000rV-8Z
 for grub-devel@gnu.org; Mon, 30 Jun 2025 09:35:32 -0400
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-7fd35b301bdso2607067a12.2
 for <grub-devel@gnu.org>; Mon, 30 Jun 2025 06:35:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751290528; x=1751895328; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=FXnW2drnkK7zyuTlHF+s6rWs2FQ6EcBv4cim0lS+4kk=;
 b=TCuTQUxgfIBRbZHtyK4hrAjdlUZDOTPl0+5+5OMb1INKpRboW8T8Dcomt5f0gZBmYc
 TWyDFtn1mEFLp6sbY404frowg0Uwk5DR5qyO9cCA4uwfKhVHuKNTKlvVm+PG1fHkjxJ9
 9wMUNwlSx2N0iJuwTVWRU+j+PO3TJYkj+oSDMhH1Yo0wsTrIsfDdsqzbggG94nC+75q9
 yyWGebZV5zPcrS0ocpfcjEC7YAENmoMp9mMfCevK27F9SYAig8CICFqXGcSfmnKARUM/
 miMLDVaEYd7iEsAYb+TEoQ7a+dPoL3u5yLS8F7LuSEOT8d4dusylYjGQEj673lE9Uw65
 bcSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751290528; x=1751895328;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=FXnW2drnkK7zyuTlHF+s6rWs2FQ6EcBv4cim0lS+4kk=;
 b=TNBsqGxr8F0362u1PyNrk8ol2Oagz4XmfWiTmWLr1vKh5C6sHCHZjQHBVQzYeFUe+8
 BfC/bs9aB91jUN4voLLaiRjeQDnOAYOPX3Qravsz8+B1U2cNgcP2+dwUybLNbbaxv3wX
 BYXfBxDbhpEMQzHYPDu08tlBGugeU/Og8YD1cTq4nsB6eADT+FCOWMxXo+4M/j6yei7G
 EkfIEdOSS9t9vlels4lkkOq41d7e8WZY4ry9ivaOk/n6DEHbsQSE/qDBP5ybOQVDKlOn
 3yeeNnZdTKSkB71Qwdx3uUSBbX47DbRS0MLfJqQSI3pIXfz5DluMv6Q6OkpE0m4E+wgH
 sveg==
X-Gm-Message-State: AOJu0YxAM6dVeW8yhmnvieHCGHgrcb3iHAt7pAr9+5ycLxupV01u6aeg
 zQUD73UmwXrSVXQh1OFXJNJB5dvYuUEr/x/ZVMaExN0GMxdxZ04Fbd2R9tAEo+jWu7N429LPxoZ
 cQAHvMe5Ajgv+0GjXtgumjGNozOj4HwCDjr92UZo=
X-Gm-Gg: ASbGncvIjZ66Y9QVKfeiJRdIOmycwitoRz1NonpRH9Y5eWgVyxL3fy/43kAaOPnowr1
 p/9YFGPpBXz+i/D6zgdanb9G3hz3yGBVzR3P0k/4tzymI4av5vRFBz+Ftjbu2cCa23Ndy7RpOVT
 LXjBCioAHZxdyTxk1KC1Sy8rgVYJt63AIbGP6d3TufIw==
X-Google-Smtp-Source: AGHT+IEzMbWrOe1WO8pgFq9RlNlQhM9+v95rqyjmxvGXAWivna59dAemu02Hja8+RmbTb3SUpALlTusfTm/WAkAwC8k=
X-Received: by 2002:a17:90b:224c:b0:311:f99e:7f4a with SMTP id
 98e67ed59e1d1-318c926451dmr15871175a91.26.1751290527955; Mon, 30 Jun 2025
 06:35:27 -0700 (PDT)
MIME-Version: 1.0
From: Nick <atod101101@gmail.com>
Date: Mon, 30 Jun 2025 09:35:16 -0400
X-Gm-Features: Ac12FXyw2POXx0_B2-qmphS0hiRhUuhQYWWicMTtkARVFYVvFBOsTHnsYRgy1yM
Message-ID: <CAG9BPSUCb5L5bLXT=u4QQGUEPtC47fa6xtVKP+5s7ssD+1GsvA@mail.gmail.com>
Subject: Enabling hardware flow control for serial console?
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=atod101101@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Jun 2025 10:34:43 -0400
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
Content-Type: multipart/mixed; boundary="===============0298117947841632469=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0298117947841632469==
Content-Type: multipart/alternative; boundary="000000000000d142170638ca19ea"

--000000000000d142170638ca19ea
Content-Type: text/plain; charset="UTF-8"

How is this accomplished, if it's even possible?


I see the following, however I don't think any flow control gets enabled:

GRUB_CMDLINE_LINUX_DEFAULT="nofb nomodeset console=ttyS0,115200"
GRUB_TERMINAL="serial"
GRUB_SERIAL_COMMAND="serial --speed=115200 --unit=0 --word=8
--parity=no --stop=1"

--000000000000d142170638ca19ea
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><pre style=3D"margin-top:0px;margin-bottom:0px;border:0px;=
font-size-adjust:inherit;font-kerning:inherit;font-variant-alternates:inher=
it;font-variant-ligatures:inherit;font-variant-numeric:inherit;font-variant=
-east-asian:inherit;font-feature-settings:inherit;vertical-align:baseline;b=
ox-sizing:inherit;width:auto;max-height:600px;overflow:auto;color:rgb(12,13=
,14)">How is this accomplished, if it&#39;s even possible?</pre><pre style=
=3D"margin-top:0px;margin-bottom:0px;border:0px;font-size-adjust:inherit;fo=
nt-kerning:inherit;font-variant-alternates:inherit;font-variant-ligatures:i=
nherit;font-variant-numeric:inherit;font-variant-east-asian:inherit;font-fe=
ature-settings:inherit;vertical-align:baseline;box-sizing:inherit;width:aut=
o;max-height:600px;overflow:auto;color:rgb(12,13,14)"><br></pre><pre style=
=3D"margin-top:0px;margin-bottom:0px;border:0px;font-size-adjust:inherit;fo=
nt-kerning:inherit;font-variant-alternates:inherit;font-variant-ligatures:i=
nherit;font-variant-numeric:inherit;font-variant-east-asian:inherit;font-fe=
ature-settings:inherit;vertical-align:baseline;box-sizing:inherit;width:aut=
o;max-height:600px;overflow:auto;color:rgb(12,13,14)">I see the following, =
however I don&#39;t think any flow control gets enabled:</pre><pre style=3D=
"margin-top:0px;margin-bottom:0px;border:0px;font-size-adjust:inherit;font-=
kerning:inherit;font-variant-alternates:inherit;font-variant-ligatures:inhe=
rit;font-variant-numeric:inherit;font-variant-east-asian:inherit;font-featu=
re-settings:inherit;vertical-align:baseline;box-sizing:inherit;width:auto;m=
ax-height:600px;overflow:auto;color:rgb(12,13,14)"><code style=3D"margin:0p=
x;padding:0px;border:0px;font-style:inherit;font-variant-caps:inherit;line-=
height:inherit;font-size-adjust:inherit;font-kerning:inherit;font-variant-a=
lternates:inherit;font-variant-ligatures:inherit;font-variant-numeric:inher=
it;font-variant-east-asian:inherit;font-feature-settings:inherit;vertical-a=
lign:baseline;box-sizing:inherit;white-space:inherit;border-radius:0px">GRU=
B_CMDLINE_LINUX_DEFAULT=3D&quot;nofb nomodeset console=3DttyS0,115200&quot;
GRUB_TERMINAL=3D&quot;serial&quot;
GRUB_SERIAL_COMMAND=3D&quot;serial --speed=3D115200 --unit=3D0 --word=3D8 -=
-parity=3Dno --stop=3D1&quot;</code></pre></div>

--000000000000d142170638ca19ea--


--===============0298117947841632469==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0298117947841632469==--

