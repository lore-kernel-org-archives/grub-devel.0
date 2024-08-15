Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA35BC3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 09:53:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seXAF-0002go-UO; Thu, 15 Aug 2024 05:53:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seXAF-0002gY-9v
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:53:03 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seXAD-0000ss-Ph
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:53:03 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 691133F196
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 09:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723715580;
 bh=N8Tb+qIzelidxlQw46qsIWwHP7LplmsGVJeVQ9/HL1A=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=cZN26rQ9CnNlMzSTQu0fMr3lBup5MNc8YVdeB5jOoYWXOUYYBHWQEMw2XofuWQpA6
 Bl/vuf+ogeo5USKxfjd2ORogZv9fyUwHRowdFNKRFCX9uhTP2A+oqte/xcwR3LC4o5
 ATXOcSO3wnirJexaljLvrulOUpgI8QO9RpaDr8BO+BP+PkdY75N55RHaOguolbA5dC
 +sse30GO/nipCJoSTNI4r6nIu9jTHuV00L4LFMysEflO7xD4q2qRwgmGTqe5o4wY4g
 4hdkYqMcFg3vOMw9AHqvcLflstWqUIoa8DMXCfqTzIm7/dJsrLpq07eyWISm9mEfBD
 e0DMxfBf8+aRA==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-37187b43662so365693f8f.0
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 02:53:00 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723715580; x=1724320380;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=N8Tb+qIzelidxlQw46qsIWwHP7LplmsGVJeVQ9/HL1A=;
 b=qAIBAfm3A3XBuNS+BCA82YEAikcl7dL5jopsmgllDQwtnV+D7AnqssqXWo9mHqzzyL
 5ClMByppqxOjaUbPoeTHPib8Wqpttm66Mg8yW2CdzjfOzyYSz96rv3mwogrz/zyPGpVz
 7I/pSR8ykAzUfZk8qT1eOFI54SlPibUY310sLcyN4aG9lbMTddKngEg5H4TtMGBOAy/4
 3no/Uba1QvGok0p7SkvFakp02Syg3FBafXU1rLG9VG2wPifDfaeJ5si5cOltNnU9nFDP
 S0vedoQsXYb7foeAVev6d4X4MyV7Bynj+cpQPC5MBf1+e3l1XBM6B7Htnf3q14/4Cerc
 h4xw==
X-Gm-Message-State: AOJu0YxEYxX+YT1A2OciY5JpDPetoybFgB5xrmrb1egwx2Yh/gc/IN7T
 eDwaFDDOL94mmB5tz7mS27BXmlhAgTzMISOcsZzR2RyTPxp/HXS7xgcwVg06TJhHgVbmdThjvEq
 fVcXiWjCgIYtclQ3cMHN/reKFJ63qAMpxB9NMqThhooZqu2Z2yX+wJ7Zb5MFkWQcKz2IJ98+Y
X-Received: by 2002:adf:cc8a:0:b0:368:5d2:179 with SMTP id
 ffacd0b85a97d-371778250f0mr3206083f8f.56.1723715579751; 
 Thu, 15 Aug 2024 02:52:59 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHtRodXaD9i3v1xKnzFY4/Mr3PHja8DUY573hn6iL9wR8Zu4NRQ/jkz9wBJQrHjTL9A0lDDCA==
X-Received: by 2002:adf:cc8a:0:b0:368:5d2:179 with SMTP id
 ffacd0b85a97d-371778250f0mr3206069f8f.56.1723715579268; 
 Thu, 15 Aug 2024 02:52:59 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37189896bf0sm1068962f8f.73.2024.08.15.02.52.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Aug 2024 02:52:58 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] efi/chainloader: Do not print device path of chainloaded file
Date: Thu, 15 Aug 2024 10:52:56 +0100
Message-Id: <20240815095256.186607-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.135,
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

VXNlcnMgaGF2ZSBubyByZWFzb24gdG8gc2VlIHRoaXMsIGFuZCBpdCBjYW4gYnJlYWsgZ3JhcGhp
Y2FsIGJvb3QuCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNh
bC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8IDQgLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvY2hhaW5sb2FkZXIuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVy
LmMKaW5kZXggZWI4MzNiNjc4Li4xMWI2NGFjMWIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2NoYWlubG9hZGVyLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2Fk
ZXIuYwpAQCAtMTgzLDcgKzE4Myw2IEBAIG1ha2VfZmlsZV9wYXRoIChncnViX2VmaV9kZXZpY2Vf
cGF0aF90ICpkcCwgY29uc3QgY2hhciAqZmlsZW5hbWUpCiAgIC8qIEZpbGwgdGhlIGZpbGUgcGF0
aCBmb3IgdGhlIGRpcmVjdG9yeS4gICovCiAgIGQgPSAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAq
KSAoKGNoYXIgKikgZmlsZV9wYXRoCiAJCQkJICArICgoY2hhciAqKSBkIC0gKGNoYXIgKikgZHAp
KTsKLSAgZ3J1Yl9lZmlfcHJpbnRfZGV2aWNlX3BhdGggKGQpOwogICBpZiAoY29weV9maWxlX3Bh
dGggKChncnViX2VmaV9maWxlX3BhdGhfZGV2aWNlX3BhdGhfdCAqKSBkLAogCQkgICAgICBkaXJf
c3RhcnQsIGRpcl9lbmQgLSBkaXJfc3RhcnQpICE9IEdSVUJfRVJSX05PTkUpCiAgICAgewpAQCAt
MjcwLDkgKzI2OSw2IEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChncnViX2NvbW1hbmRfdCBjbWQg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAgICAgZmlsZV9wYXRoID0gbWFrZV9maWxlX3Bh
dGggKGRwLCBmaWxlbmFtZSk7CiAgICAgICBpZiAoZmlsZV9wYXRoID09IE5VTEwpCiAJZ290byBm
YWlsOwotCi0gICAgICBncnViX3ByaW50ZiAoImZpbGUgcGF0aDogIik7Ci0gICAgICBncnViX2Vm
aV9wcmludF9kZXZpY2VfcGF0aCAoZmlsZV9wYXRoKTsKICAgICB9CiAKICAgc2l6ZSA9IGdydWJf
ZmlsZV9zaXplIChmaWxlKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
