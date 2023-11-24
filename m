Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E415C61D97
	for <grub-devel@archiver.kernel.org>; Fri, 24 Nov 2023 08:34:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6Rd2-00072a-B1; Fri, 24 Nov 2023 03:33:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r6Rd0-00072P-1a
 for grub-devel@gnu.org; Fri, 24 Nov 2023 03:33:34 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r6Rcw-0007gH-S8
 for grub-devel@gnu.org; Fri, 24 Nov 2023 03:33:33 -0500
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 1B4A93FDF0
 for <grub-devel@gnu.org>; Fri, 24 Nov 2023 08:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700814806;
 bh=O9cCNaHra4KweyGxm0AFk+znvfFNtqUOHpwoZP+BbDU=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=laUrvd/pwCcub74DFzYh8GjwQakzdkRkC0boDydUERw5c9lEBd04dYKJipTrpNvRf
 zAvnWQWj4I5sRigSfKjxEcByA7SvJ/u9M0lvcerZ2cK7uNrrNpugbNnRLZ7sf6azOF
 xJte+KF2yFu9JMCvXiy2h4zLTFYvBb0seJ40khJqbqsZ0C0avoAscyBtYE2PYeFksw
 nN5Tt5Zz9//9K1ApYVvjiSBa1V+p1jlRRjuGnnk0/HZk7eUnQo7+pHIKwwC/AuiwLA
 vCuQj02WsdhzlstPwK58kvAOp6TupXEn4KSjGRajx/qiWJ7cjfkYyI+cm0iRS+Pasp
 TqhFrjL2a0A+A==
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-54442ba286fso999741a12.2
 for <grub-devel@gnu.org>; Fri, 24 Nov 2023 00:33:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700814805; x=1701419605;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=O9cCNaHra4KweyGxm0AFk+znvfFNtqUOHpwoZP+BbDU=;
 b=GxiRzaegNb9c0sK078VPPUyGLnUGiWMInX9dwpVfi4Wasx0gZ6dsm2whCX8hZMnp5/
 NnM1i9boQtDISxujNND4YUsFXLtSu2iH/7Ucalj7lz/u9NBLbqF/32VMFNlnijcuhW3w
 HhYMlfayjlziTku39floDBAuHz6PTuif3mZTXZY7LHAyrqSsXebv9bF5k81y+UtJ7Nhv
 d2473IbQjGa6JC59533O11uC1OD9Hu3+8I9Hkgpwr7b2rMYpYeHZmR3m+ZPlb3jnYjHo
 lN5ejBbbSEhqa2LhO2cuR1pfTLofurIzxsOz/6buMNNhYql0nLrAiUhLbwfizHxW9Z9V
 cS8w==
X-Gm-Message-State: AOJu0YzeMxSykbaItwHSR9tAMNKoAwei6uTLzTIyROLDeZeVaYXki9RA
 CT2AU5kw+DTMx83achLJwPVOc67yHzXVonQgjgJv016iPXZd1HOySmAiLt778tbvNd63/5Hn8Na
 ModlsZOL/I6EwYUzRuQ0n9NCfGOV3/hoH+JklmgE=
X-Received: by 2002:a50:ab19:0:b0:53e:7f73:dfbe with SMTP id
 s25-20020a50ab19000000b0053e7f73dfbemr1328594edc.11.1700814805813; 
 Fri, 24 Nov 2023 00:33:25 -0800 (PST)
X-Google-Smtp-Source: AGHT+IFTdnRsWxACup77plk8ORO11ZIG0ItdAhAbb1+9haTpB/UWClD93PoJnM2rVquYaVHEVQnD1A==
X-Received: by 2002:a50:ab19:0:b0:53e:7f73:dfbe with SMTP id
 s25-20020a50ab19000000b0053e7f73dfbemr1328572edc.11.1700814805406; 
 Fri, 24 Nov 2023 00:33:25 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 by10-20020a0564021b0a00b0054868b36118sm1522499edb.32.2023.11.24.00.33.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 Nov 2023 00:33:25 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4] grub-install: Delay copying files to {grubdir,
 platdir} after install_device was validated.
