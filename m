Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7131E77199
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:07:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBp-0001U7-GB; Mon, 06 Jan 2025 02:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBo-0001TW-Fp
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:16 -0500
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBm-0001YM-WF
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:16 -0500
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-7b6f19a6c04so1205501185a.0
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147173;
 x=1736751973; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VP/h7tGrUMd/GvQKe1D5Wu4PQv9w7rTADx0Dq8QRH6M=;
 b=zqVSaGgZHEFaonzRWY5X4MNymexBWv5/z8Q8zjtglb8tdFCfF7Q2Dlgtvwm8DCgeK0
 uvJ3uGrYn0KSunPwLCzzPb72klFxm/AYKs3BgJAgOBHwhsNHx7Otb+hIacSwYK0P2ixl
 qaiB9IvQOYNY8uiH/GwqcmwI5zzPm1k+AVf2VO0XPKWWSlDeD7y8xYgErQ+mnOpwKoIe
 MOjpmBUAjZKmdyrv1hBnnXE9ApWkZWWoV69h7eBck6F0Bbraz0rzSWGXHAnVZIBK+MVw
 y0D8BAhyfOT7dDPSXs3cmUdUSnrlSNcA6jhrsRfK4Vha72TPH4Wa+aDfDFMUGTVi/m0v
 22ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147173; x=1736751973;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VP/h7tGrUMd/GvQKe1D5Wu4PQv9w7rTADx0Dq8QRH6M=;
 b=HnsVsmadYKAX/zJTXWmI4HAB8bgu11zez9Bd/gbGUPWkb5ZrsShxWWm4RlvSNr+ps8
 v3aYUDxQirteZtwupFe+6TuFsmXOk2DNW6dMBQR1Z+YgAUPOq/LdRQdpc4uNlwgqmcrY
 cXQGSCXvfz32vLss/bSO7cr3hgNjlhjMwznet8mCZBDKuJZJEkC4kz+qF6FkC014Zbrv
 I/7Sm92/Bd+vG4XvGP9qgGTE9jox+JljAq+ky/CL7R7vV7bdnnRaxsqLDO28cFWEunK+
 wqj6lI6e6UAHP8oyQgvZJf9Sy3QOmNPZ6WOBZsIPeUbt2LGf/JL6xvWK6OhfwnbfEZwC
 8GDg==
X-Gm-Message-State: AOJu0YwL/Kb2/LcGv6ajcI30eVxhQA8CVnlHHB4nrbShhY/3AF8/cxIX
 lu9Vs2BMYQNiXzF6svaiT7jBSuGTAoD+3K/pppoYdgSoY/mOnuumd9C8zNqt1KVwr/FPJ4+yP1g
 =
X-Gm-Gg: ASbGncuOCcy6ZyN7w/tvDtVGrWWlhAkXG8tVj7+yNTg0jI/MRmtwPxtVK9daZe2+Ng+
 BUbK1ch4cr4FLKsjPrJ101NKU+fpwaDvOg+TEL6nMwiLpfb/2yDOoixJnoP9U4pY/Nw57QXMPor
 aCo3ohpwDPwM2Qg7mImA5KDSmriQv1esVNsRz/RehS1Ff5rIp2hYsdJOYRbb5fbvC8oAFj6PSe9
 eyKW4qVV8fZLX4REkoEBru+46u52NzBys28VhZvoHfuWoOtGbRXT77eg6JvNz/c/ZLcvRSQ2muQ
 5g==
X-Google-Smtp-Source: AGHT+IGzhZ5GPLmqx0B3PZFL56fkquZNaozEXAwXxarD0PpQa7p9t2exoas7DkBPs5vmt5Vk8Jer0A==
X-Received: by 2002:a05:6214:407:b0:6d8:b3a7:759e with SMTP id
 6a1803df08f44-6dd233a49c4mr997597166d6.46.1736147173164; 
 Sun, 05 Jan 2025 23:06:13 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:12 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 4/6] commands/ls: Output path for single file arguments
 given with path
Date: Mon,  6 Jan 2025 01:02:42 -0600
Message-Id: <d63e007f635b48f244cd58cc75ddb1c21699ed49.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IGVkMjk2YTUzNjU1NC4uZTMzYzE2MTU4ZDYzIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvbHMuYwpAQCAtMTA4LDYgKzEwOCw4IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVu
YW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAKICAgaWYgKCEgY3R4
LT5sb25nbGlzdCkKICAgICB7CisgICAgICBpZiAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKQorCWdy
dWJfeHB1dHMgKGN0eC0+ZGlybmFtZSk7CiAgICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKICAgICAgIHJldHVybiAwOwogICAgIH0KLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
