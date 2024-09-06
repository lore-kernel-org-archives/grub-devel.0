Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A375FCE7AF5
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV1R-0006ZI-Td; Fri, 06 Sep 2024 05:12:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1P-0006QD-6n
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:51 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1N-0002o6-FF
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:50 -0400
Received: by mail-wr1-x442.google.com with SMTP id
 ffacd0b85a97d-374c1e5fe79so1054306f8f.1
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613968; x=1726218768; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RIuoQtaVYmDSfY85UROXlS0SAzt1pAdAnqMiobCmRO8=;
 b=EFEZu3S5ngGSsmI4TxL+YzpM2pG4Vl0Rxe4+ccQ620IF2wckKTtuyULNxHgkaQ7YBx
 oO+s2p51IVpcuUbRgYIVdaQf04M2bNKUoV/9hCkOoQH15h0TF1kBEH49m9qH3XdP/N1v
 SQjfTSNxTCgrGlurhSM/JVSnpcsNSH2bqhht0wZiu50p3WvEe6RDVo9CoLRbkqe7H700
 XhpybND6Gr9RBXFLl9k5xRWGckoRjgohgmVEhYRmTiTPXwtsSvqcvzP4fi3KXfwJtUHd
 0IX2k2bBr83T2ZIjdRUZLnBhpzIJRlJkqqWTk9j7OcrqNGplUrzmPbljZTpczDxanv3o
 CMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613968; x=1726218768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RIuoQtaVYmDSfY85UROXlS0SAzt1pAdAnqMiobCmRO8=;
 b=sac37F9SA/WyBf6v0srKNkZrkt/10OMHqk9ibLcDTyDSKa66cK5ng5nvy6FZ/ZZVv7
 mOuwgbgQbj8umVWGa2MuQp7cGMQTfEaykpLYV2Diftc1QUEoFv4Im21KDjO5KtuoTNGJ
 QOYudc3Csk0WDAEQktM9P8PpO8ZQMcE7n07nxL9H+vT9DoACi+fW9usrTifjjgkZjAf1
 iedZpjzaqd2mxTrJPZGn2Q06ZPjzciZNacUHjmeaDtWgSX4kiyQruyUVE3SpXdyq4H7d
 kSvL6pucjoZTQhZqjmKZbhrZ3ZJSzM7STsMZsn29AK1IozRGqEj50K9E7MYgaBlzGDl4
 OyAQ==
X-Gm-Message-State: AOJu0YzmyNu999UigNMdHA3kWDg8Oqo4iWGp+WVwVU3vD3PUSixjgyWP
 n4gBmcZ28Y68BbwlRlyopDBF4meY27tld76juJami6yoW12KGpx8LDzEsL/P4Vpsb5ZwA/aPejv
 MwCXcyQ==
X-Google-Smtp-Source: AGHT+IHuJ2e055I8cT38i4E+SqCmqkvo39WpcwlXY15yTWghm6hsR4XBHLXLy1vkmRGZ9r1kqtKltg==
X-Received: by 2002:a5d:5e10:0:b0:378:8aaa:9cd6 with SMTP id
 ffacd0b85a97d-3788aaa9d24mr855006f8f.49.1725613967794; 
 Fri, 06 Sep 2024 02:12:47 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7178bfb84fbsm2597263b3a.86.2024.09.06.02.12.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:47 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 26/33] tpm2_key_protector: Implement NV index
Date: Fri,  6 Sep 2024 17:11:18 +0800
Message-Id: <20240906091125.11570-27-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::442;
 envelope-from=glin@suse.com; helo=mail-wr1-x442.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiAuLi4vY29tbWFuZHMvdHBtMl9rZXlf
cHJvdGVjdG9yL21vZHVsZS5jICAgICAgfCAyMyArKysrKysrKysrKysrKystLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCBlZWZhNzEwNjguLjBh
ZDQwYmNiNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rv
ci9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21v
ZHVsZS5jCkBAIC05NzMsMTEgKzk3MywyNiBAQCB0cG0yX3Byb3RlY3Rvcl9zcmtfcmVjb3ZlciAo
Y29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0b3JfY29udGV4dCAqY3R4LAogfQogCiBzdGF0
aWMgZ3J1Yl9lcnJfdAotdHBtMl9wcm90ZWN0b3JfbnZfcmVjb3ZlciAoY29uc3Qgc3RydWN0IGdy
dWJfdHBtMl9wcm90ZWN0b3JfY29udGV4dCAqY3R4IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwK
LQkJCSAgIGdydWJfdWludDhfdCAqKmtleSBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCi0JCQkg
ICBncnViX3NpemVfdCAqa2V5X3NpemUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQordHBtMl9w
cm90ZWN0b3JfbnZfcmVjb3ZlciAoY29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0b3JfY29u
dGV4dCAqY3R4LAorCQkJICAgZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3NpemVfdCAqa2V5X3Np
emUpCiB7Ci0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5URURfWUVU
LCAiTlYgSW5kZXggbW9kZSBpcyBub3QgaW1wbGVtZW50ZWQgeWV0Iik7CisgIFRQTV9IQU5ETEVf
dCBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtleV9wb2xpY3lfdCBwb2xpY3lfc2Vx
ID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyogQ3JlYXRlIGEgYmFzaWMgcG9saWN5
IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2VsZWN0aW9uICovCisgIGVyciA9IHRw
bTJfcHJvdGVjdG9yX3NpbXBsZV9wb2xpY3lfc2VxIChjdHgsICZwb2xpY3lfc2VxKTsKKyAgaWYg
KGVyciAhPSBHUlVCX0VSUl9OT05FKQorICAgIGdvdG8gZXhpdDsKKworICBlcnIgPSB0cG0yX3By
b3RlY3Rvcl91bnNlYWwgKHBvbGljeV9zZXEsIHNlYWxlZF9oYW5kbGUsIGtleSwga2V5X3NpemUp
OworCisgZXhpdDoKKyAgZ3J1Yl90cG0yX2ZsdXNoY29udGV4dCAoc2VhbGVkX2hhbmRsZSk7CisK
KyAgZ3J1Yl90cG0ya2V5X2ZyZWVfcG9saWN5X3NlcSAocG9saWN5X3NlcSk7CisKKyAgcmV0dXJu
IGVycjsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
