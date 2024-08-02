Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D557C3DA4A
	for <grub-devel@archiver.kernel.org>; Fri,  2 Aug 2024 10:52:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sZptO-0003SO-S3; Fri, 02 Aug 2024 06:52:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sZptM-0003Rr-5u
 for grub-devel@gnu.org; Fri, 02 Aug 2024 06:52:13 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sZptK-0004il-5W
 for grub-devel@gnu.org; Fri, 02 Aug 2024 06:52:11 -0400
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9223C3F886
 for <grub-devel@gnu.org>; Fri,  2 Aug 2024 10:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1722595926;
 bh=vHpZQKJQWvnduaVTKZquQSRs/AgGm3hZZW1UjN1H+bo=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=LHRDdU436NUthkteOncmnQdjkbWUxYywbDxHCbZRbxUPEAnBbFTTRr3YOa59JFfEX
 jhUQVhsuld3j3tqdi9cDPi7kvz6TYtAYFSm5pLKfQw+QTAt0EpgwEnDCqDN2dDRawi
 o0KZe0FSbxzrVKLBiOwK5RIlvlUP8ofZtUy9cN4ZXHaApil7ZO/Cj8/nRRSpot+rmR
 U70NF70H8sqZs3hFhdvJ/ycoN0o8LjOIV+/mwyoFMAAE82c8UoC26VQhymyhmlneO+
 ltI5nvWl0TV5h1TshF9ffMHRYnBNPHmt8pxHCrxmAbuDzAxO1udViWsygzwR7RJmkb
 OJegMOLS2U/wA==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2ef286cf0e8so83786961fa.0
 for <grub-devel@gnu.org>; Fri, 02 Aug 2024 03:52:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1722595925; x=1723200725;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vHpZQKJQWvnduaVTKZquQSRs/AgGm3hZZW1UjN1H+bo=;
 b=rsUGGbsnaGmKjchTAtcGDMe9Ejb5SHuk0VGz5ZHwDEy/554Mln+2rNRqQgQT0QXghq
 IxXZo1QE5JPQh7MwCHemz6e+THLbFeUixb4HKWI5Gt2QSatdu86eHZDLTiAILF1n1AP0
 i89GfjQwhELUoIRYMuInzsziycSw3s0vRPY3raaGS+0wgpBCiVtNDw/u60XPTSqCBVoN
 XqY3Sr0WTDw7uvA8lzuEdTpxm3Vw54UzAGj0eFlaAaNCKHd4I+wlmBjZPh711yxrPnZE
 iztLXNCust/MVKSmUixVblcm4u3h71q1JB9Ou/rAa4WNe53Qg/wpe6MJhLCFAGA/1Lhu
 UGrw==
X-Gm-Message-State: AOJu0YxFwer+8jZxTaiqiQvHJlXlkuOa1dbXzb4YRARnTQu1np2iBPR5
 e2xX+MkH7kfLJq3UCNnSEYvtcgHY+ifdNdaxOtvuWT/NbWT6c68wLxVVeJxCOxmKLABtLdyEA1w
 zqnwgs3onhyQLWS8lccDb1dwZ3K+bOVjHh3+RkR9LLudLVur2WIwlTmNlqspuopnT5oG/+MO1
X-Received: by 2002:a2e:8747:0:b0:2ef:2cbc:9074 with SMTP id
 38308e7fff4ca-2f15aabcb76mr21901841fa.21.1722595925461; 
 Fri, 02 Aug 2024 03:52:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGPld+zD2lNMWa7h1x4Y7Eo6hObdyavAbX+O/W4OcaxzIyQksuqbX0MPc7yUFqaFgF7eIjCvA==
X-Received: by 2002:a2e:8747:0:b0:2ef:2cbc:9074 with SMTP id
 38308e7fff4ca-2f15aabcb76mr21901631fa.21.1722595924800; 
 Fri, 02 Aug 2024 03:52:04 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-428e6e7cbd2sm28352055e9.38.2024.08.02.03.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 02 Aug 2024 03:52:04 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] efi/chainloader: Do not print device path of chainloaded file
Date: Fri,  2 Aug 2024 11:52:02 +0100
Message-Id: <20240802105202.51473-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.124,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXNlcnMgaGF2ZSBubyByZWFzb24gdG8gc2VlIHRoaXMgd2l0aG91dCBleHBsaWN0aWx5IGFza2lu
ZyBmb3IgaXQsIGFuZAppdCBjYW4gYnJlYWsgZ3JhcGhpY2FsIGJvb3QuCgpTaWduZWQtb2ZmLWJ5
OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8IDQgLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyBi
L2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKaW5kZXggZWI4MzNiNjc4Li4xMWI2
NGFjMWIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKKysr
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwpAQCAtMTgzLDcgKzE4Myw2IEBA
IG1ha2VfZmlsZV9wYXRoIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCwgY29uc3QgY2hhciAq
ZmlsZW5hbWUpCiAgIC8qIEZpbGwgdGhlIGZpbGUgcGF0aCBmb3IgdGhlIGRpcmVjdG9yeS4gICov
CiAgIGQgPSAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAqKSAoKGNoYXIgKikgZmlsZV9wYXRoCiAJ
CQkJICArICgoY2hhciAqKSBkIC0gKGNoYXIgKikgZHApKTsKLSAgZ3J1Yl9lZmlfcHJpbnRfZGV2
aWNlX3BhdGggKGQpOwogICBpZiAoY29weV9maWxlX3BhdGggKChncnViX2VmaV9maWxlX3BhdGhf
ZGV2aWNlX3BhdGhfdCAqKSBkLAogCQkgICAgICBkaXJfc3RhcnQsIGRpcl9lbmQgLSBkaXJfc3Rh
cnQpICE9IEdSVUJfRVJSX05PTkUpCiAgICAgewpAQCAtMjcwLDkgKzI2OSw2IEBAIGdydWJfY21k
X2NoYWlubG9hZGVyIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LAogICAgICAgZmlsZV9wYXRoID0gbWFrZV9maWxlX3BhdGggKGRwLCBmaWxlbmFtZSk7CiAgICAg
ICBpZiAoZmlsZV9wYXRoID09IE5VTEwpCiAJZ290byBmYWlsOwotCi0gICAgICBncnViX3ByaW50
ZiAoImZpbGUgcGF0aDogIik7Ci0gICAgICBncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCAoZmls
ZV9wYXRoKTsKICAgICB9CiAKICAgc2l6ZSA9IGdydWJfZmlsZV9zaXplIChmaWxlKTsKLS0gCjIu
MzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