Date: Fri, 24 Nov 2023 08:32:57 +0000
Message-Id: <20231124083256.4140789-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.058,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UHJldmlvdXNseSBncnViLWluc3RhbGwgY29waWVkIG1vZHVsZXMgdG8gZ3J1YmRpciBiZWZvcmUg
ZG9pbmcgYW55IHZhbGlkYXRpb24gb24KdGhlIGluc3RhbGxfZGV2aWNlLgoKV2hlbiBncnViLWlu
c3RhbGwgd2FzIGNhbGxlZCB3aXRoIGFuIGludmFsaWQgaW5zdGFsbF9kZXZpY2UsIG1vZHVsZXMK
d2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQgb3V0IGFuZCB3YXMg
Zm9yY2VkIHRvIHJlbHkKb24gYXRleGl0IHJvbGxiYWNrLgoKVGhpcyBwYXRjaCBkZWxheXMgY29w
eWluZyB0aGUgbW9kdWxlcyBhZnRlciBhdCBsZWFzdCBzb21lIGluc3RhbGxfZGV2aWNlCnZhbGlk
YXRpb24gd2FzIGRvbmUsIGFuZCB0aHVzIHJlZHVjZXMgcmVsaWFuY2Ugb24gc3VjY2Vzc2Z1bCBy
b2xsYmFjay4KClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2Fs
LmNvbT4KLS0tCiB1dGlsL2dydWItaW5zdGFsbC5jIHwgMzggKysrKysrKysrKysrKysrKysrKyst
LS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxOCBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFsbC5jIGIvdXRpbC9ncnVi
LWluc3RhbGwuYwppbmRleCAxYWQwNGRiMzYuLjlmZWI0ZWE5ZSAxMDA2NDQKLS0tIGEvdXRpbC9n
cnViLWluc3RhbGwuYworKysgYi91dGlsL2dydWItaW5zdGFsbC5jCkBAIC0xMjkxLDEzICsxMjkx
LDYgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAl9CiAgICAgfQogCi0gIGdydWJf
aW5zdGFsbF9jb3B5X2ZpbGVzIChncnViX2luc3RhbGxfc291cmNlX2RpcmVjdG9yeSwKLQkJCSAg
IGdydWJkaXIsIHBsYXRmb3JtKTsKLQotICBjaGFyICplbnZmaWxlID0gZ3J1Yl91dGlsX3BhdGhf
Y29uY2F0ICgyLCBncnViZGlyLCAiZ3J1YmVudiIpOwotICBpZiAoIWdydWJfdXRpbF9pc19yZWd1
bGFyIChlbnZmaWxlKSkKLSAgICBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChlbnZmaWxl
KTsKLQogICBzaXplX3QgbmRldiA9IDA7CiAKICAgLyogV3JpdGUgZGV2aWNlIHRvIGEgdmFyaWFi
bGUgc28gd2UgZG9uJ3QgaGF2ZSB0byB0cmF2ZXJzZSAvZGV2IGV2ZXJ5IHRpbWUuICAqLwpAQCAt
MTM4NCwxOCArMTM3Nyw3IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAJCSAgICAg
ICB0KTsKICAgICBmcmVlICh0KTsKICAgfQotICBsb2FkX2NmZyA9IGdydWJfdXRpbF9wYXRoX2Nv
bmNhdCAoMiwgcGxhdGRpciwKLQkJCQkgICJsb2FkLmNmZyIpOwotCi0gIGdydWJfdXRpbF91bmxp
bmsgKGxvYWRfY2ZnKTsKIAotICBpZiAoZGVidWdfaW1hZ2UgJiYgZGVidWdfaW1hZ2VbMF0pCi0g
ICAgewotICAgICAgbG9hZF9jZmdfZiA9IGdydWJfdXRpbF9mb3BlbiAobG9hZF9jZmcsICJ3YiIp
OwotICAgICAgaGF2ZV9sb2FkX2NmZyA9IDE7Ci0gICAgICBmcHJpbnRmIChsb2FkX2NmZ19mLCAi
c2V0IGRlYnVnPSclcydcbiIsCi0JICAgICAgZGVidWdfaW1hZ2UpOwotICAgIH0KICAgY2hhciAq
cHJlZml4X2RyaXZlID0gTlVMTDsKICAgY2hhciAqaW5zdGFsbF9kcml2ZSA9IE5VTEw7CiAKQEAg
LTE0MTksNiArMTQwMSwyNiBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogCX0KICAg
ICB9CiAKKyAgZ3J1Yl9pbnN0YWxsX2NvcHlfZmlsZXMgKGdydWJfaW5zdGFsbF9zb3VyY2VfZGly
ZWN0b3J5LAorICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1YmRpciwgcGxhdGZvcm0pOwor
CisgIGNoYXIgKmVudmZpbGUgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJn
cnViZW52Iik7CisgIGlmICghZ3J1Yl91dGlsX2lzX3JlZ3VsYXIgKGVudmZpbGUpKQorICAgIGdy
dWJfdXRpbF9jcmVhdGVfZW52YmxrX2ZpbGUgKGVudmZpbGUpOworCisgIGxvYWRfY2ZnID0gZ3J1
Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBwbGF0ZGlyLAorICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICJsb2FkLmNmZyIpOworCisgIGdydWJfdXRpbF91bmxpbmsgKGxvYWRfY2ZnKTsK
KworICBpZiAoZGVidWdfaW1hZ2UgJiYgZGVidWdfaW1hZ2VbMF0pCisgICAgeworICAgICAgbG9h
ZF9jZmdfZiA9IGdydWJfdXRpbF9mb3BlbiAobG9hZF9jZmcsICJ3YiIpOworICAgICAgaGF2ZV9s
b2FkX2NmZyA9IDE7CisgICAgICBmcHJpbnRmIChsb2FkX2NmZ19mLCAic2V0IGRlYnVnPSclcydc
biIsCisgICAgICAgICAgICAgIGRlYnVnX2ltYWdlKTsKKyAgICB9CisKICAgaWYgKCFoYXZlX2Fi
c3RyYWN0aW9ucykKICAgICB7CiAgICAgICBpZiAoKGRpc2tfbW9kdWxlICYmIGdydWJfc3RyY21w
IChkaXNrX21vZHVsZSwgImJpb3NkaXNrIikgIT0gMCkKLS0gCjIuMzkuMgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
