Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CC24CAC599
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 06:38:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyPKh-0007SX-Fo; Tue, 16 Sep 2025 02:38:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uyPKb-0007Ru-8N
 for grub-devel@gnu.org; Tue, 16 Sep 2025 02:38:26 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uyPKP-0000h9-00
 for grub-devel@gnu.org; Tue, 16 Sep 2025 02:38:23 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-45f29e5e89bso28088835e9.2
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 23:38:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1758004689; x=1758609489; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=heIQS616R6dRoO6uwaZcwZ4zNjTzLiqTaw3zRDfVuPg=;
 b=WKBXP+mSONSA8+6bKZCYsGTUxqtiD2NQCTU8uiyFS3HtoZcbtK5dBq0bigDJtVDehI
 RjEF8lG09nUGIwv34tcfFsPg71YvYtmzUYKaGJtu49AvWmYZzfqDXAZodXRXJbRQjASa
 IYM/gCKg+eJShje7wBOdA5ojeR7fuhnnt43ndMWRsIc+gibmMcK7T3odO/Kn45rbIyfk
 0swwvWnxqwBzwhdJCFM+hEWc6cLeWsmVA1ul2OqClUprSLiKURDGUE4qJsiZ16ix3VgY
 0+Nnk9pC3nVZdzaAYetmTpru/no0HQkuh3UhWWNncp2k4w7njabjUmfMMx/Rf1AqelG9
 pF4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758004689; x=1758609489;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=heIQS616R6dRoO6uwaZcwZ4zNjTzLiqTaw3zRDfVuPg=;
 b=XolOt4Z9SIduJKG91iecjWwdUDIJjMwMEfslGzZq9nVhhLg1wY4xRIwoRMEqruBsnM
 OtDE/+jZFX0sns9d3YOM8jlqZKiFFfptFytitdcnf5maV1MIKdfhgGh/H7cAP3j5cHuW
 +HsgsfH/vXsBQSQs5CBt8KdDYlTgntUzyRVpZa7G8sS/3Y6aZOgeqG2MmcSaz1jSTIdf
 SxOfGShkzEFhrFY65GFV3xmKVVEefUMcgzaa34jTx+QEQcqHr8cGt1ZNnwNVLTHv/7Yq
 8Gg+ykE0AYcf69KVliQR5SsztPAnSgIsp4xvsug3aeaFzE9tAskaMpYrceVLvTLMCIk/
 LepQ==
X-Gm-Message-State: AOJu0YxvFocgkWSHu3FSePJ8frZmSWgvHWfwY7N2N3QQdVCpFv6pjUBm
 5P+GCItLzlBqLMQqaBx7ICEnZoPNPkmnK322apeDyAWbL6Ur028ZmefWGK1f06Gnvf1ekxc0HuA
 jtFyZ
X-Gm-Gg: ASbGncucj8zVzzBtuwsT1vKkzp5QzJmyjaGz3oVrbjQZt0CDtmJOfPK/qMVJ9rd6vOd
 y4PSbhZIg4/vplQhsOPrMs/2QtL3kKv+ZRuzG64zvWmzTWQB9Q376L2aUyrOyu4yY/5x7W7Ccv7
 QAZphnfA+psi/lpgMkq8ODA9+WHH4LqvfX7gCNyKDcB5BWhy/jFtM/zPT96fwZDiBgm3Xw8DgyH
 p7logzVooCIZAJ6YBCNuuHJVWxAaso/u37XoecqUcDM4kdAhujqgd7CRfTFDMZzMJAr2/8VWUM4
 NJ5d6cc9bQVZJws2Dlw1x40bP3PXDLcPqO5rrkwCA+TfnJnH95aUqVZmN35vrLHeht8JZhK2oHd
 eCbHPRHKRyHs8njblZEtXXe6+gbZbmKLWyRka9JHFk/Chkje4Ibih/DfwuqKbz45mFETCD5uM4s
 /61YG1yYRBj3CvU7i7/l9mWt6ZeQ==
