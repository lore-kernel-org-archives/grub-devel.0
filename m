Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA847E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzt-0004Bs-4W; Sat, 04 Jan 2025 03:59:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzr-0004Bh-Hl
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:59:03 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzq-0000EI-5J
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:59:03 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7b70e78351aso1045218385a.0
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981140;
 x=1736585940; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IJdYsWd6Xm3mzTVSbotaQyuVo1SgDjQ+JWfOLId6+fE=;
 b=X/+1eXoL4n+gvKaA4jJFShtjgddJEPZj/do2fr5SrfJGeQJqdK/9UqPVY7ThsqALRo
 1dDVdOTYm0nFNM7iS4ydT18OZvb7a08yfk5lQYrnDoAcgaVZijhHu4s5+dUIrVe4BU2B
 fOY+4jrfnaSJl9GBsqhw1jj9JfejtocwEMrHQ6fn9WCw85ooS2C1KRKltgH+0N7jTYrY
 FmwclamhxOl1N2RPHq9R07NDsioVmRipmnNPk+2YVhw+JO6rrDWfRTtcX6aDsOzuvrrS
 seFNdcBno302pNZJ8yJtVDEVZCJaxRfwT9KTIMViu4YDtsY8APjMpCn+bge9Z2lSufNE
 Pt1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981140; x=1736585940;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IJdYsWd6Xm3mzTVSbotaQyuVo1SgDjQ+JWfOLId6+fE=;
 b=qd2Eh4wOPiKQ/GDUEUj8/QaJMBqSvWB1hnln+6i0YfkVy6gykg2E2FtxHl60SseVeL
 v5omyuFcjGfhirk0aGnapdaa3gZcTiJ+9pLRpBQLOrVxl8tdaDT+3ed4Yn1L+BrGNCCy
 JtOLn1XAOJcfT29CgpHy/KmAWTlpZxcsMtnwokawtOkfAgNf4THgKM3faHikhq0dY61B
 xkDvF61Kba1gz3afcngtnm4Q+z73a+9A+FwS8pnML0ki++FLnpgL73hWvNYMZZWIXft8
 vSOcaeAHjGS7JvQfM+Hje+qIROSEUonuf3AKPv7+o4EJAUqArk0vlMLZwKW5Y/jya7Kw
 5lkQ==
X-Gm-Message-State: AOJu0YxcUZW1+xb3mXUVvUIE6bG8CgUvIx9w2Sny6FdwHmklqawMmfVo
 20eda26SkpH8c7wmJgtaeI670YeRhs23qGylsTQJQ5KFbgKPIfMdA8aPjvoDil7I/4dFGeinjcQ
 =
X-Gm-Gg: ASbGncukBlbuTCenopxN3W35++zCdjW64GbOUefozBuo/TmnmFkhEXSJUnAHI8L623i
 7an2cYShbAZsUjZqFZK9Ppabl3CcurcETxuQwT7cG+L5LnYYa5uFFHqgSSv9qu+0fgr8YC1oix2
 PuGLCcKd/FztYdcl1NyIK8MDbN8HH4ULZSyIqE4hlCM4QyRY3PizdGuX7ttwg6SsW/kXuMEZr/3
 mk2KStPyDShFFl3EJrhx1H9JvEOYQPu9ru8ElCFlrlTJj0Rs6kSbplTcqQr8lLi6B9iOpDViU2G
 fw==
X-Google-Smtp-Source: AGHT+IEg13jjsW3ZqdHHrxhfiLh9pSa8+QmVncupcgj+bKaGp5LslmlwVpxpfvXjLjS8E2zFguoeTg==
X-Received: by 2002:a05:620a:6087:b0:7b6:6b07:e80d with SMTP id
 af79cd13be357-7b9ba8349c9mr8969340485a.57.1735981140498; 
 Sat, 04 Jan 2025 00:59:00 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:59 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 6/6] commands/ls: Add directory header for dir args
Date: Sat,  4 Jan 2025 02:58:28 -0600
Message-Id: <5bf39d65842267c00852ae5ff39a53145c195b4d.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1735980571.git.development@efficientek.com>
References: <cover.1735980571.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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

