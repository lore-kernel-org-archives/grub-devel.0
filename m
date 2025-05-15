Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BC1FC3ABC9
	for <grub-devel@archiver.kernel.org>; Thu, 15 May 2025 12:04:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFXJQ-0004xI-GH; Thu, 15 May 2025 08:03:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uFSvz-0001CI-Qo
 for grub-devel@gnu.org; Thu, 15 May 2025 03:23:16 -0400
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uFSvx-0003jj-PN
 for grub-devel@gnu.org; Thu, 15 May 2025 03:23:15 -0400
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2317d94c9cdso5431295ad.2
 for <grub-devel@gnu.org>; Thu, 15 May 2025 00:23:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747293791; x=1747898591; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=swP/72s8OSs1MWOopRYtl6RzjF1yvMx0n5W/uk0tmUs=;
 b=eEovAeq+g7vKDD9H0JkYx400m4OQkvKFwVT9VArXGIE9W85G4WyzUxiHMwXQV6gH7t
 j3vbmR7uL56GdfSuq4iTejFruEwix7zk240FwXMs6L0GI6YOg6lTLnVQMKElhxWLcO5F
 Ji5od1QRm9T/Gn5SWxhjk81GhoVwYAv4lChRRr+V0Yt95vTNao3GXguWP2k0cdpTlftT
 NZhbpmsXdwGD8PiOFCW78RyQXDJdx7TLnHrctE3z0czfvf/HWbZ1oSEeUWdGeGEN5t+o
 DVygXBKmQrEmk5VroQScmzoD8ivyutry7UCu3YokLrZpIJCmHRIIhSxObInCUw5nKW2V
 rfBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747293791; x=1747898591;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=swP/72s8OSs1MWOopRYtl6RzjF1yvMx0n5W/uk0tmUs=;
 b=XKK7vmHHSa3VujCgbh8VoEsHkPlSKOPPlquFk+CWf8Aw+oqz8RL2tAPJxz7lyfmNWt
 lepcIeowXaPlPDEw8FtrJsb64okng77AQrElkAuHfOHj5Ozu+cUQzmXQL6HwDMv+cLLy
 0mkRtl20XHJYthAr7ZxffTa42y5HtEozuTJmUx5zpvt7J3zBnjNeg/TqPfKhaKbiv2XH
 pKwk7tXxozRhESUgbG0ifx6KF10iOkM+CVJkOl/DGOTSpyFJG5baCdiI4wwPYe8s3g+e
 H0L6BNFeAYb4E63izIhN+Z7T5RouYQ/sD3W9gSObSYWmIBhqC1iqa9eiaJtZ4t12aLVe
 jGPw==
X-Gm-Message-State: AOJu0Yyq1o1NxpLEV6F7Bj6vHbujkZHJZwFZk+16bNF6o6fBzFaQmVlH
 WimgNHQIVm8iaFF3blcBbs7ISl2ve7ZPy3cJK4cuKELdJMmxzKxnbarwS4ruExA=
X-Gm-Gg: ASbGncu8fGvE9dAMiGv8Sr9o+W6vBnahEijL7EDgvoUN5pRaDnLJ2FN1Kv5EzoWGKKp
 WDSZfkHL45C914WbEdvsPLI/ttdOK49DYD5nmvR9NyGhK363lh0+tiIsD6Oy3wzbz9zv2ahkSjH
 ZHnp353n5R8TFnI0ImAUBAXIgmBhAo/p2IdazW2EcPE1xqpH17FZYWzD+BCIDivGpjMVYGa4xgC
 seC6FfQPpYpSHWNKsHFi5DCAItxs9nqULVzH7+7aho2k73TAOO3qAjDuhoEKabvveBu8zDspjxh
 EFdyBIv2ZJ6gSepoA3dsD+XFDmJeldI3TfZGFY+hoxWjXzYBvb8JkGyX8gx+wDIubYwFkW7lQoZ
 N+Vp9iFoM
X-Google-Smtp-Source: AGHT+IEsIv19L0PNQs7gyPcmgX5eLFGRC2b9lO1m3M8fz2O1TGUkLrnO8R9r8kCiPq2wr6RQmeWzBQ==
X-Received: by 2002:a17:903:40cf:b0:226:38ff:1d6a with SMTP id
 d9443c01a7336-231980cdeb1mr93187905ad.7.1747293791238; 
 Thu, 15 May 2025 00:23:11 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 d9443c01a7336-22fc7546b32sm110740225ad.11.2025.05.15.00.23.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 May 2025 00:23:10 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: [PATCH 2/2] cmdline: fix command line parsing in grub
