Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA037CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:18:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHX-0001U9-GT; Tue, 02 Sep 2025 03:18:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHV-0001To-7c
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:17 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHR-0005Nb-FF
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:16 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3dae49b117bso169069f8f.1
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797491; x=1757402291; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tH8w7aqtNZuW3enXstSvcSX/eHb3FoMliKKn+3tvoSQ=;
 b=JKPKWMRK60smpM261uepm/yr20K35HsuG5T7W/yhaR4wQKYwLe8FxvXBRrWsU7Hm61
 Nnr6/ilybRk4zTkh00Gd5WBK5W5VlGNiks4SeYoWaQDBgiOjdiuPUXhWczpBNS1mB1mU
 cSEXPxThAh0X4aVvNJachB61bt5s8lOyg2vmr841gslmIWjC+PE4Tm52bvgyXvuVi2he
 oXElRTPP97UadeKYYlEBMmk9mZ3b/UEzZKmsl+L7rOGLjmOdkFyRePomxGabXzw/jGOm
 273ZAjAMEROR9D8iG6L4x+V3YFL8syVXXqqMlZsEwpvb6UQxdg67pzU9fpfCRsIQqzis
 xUVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797491; x=1757402291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tH8w7aqtNZuW3enXstSvcSX/eHb3FoMliKKn+3tvoSQ=;
 b=s1NwQLKNMzDH5BcBN9XPF/GbvOa06i7PbrK48oC7+Pxp7K0oSPNWTIIi4XVzZAj1PT
 Gm479byyGz8IkQ0uwdJFbmbzRvZ+2t/iWl1wqDVowPGhy7qKUsjFNwUACm3Q7rYJnU8X
 bqUb7ll5AehGXj1HtbjniONa7hoQi+lRemEUUf1oXWa0Rr9Z7er7UgdFUee4PLZggT9N
 azFaeUxqiyl71Hhds95m9gFZ4Dmv6dd6Oq6leAD/qwptLz+uyBSP7TR4lKOnA84OEpEe
 1DappId3GItd1Ybrag9xvnOctd9dmlDK1O4Su0NMHlA0GVuW1SorPNWQcRJSZcHiJimo
 Xpxg==
X-Gm-Message-State: AOJu0YwszqgpEJmVmlni0I1l5M6yFvmKpheqPSWsie56H4dpXKRoPT9O
 8kozmHlmdJg6wijNbCwxkrwvAB2ZdnuHXwvvA5+RTYtwlPz3IIhb1v3yhTMqNqWZMBKoPmD0/ad
 JEPdh
X-Gm-Gg: ASbGnct8wNlQn5Lgdc8rRT2sx/NNZDIdRTyYK/TU8VJvrZYoYlkBa5hm64eSvn9nCnb
 rZVmE8MJM2n3MFfTLW3B0GSQmMclB3bE8p6d1nHwxblA3f56LItPEIHXEu9Isvn83ErMlduL2Dj
 hHZbqL5bLNFtq1mUiZ1xpaA5AK4WDvfNVm/ujqdsblF5/jCd8z3ElkmmM9TAOzsfhoAC/JS2bx8
 xhNpLtKn+1JDKRTfrjXs/41BXBy+aNJie39uooY+q71k960v6j1uYUyZtpt5l6gXXQgI9AOQZ9T
 PCv24JzEcVutjMdooZF1XuTI2WKHhnu1cNFI/zjxPld/ED5qob5fSOhYyXLN5knKZw1ALsuNdwj
 cFtljxUmA7JKPP1/IO/Y+rWJByFtqzVDPWUI1nJHow2z2Mwmy7+fueWeduRdmi+E=
