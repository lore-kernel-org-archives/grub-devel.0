Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 324A1C46CD4
	for <grub-devel@archiver.kernel.org>; Fri, 29 Dec 2023 09:08:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rJ8r0-0005Cn-GL; Fri, 29 Dec 2023 04:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rJ8qy-0005CZ-DW
 for grub-devel@gnu.org; Fri, 29 Dec 2023 04:08:28 -0500
Received: from mail-lf1-x141.google.com ([2a00:1450:4864:20::141])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rJ8qw-0006Xc-Ej
 for grub-devel@gnu.org; Fri, 29 Dec 2023 04:08:27 -0500
Received: by mail-lf1-x141.google.com with SMTP id
 2adb3069b0e04-50e7dff3e9fso3664792e87.2
 for <grub-devel@gnu.org>; Fri, 29 Dec 2023 01:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1703840903; x=1704445703; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=5ESgVGj6f/ma/lPVL1tEYCiHuou72TuAlyn/lEn07yU=;
 b=bOKuxxuYqv95zAwYYdEK/w9yIt5CZCjy8SKd3m7g9OnXJiRRBZ5+uMfBI1DxVrety+
 aLuH74GbTg7GmzwH2B+3aNvsyrJRJGN8NrrIStuo4BZ0uWZQZaYe0miIFmVMLExzcO9Y
 2kbsIXdASOIM1Etn58rqJPMZhk4nsqc+xZvUqI3Zvh/YGKhSIcHs8u/HFm38mQ5Bio02
 DIuCCAGB5DuzfM2nfQq98WyXFS/pyDhyDX7P36Uy1mSphkyvA5TCBeUQJelyQaxbQ0gB
 UANfxOcgVrJd03cVCNB1YPPlWADvcAp8irkk/B2vYDhhPBGlgX12cCol0GUqllGZ+Q2n
 8Bhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703840903; x=1704445703;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5ESgVGj6f/ma/lPVL1tEYCiHuou72TuAlyn/lEn07yU=;
 b=LwY5R1VecXGOMZMmiJfLgyrcyAu3HmYVVRk3Lbrg67XksTnU/1UqRPabJyqfoIFVwi
 +gZcgAEwGsI9PZcfULL1ZmDDtlipLNY4Il6pDgfXRXdEHDg6c+MEG+sNLuEP2gnhIBt/
 tB2b/PKijgSjnslATU6p4z7mzSpmwe91ITibWOIsryypltqdiiCXv9ZQ4Cx3IFTT6CJH
 OfUvhZzxdHbC77ijb2287quIuSOjmfKoHPE9OVMZ3pnun0SwiilfYj83XpUAC/hJNr0p
 aqVLoI99HOtck6EbYebMs0KbSQL4sZU/yt7SQmRaW/m11HsgstEXrO3mbyDzjEhovvfr
 RQtw==
X-Gm-Message-State: AOJu0YwVAKUbg2c6/agGTf3CqzO3Io50Qum+zjkupmsEDqLGJrrQJ31C
 ew8nSdYR2IYV7eGc4pw0NQFnGEU6GAZ5AWiGDGM3OmaC5BQCEA==
X-Google-Smtp-Source: AGHT+IEIsOS18RB3SaNArjA4/2rhYPAcfdllxbK5jQa361cFPMqOPmOQQvtrNyFW3UFCGOvWxJJPhQ==
X-Received: by 2002:a05:6512:130b:b0:50e:85be:e03c with SMTP id
 x11-20020a056512130b00b0050e85bee03cmr2474182lfu.101.1703840903421; 
 Fri, 29 Dec 2023 01:08:23 -0800 (PST)
Received: from localhost (111-240-131-127.dynamic-ip.hinet.net.
 [111.240.131.127]) by smtp.gmail.com with ESMTPSA id
 b33-20020a630c21000000b005cd7dd8708dsm14144235pgl.52.2023.12.29.01.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 29 Dec 2023 01:08:22 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] tests: switch password quality check off for luks2 test
Date: Fri, 29 Dec 2023 17:08:20 +0800
Message-Id: <20231229090820.31981-1-glin@suse.com>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::141;
 envelope-from=glin@suse.com; helo=mail-lf1-x141.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBhZGRpbmcvY2hhbmdpbmcgdGhlIHBhc3N3b3JkIGZvciB0aGUgbHVrczIgcGFydGl0aW9u
LCBjcnlwdHNldHVwCm1heSByZWplY3QgdGhlIGNvbW1hbmQgZHVlIHRvIHRoZSB3ZWFrIHBhc3N3
b3JkLiBTaW5jZSB0aGlzIGlzIG9ubHkgZm9yCnRlc3RpbmcsIGFkZCAnLS1mb3JjZS1wYXNzd29y
ZCcgdG8gc3dpdGNoIHBhc3N3b3JkIHF1YWxpdHkgY2hlY2sgb2ZmIHRvCmF2b2lkIHRoZSB1bmV4
cGVjdGVkIGZhaWx1cmUuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
LS0tCiB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL2dydWJf
Y21kX2NyeXB0b21vdW50LmluIGIvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KaW5kZXgg
NDU3OGFiNzA5Li5mNGQ4ZjM1NDcgMTAwNjQ0Ci0tLSBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21v
dW50LmluCisrKyBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCkBAIC0xNzMsNyArMTcz
LDcgQEAgZXZhbCB0ZXN0Y2FzZV9mYWlsICInTFVLUzIgdGVzdCB3aXRoIGFyZ29uMiBwYmtkZjon
IiBcCiAjIEFkZCBnb29kIHBhc3N3b3JkIHRvIHNlY29uZCBzbG90IGFuZCBjaGFuZ2UgZmlyc3Qg
c2xvdCB0byB1bmNoZWNrZWQgcGFzc3dvcmQKIGNzc2NyaXB0PWBta3RlbXAgIiR7VE1QRElSOi0v
dG1wfS90bXAuWFhYWFhYWFhYWCJgIHx8IGV4aXQgOTkKIGNhdCA+JGNzc2NyaXB0IDw8J0VPRicK
LSAgICBDU09QVFM9Ii0tcGJrZGYtZm9yY2UtaXRlcmF0aW9ucyAxMDAwIC0tcGJrZGY9cGJrZGYy
IgorICAgIENTT1BUUz0iLS1wYmtkZi1mb3JjZS1pdGVyYXRpb25zIDEwMDAgLS1wYmtkZj1wYmtk
ZjIgLS1mb3JjZS1wYXNzd29yZCIKICAgICBjcnlwdHNldHVwICRDU09QVFMgLS1rZXktZmlsZSAk
bHVrc2tleWZpbGUgbHVrc0FkZEtleSAkbHVrc2Rpc2tmaWxlICRsdWtza2V5ZmlsZQogICAgIGVj
aG8gIm5ld3Bhc3MiIHwgY3J5cHRzZXR1cCAkQ1NPUFRTIC0ta2V5LWZpbGUgJGx1a3NrZXlmaWxl
IC0ta2V5LXNsb3QgMCBsdWtzQ2hhbmdlS2V5ICRsdWtzZGlza2ZpbGUKIEVPRgotLSAKMi4zNS4z
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