X-Google-Smtp-Source: AGHT+IF6KK9vemhuZgYNForbHEdyM8+VF79q3mn8KDER0YbZ8GWZRKnboVBu0+B4gu/hCmnx4S2F9Q==
X-Received: by 2002:a05:6000:230b:b0:3d4:f5c2:d805 with SMTP id
 ffacd0b85a97d-3e7657985a4mr11800229f8f.16.1758004689488; 
 Mon, 15 Sep 2025 23:38:09 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-3bfe-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:3bfe:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b54a35ca2basm13326449a12.12.2025.09.15.23.38.08
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 23:38:08 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] getroot: Skip mount points in grub_find_device
Date: Tue, 16 Sep 2025 14:38:05 +0800
Message-ID: <20250916063805.181388-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=mchang@suse.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdydWJfZmluZF9kZXZpY2UgZnVuY3Rpb24gc2NhbnMgYSBzdGFydGluZyBkaXJlY3Rvcnks
IHR5cGljYWxseQovZGV2LCBmb3IgZGV2aWNlIGZpbGVzIHdpdGggbWF0Y2hpbmcgbWFqb3IgYW5k
IG1pbm9yIG51bWJlcnMuIER1cmluZwp0aGlzIHByb2Nlc3MsIGl0IHJlY3Vyc2l2ZWx5IGRlc2Nl
bmRzIGludG8gc3ViZGlyZWN0b3JpZXMuCgpIb3dldmVyLCB0aGlzIGNhbiBzaWduaWZpY2FudGx5
IHNsb3cgZG93biB0aGUgc2NhbiBpZiBhIHN1YmRpcmVjdG9yeSBpcwphIG1vdW50IHBvaW50IG5v
dCByZWxhdGVkIHRvIGRldnRtcGZzLCBlc3BlY2lhbGx5IGlmIGl0IGNvbnRhaW5zIGEgbGFyZ2UK
bnVtYmVyIG9mIGZpbGVzLgoKVGhpcyBwYXRjaCBtb2RpZmllcyBncnViX2ZpbmRfZGV2aWNlKCkg
dG8gc2tpcCBzdWJkaXJlY3RvcmllcyB0aGF0IGFyZQptb3VudCBwb2ludHMuIEEgbW91bnQgcG9p
bnQgaXMgZGV0ZWN0ZWQgYnkgY29tcGFyaW5nIHRoZSBzdF9kZXYgb2YgdGhlCnN1YmRpcmVjdG9y
eSBhZ2FpbnN0IHRoYXQgb2YgdGhlIHBhcmVudCBvciBzdGFydGluZyBkaXJlY3RvcnkuIFdoaWxl
CnRoaXMgbWV0aG9kIGRvZXMgbm90IGNhdGNoIGFsbCB0eXBlcyBvZiBtb3VudHMsIGZvciBlZyBi
aW5kIG1vdW50cywgaXQKaXMgYSBwcmFjdGljYWwgc29sdXRpb24gdGhhdCBhdm9pZHMgdGhlIG5l
ZWQgdG8gcGFyc2UgL3Byb2Mvc2VsZi9tb3VudHMuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENo
YW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5j
IHwgMTQgKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jIGIvZ3J1Yi1jb3JlL29z
ZGVwL3VuaXgvZ2V0cm9vdC5jCmluZGV4IGM3YWEyMDJhYi4uYzNmYzI4Y2E4IDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL3Vu
aXgvZ2V0cm9vdC5jCkBAIC0zNTMsNiArMzUzLDcgQEAgZ3J1Yl9maW5kX2RldmljZSAoY29uc3Qg
Y2hhciAqZGlyLCBkZXZfdCBkZXYpCiAgIERJUiAqZHA7CiAgIHN0cnVjdCBzYXZlZF9jd2Qgc2F2
ZWRfY3dkOwogICBzdHJ1Y3QgZGlyZW50ICplbnQ7CisgIHN0cnVjdCBzdGF0IHN0X2RpcjsKIAog
ICBpZiAoISBkaXIpCiAgICAgZGlyID0gIi9kZXYiOwpAQCAtMzYxLDYgKzM2MiwxMiBAQCBncnVi
X2ZpbmRfZGV2aWNlIChjb25zdCBjaGFyICpkaXIsIGRldl90IGRldikKICAgaWYgKCEgZHApCiAg
ICAgcmV0dXJuIDA7CiAKKyAgaWYgKHN0YXQgKGRpciwgJnN0X2RpcikgPCAwKQorICAgIHsKKyAg
ICAgIGNsb3NlZGlyIChkcCk7CisgICAgICByZXR1cm4gMDsKKyAgICB9CisKICAgaWYgKHNhdmVf
Y3dkICgmc2F2ZWRfY3dkKSA8IDApCiAgICAgewogICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMi
LCBfKCJjYW5ub3Qgc2F2ZSB0aGUgb3JpZ2luYWwgZGlyZWN0b3J5IikpOwpAQCAtNDEwLDYgKzQx
NywxMyBAQCBncnViX2ZpbmRfZGV2aWNlIChjb25zdCBjaGFyICpkaXIsIGRldl90IGRldikKIAkg
IC8qIEZpbmQgaXQgcmVjdXJzaXZlbHkuICAqLwogCSAgY2hhciAqcmVzOwogCisJICAvKiBTa2lw
IG1vdW50IHBvaW50ICovCisJICBpZiAoc3Quc3RfZGV2ICE9IHN0X2Rpci5zdF9kZXYpCisJICAg
IHsKKwkgICAgICBncnViX3V0aWxfaW5mbyAoInNraXAgbW91bnQgcG9pbnQgJXMvJXMiLCBkaXIs
IGVudC0+ZF9uYW1lKTsKKwkgICAgICBjb250aW51ZTsKKwkgICAgfQorCiAJICByZXMgPSBncnVi
X2ZpbmRfZGV2aWNlIChlbnQtPmRfbmFtZSwgZGV2KTsKIAogCSAgaWYgKHJlcykKLS0gCjIuNTEu
MAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