X-Google-Smtp-Source: AGHT+IH92wMAd0HUrM6onFEYncXp6IZAYkj2tqZQW5/RvgpheeFqn4A67FQQul9w4XgKF9W7i+2UDQ==
X-Received: by 2002:a05:6000:22ca:b0:3d1:c2cf:da07 with SMTP id
 ffacd0b85a97d-3d1dc699f81mr6846014f8f.4.1756797490790; 
 Tue, 02 Sep 2025 00:18:10 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-329d089395esm2344842a91.1.2025.09.02.00.18.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 01/13] util/import_gcry: Import kdf.c for Argon2
Date: Tue,  2 Sep 2025 15:17:53 +0800
Message-ID: <20250902071805.2584-2-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=glin@suse.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGltcG9ydF9nY3J5LnB5IHNjcmlwdCBub3cgaW1wb3J0cyBrZGYuYyBmcm9tIGxpYmdjcnlw
dC4gVG8gaXNvbGF0ZQp0aGUgQXJnb24yIGltcGxlbWVudGF0aW9uLCBhbGwgdW5yZWxhdGVkIGZ1
bmN0aW9ucyBoYXZlIGJlZW4gcmVtb3ZlZC4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgotLS0KIHV0aWwvaW1wb3J0X2djcnkucHkgfCAzMSArKysrKysrKysrKysrKysr
KysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjggaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2ltcG9ydF9nY3J5LnB5IGIvdXRpbC9pbXBvcnRf
Z2NyeS5weQppbmRleCAwODZiZGU3N2MuLmIwMDg4NWM5MyAxMDA2NDQKLS0tIGEvdXRpbC9pbXBv
cnRfZ2NyeS5weQorKysgYi91dGlsL2ltcG9ydF9nY3J5LnB5CkBAIC0xNDUsOCArMTQ1LDggQEAg
d2l0aCBjb2RlY3Mub3BlbiAob3MucGF0aC5qb2luIChjaXBoZXJfZGlyX291dCwgImNyeXB0by5s
c3QiKSwgInciLCAidXRmLTgiKSBhcwogICAgICAgICBpZiByZS5tYXRjaCAociIoTWFrZWZpbGVc
LmFtfHByaW1lZ2VuXC5jfGNpcGhlclwuY3xjaXBoZXItLipcLmN8bWFjLS4qXC5jfG1hY1wuY3xw
dWJrZXlcLmMpJCIsIGNpcGhlcl9maWxlKToKICAgICAgICAgICAgIGNobG9nID0gIiVzJXM6IFJl
bW92ZWRcbiIgJSAoY2hsb2csIGNobG9nbmV3KQogICAgICAgICAgICAgY29udGludWUKLSAgICAg
ICAgIyBUT0RPOiBTdXBwb3J0IEtERgotICAgICAgICBpZiByZS5tYXRjaCAociIoa2RmXC5jfHNj
cnlwdFwuYykkIiwgY2lwaGVyX2ZpbGUpOgorICAgICAgICAjIFRPRE86IFN1cHBvcnQgc2NyeXB0
IEtERgorICAgICAgICBpZiByZS5tYXRjaCAociIoc2NyeXB0XC5jKSQiLCBjaXBoZXJfZmlsZSk6
CiAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzOiBSZW1vdmVkXG4iICUgKGNobG9nLCBjaGxvZ25l
dykKICAgICAgICAgICAgIGNvbnRpbnVlCiAgICAgICAgICMgVE9ETzogU3VwcG9ydCBjaGFjaGEy
MCBhbmQgcG9seTEzMDUKQEAgLTMxMyw2ICszMTMsMTcgQEAgd2l0aCBjb2RlY3Mub3BlbiAob3Mu
cGF0aC5qb2luIChjaXBoZXJfZGlyX291dCwgImNyeXB0by5sc3QiKSwgInciLCAidXRmLTgiKSBh
cwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjaGxvZ25ldyA9ICIlcyAlcyIgJSAo
Y2hsb2duZXcsIGNobXNnKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBuY2ggPSBU
cnVlCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY29udGludWUKKyAgICAgICAgICAgICAg
ICAgICAgICAgIGVsaWYgcmUubWF0Y2ggKCJfZ2NyeV9rZGZfc2VsZnRlc3R8Y2hlY2tfb25lfF9n
Y3J5X2tkZl9wa2RmMnxfZ2NyeV9rZGZfZGVyaXZlfG9wZW5wZ3BfczJrfGJhbGxvbl9jb250ZXh0
X3NpemV8YmFsbG9vbl8qfHBybmdfYWVzXyp8b25lc3RlcF9rZGZfKnxoa2RmXyp8eDk2M19rZGZf
KiIsIGxpbmUpIGlzIG5vdCBOb25lIGFuZCBjaXBoZXJfZmlsZSA9PSAia2RmLmMiOgorICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICMgVE9ETyBTdXBwb3J0IG90aGVyIEtERnMKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBza2lwID0gMQorICAgICAgICAgICAgICAgICAgICAgICAgICAg
IGZuYW1lID0gcmUubWF0Y2ggKCJbYS16QS1aMC05X10qIiwgbGluZSkuZ3JvdXAgKCkKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBjaG1zZyA9ICIoJXMpOiBSZW1vdmVkLiIgJSBmbmFtZQor
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlmIG5jaDoKKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgY2hsb2duZXcgPSAiJXNcbgklcyIgJSAoY2hsb2duZXcsIGNobXNnKQorICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGVsc2U6CisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGNobG9nbmV3ID0gIiVzICVzIiAlIChjaGxvZ25ldywgY2htc2cpCisgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIG5jaCA9IFRydWUKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBjb250aW51ZQogICAgICAgICAgICAgICAgICAgICAgICAgZWxzZToKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBmdy53cml0ZSAoaG9sZGxpbmUpCiAgICAgICAgICAgICAgICAgICAg
IG0gPSByZS5tYXRjaCAoIiMgKmluY2x1ZGUgPCguKik+IiwgbGluZSkKQEAgLTQzOSw3ICs0NTAs
NyBAQCB3aXRoIGNvZGVjcy5vcGVuIChvcy5wYXRoLmpvaW4gKGNpcGhlcl9kaXJfb3V0LCAiY3J5
cHRvLmxzdCIpLCAidyIsICJ1dGYtOCIpIGFzCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
bmNoID0gVHJ1ZQogICAgICAgICAgICAgICAgICAgICAgICAgY29udGludWUKIAotICAgICAgICAg
ICAgICAgICAgICBtID0gcmUubWF0Y2ggKHIiKChzdGF0aWMgKT9jb25zdCBjaGFyKCB8KVwqfHN0
YXRpYyBjb25zdCBnY3J5X21kX3NwZWNfdCBcKnwoc3RhdGljICk/Z3BnX2Vycl9jb2RlX3R8Z3Bn
X2Vycm9yX3R8dm9pZHwoc3RhdGljICk/aW50fChzdGF0aWMgKT91bnNpZ25lZCBpbnR8KHN0YXRp
YyApP2djcnlfZXJyX2NvZGVfdHxzdGF0aWMgZ2NyeV9tcGlfdHxzdGF0aWMgdm9pZHx2b2lkfHN0
YXRpYyBlbGxpcHRpY19jdXJ2ZV90KSAqJCIsIGxpbmUpCisgICAgICAgICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAociIoKHN0YXRpYyApP2NvbnN0IGNoYXIoIHwpXCp8c3RhdGljIGNvbnN0IGdj
cnlfbWRfc3BlY190IFwqfChzdGF0aWMgKT9ncGdfZXJyX2NvZGVfdHxncGdfZXJyb3JfdHx2b2lk
fChzdGF0aWMgKT9pbnR8KHN0YXRpYyApP3Vuc2lnbmVkIGludHwoc3RhdGljICk/Z2NyeV9lcnJf
Y29kZV90fHN0YXRpYyBnY3J5X21waV90fHN0YXRpYyB2b2lkfHZvaWR8c3RhdGljIGVsbGlwdGlj
X2N1cnZlX3R8c3RhdGljIHU2NHxzdGF0aWMgc2l6ZV90KSAqJCIsIGxpbmUpCiAgICAgICAgICAg
ICAgICAgICAgIGlmIG5vdCBtIGlzIE5vbmU6CiAgICAgICAgICAgICAgICAgICAgICAgICBob2xk
ID0gVHJ1ZQogICAgICAgICAgICAgICAgICAgICAgICAgaG9sZGxpbmUgPSBsaW5lCkBAIC01NzUs
NiArNTg2LDIwIEBAIHdpdGggY29kZWNzLm9wZW4gKG9zLnBhdGguam9pbiAoY2lwaGVyX2Rpcl9v
dXQsICJjcnlwdG8ubHN0IiksICJ3IiwgInV0Zi04IikgYXMKICAgICAgICAgICAgICAgICAgICAg
Y29uZi53cml0ZSAoIn07XG5cbiIpCiAgICAgICAgICAgICAgICAgICAgIGlmIG5jaDoKICAgICAg
ICAgICAgICAgICAgICAgICAgIGNobG9nID0gIiVzJXNcbiIgJSAoY2hsb2csIGNobG9nbmV3KQor
ICAgICAgICAgICAgICAgIGVsaWYgY2lwaGVyX2ZpbGUgPT0gImtkZi5jIjoKKyAgICAgICAgICAg
ICAgICAgICAgbW9kZmlsZXMgPSBbImtkZi5jIl0KKyAgICAgICAgICAgICAgICAgICAgaWYgbW9k
bmFtZSBpbiBleHRyYV9maWxlczoKKyAgICAgICAgICAgICAgICAgICAgICAgIG1vZGZpbGVzICs9
IGV4dHJhX2ZpbGVzW21vZG5hbWVdCisgICAgICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCJt
b2R1bGUgPSB7XG4iKQorICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBuYW1lID0g
JXM7XG4iICUgbW9kbmFtZSkKKyAgICAgICAgICAgICAgICAgICAgZm9yIHNyYyBpbiBtb2RmaWxl
czoKKyAgICAgICAgICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCIgIGNvbW1vbiA9IGxpYi9s
aWJnY3J5cHQtZ3J1Yi9jaXBoZXIvJXM7XG4iICUgc3JjKQorICAgICAgICAgICAgICAgICAgICAg
ICAgY29uZnV0aWwud3JpdGUgKCIgIGNvbW1vbiA9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdy
dWIvY2lwaGVyLyVzO1xuIiAlIHNyYykKKyAgICAgICAgICAgICAgICAgICAgY29uZi53cml0ZSAo
IiAgY2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpJztcbiIpCisgICAgICAgICAgICAgICAgICAgIGNv
bmYud3JpdGUgKCIgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknO1xuIikKKyAgICAgICAg
ICAgICAgICAgICAgY29uZi53cml0ZSAoIn07XG5cbiIpCisgICAgICAgICAgICAgICAgICAgIGlm
IG5jaDoKKyAgICAgICAgICAgICAgICAgICAgICAgIGNobG9nID0gIiVzJXNcbiIgJSAoY2hsb2cs
IGNobG9nbmV3KQogICAgICAgICAgICAgICAgIGVsaWYgaXNjIGFuZCBjaXBoZXJfZmlsZSBub3Qg
aW4gZXh0cmFfZmlsZXNfbGlzdDoKICAgICAgICAgICAgICAgICAgICAgcHJpbnQgKCJXQVJOSU5H
OiBDIGZpbGUgaXNuJ3QgYSBtb2R1bGU6ICVzIiAlIGNpcGhlcl9maWxlKQogICAgICAgICAgICAg
ICAgICAgICBvcy5yZW1vdmUgKG91dGZpbGUpCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