Date: Thu, 15 May 2025 12:44:28 +0530
Message-ID: <20250515071428.10738-2-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250515071428.10738-1-yesshedi@gmail.com>
References: <20250515071428.10738-1-yesshedi@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=yesshedi@gmail.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 15 May 2025 08:03:43 -0400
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+Cgot
IFN0b3AgZXNjYXBpbmcgc2luZ2xlIGFuZCBkb3VibGUgcXVvdGVzCi0gS2VybmVsIGNvbW1hbmQg
bGluZSBoYW5kbGVyIGRvZXNuJ3Qgc3VwcG9ydCBlc2NhcGUgcXVvdGVzCgpTaWduZWQtb2ZmLWJ5
OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2FkY29tLmNvbT4KLS0tCiBn
cnViLWNvcmUvbGliL2NtZGxpbmUuYyB8IDE3ICsrKy0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2NtZGxpbmUuYyBiL2dydWItY29yZS9saWIvY21kbGluZS5jCmluZGV4IGVkMGIx
NDlkYy4uNTdjOTZhMTUxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2NtZGxpbmUuYworKysg
Yi9ncnViLWNvcmUvbGliL2NtZGxpbmUuYwpAQCAtMjIsNyArMjIsNiBAQAogCiBzdGF0aWMgdW5z
aWduZWQgaW50IGNoZWNrX2FyZyAoY2hhciAqYywgaW50ICpoYXNfc3BhY2UpCiB7Ci0gIGludCBz
cGFjZSA9IDA7CiAgIHVuc2lnbmVkIGludCBzaXplID0gMDsKIAogICB3aGlsZSAoKmMpCkBAIC01
MSwxNSArNTAsOSBAQCB1bnNpZ25lZCBpbnQgZ3J1Yl9sb2FkZXJfY21kbGluZV9zaXplIChpbnQg
YXJnYywgY2hhciAqYXJndltdKQogICB1bnNpZ25lZCBpbnQgc2l6ZSA9IDA7CiAKICAgZm9yIChp
ID0gMDsgaSA8IGFyZ2M7IGkrKykKLSAgICB7CiAgICAgICBzaXplICs9IGNoZWNrX2FyZyAoYXJn
dltpXSwgMCk7Ci0gICAgICBzaXplKys7IC8qIFNlcGFyYXRvciBzcGFjZSBvciBOVUxMLiAgKi8K
LSAgICB9Ci0KLSAgaWYgKHNpemUgPT0gMCkKLSAgICBzaXplID0gMTsKIAotICByZXR1cm4gc2l6
ZTsKKyAgcmV0dXJuIHNpemUgPyBzaXplIDogMTsKIH0KIAogZ3J1Yl9lcnJfdApAQCAtNzMsOCAr
NjYsOCBAQCBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGluZSAoaW50IGFyZ2MsIGNoYXIgKmFyZ3Zb
XSwgY2hhciAqYnVmLAogICBmb3IgKGkgPSAwOyBpIDwgYXJnYzsgaSsrKQogICAgIHsKICAgICAg
IGMgPSBhcmd2W2ldOworICAgICAgc3BhY2UgPSAwOwogICAgICAgYXJnX3NpemUgPSBjaGVja19h
cmcoYXJndltpXSwgJnNwYWNlKTsKLSAgICAgIGFyZ19zaXplKys7IC8qIFNlcGFyYXRvciBzcGFj
ZSBvciBOVUxMLiAgKi8KIAogICAgICAgaWYgKHNpemUgPCBhcmdfc2l6ZSkKIAlicmVhazsKQEAg
LTg2LDExICs3OSw3IEBAIGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywgY2hh
ciAqYXJndltdLCBjaGFyICpidWYsCiAKICAgICAgIHdoaWxlICgqYykKIAl7Ci0JICBpZiAoKmMg
PT0gJ1xcJyB8fCAqYyA9PSAnXCcnIHx8ICpjID09ICciJykKLQkgICAgKmJ1ZisrID0gJ1xcJzsK
LQotCSAgKmJ1ZisrID0gKmM7Ci0JICBjKys7CisJICAqYnVmKysgPSAqYysrOwogCX0KIAogICAg
ICAgaWYgKHNwYWNlKQotLSAKMi40MC40CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