TGlrZSB0aGUgR05VIGxzLCBmaXJzdCBwcmludCBhIGxpbmUgd2l0aCB0aGUgZGlyZWN0b3J5IHBh
dGggYmVmb3JlIHByaW50aW5nCmZpbGVzIGluIHRoZSBkaXJlY3RvcnksIHdoaWNoIHdpbGwgbm90
IGhhdmUgYSBkaXJlY3RvcnkgY29tcG9uZW50LCBidXQgb25seQppZiB0aGVyZSBpcyBtb3JlIHRo
YW4gb25lIGFyZ3VtZW50LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDE3ICsr
KysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCmluZGV4IGE0MTkxNzRhODFhNS4uMDMwYmI0M2M0NGFmIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMu
YwpAQCAtOTEsNiArOTEsNyBAQCBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eAogICBpbnQg
YWxsOwogICBpbnQgaHVtYW47CiAgIGludCBsb25nbGlzdDsKKyAgaW50IHByaW50X2RpcmhkcjsK
IH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAgKi8KQEAgLTEwNyw2ICsx
MDgsMTIgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBn
cnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgaWYgKGN0eC0+ZmlsZW5hbWUgIT0gTlVMTCkgJiYg
KGdydWJfc3RyY21wIChmaWxlbmFtZSwgY3R4LT5maWxlbmFtZSkgIT0gMCkKICAgICByZXR1cm4g
MDsKIAorICBpZiAoY3R4LT5wcmludF9kaXJoZHIpCisgICAgeworICAgICAgZ3J1Yl9wcmludGYg
KCIlczpcbiIsIGN0eC0+ZGlybmFtZSk7CisgICAgICBjdHgtPnByaW50X2RpcmhkciA9IDA7Cisg
ICAgfQorCiAgIGlmICghIGN0eC0+bG9uZ2xpc3QpCiAgICAgewogICAgICAgaWYgKGN0eC0+Zmls
ZW5hbWUgIT0gTlVMTCkKQEAgLTE3Myw3ICsxODAsNyBAQCBwcmludF9maWxlIChjb25zdCBjaGFy
ICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogfQogCiBz
dGF0aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQg
bG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbikKK2dydWJfbHNfbGlzdF9maWxlcyAoY2hhciAq
ZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4sIGludCBkaXJoZHIpCiB7
CiAgIGNoYXIgKmRldmljZV9uYW1lOwogICBncnViX2ZzX3QgZnM7CkBAIC0yMjEsNyArMjI4LDgg
QEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBh
bGwsIGludCBodW1hbikKIAkuZmlsZW5hbWUgPSBOVUxMLAogCS5hbGwgPSBhbGwsCiAJLmh1bWFu
ID0gaHVtYW4sCi0JLmxvbmdsaXN0ID0gbG9uZ2xpc3QKKwkubG9uZ2xpc3QgPSBsb25nbGlzdCwK
KwkucHJpbnRfZGlyaGRyID0gZGlyaGRyCiAgICAgICB9OwogCiAgICAgICAoZnMtPmZzX2Rpcikg
KGRldiwgcGF0aCwgcHJpbnRfZmlsZSwgJmN0eCk7CkBAIC0yMzYsNiArMjQ0LDcgQEAgZ3J1Yl9s
c19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBo
dW1hbikKIAkgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwogCiAJICAvKiBQQVRIIG1pZ2h0
IGJlIGEgcmVndWxhciBmaWxlLiAgKi8KKwkgIGN0eC5wcmludF9kaXJoZHIgPSAwOwogCSAgY3R4
LmZpbGVuYW1lID0gZ3J1Yl9zdHJyY2hyIChkaXJuYW1lLCAnLycpICsgMTsKIAkgIGN0eC5kaXJu
YW1lID0gZ3J1Yl9zdHJuZHVwIChkaXJuYW1lLCBjdHguZmlsZW5hbWUgLSBkaXJuYW1lKTsKIAkg
IGlmIChjdHguZGlybmFtZSA9PSBOVUxMKQpAQCAtMjcxLDggKzI4MCw4IEBAIGdydWJfY21kX2xz
IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogICAg
IGdydWJfbHNfbGlzdF9kZXZpY2VzIChzdGF0ZVswXS5zZXQpOwogICBlbHNlCiAgICAgZm9yIChp
ID0gMDsgaSA8IGFyZ2M7IGkrKykKLSAgICAgIGdydWJfbHNfbGlzdF9maWxlcyAoYXJnc1tpXSwg
c3RhdGVbMF0uc2V0LCBzdGF0ZVsyXS5zZXQsCi0JCQkgIHN0YXRlWzFdLnNldCk7CisgICAgICBn
cnViX2xzX2xpc3RfZmlsZXMgKGFyZ3NbaV0sIHN0YXRlWzBdLnNldCwgc3RhdGVbMl0uc2V0LCBz
dGF0ZVsxXS5zZXQsCisJCQkgIGFyZ2MgPiAxKTsKIAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsK
IH0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
