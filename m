Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDA1ECF9C5B
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:54:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc1N-0000m1-En; Mon, 23 Sep 2024 01:54:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1M-0000ls-9O
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:04 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1K-0002zs-Nx
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:04 -0400
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-6c3f12d3930so32382246d6.3
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:54:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727070841;
 x=1727675641; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tRAIj4Q23UWEk3LtT5vjr0jUqh0v/xvvcl6hrQFaQfs=;
 b=sTi3lDOeDirvLdqEWDdRGBqaxiUORCW/3h8HXgyffxOPX0if8Tx/IlDyfN6DDkSNYf
 ET0/PkIHkFgTR1bIutC8DDtQiyszHuUemr4LBGpzLw9rJsNVajkNIFrpqvoCnU/XU+Op
 W+mk6aeq3NK3CZOU1sJXvZ5hOTh8o1SvXUdb6o45LohIDLecrvmXI0ayGe1Yq4pnPZTW
 pLODTDAHcEOEblvROOr9UTLTiCdZ/u71E8YSeHE937I1rGcwZWRRQc3PRzGY/ercvHMi
 ipEnY57bCz9ESNUt8hMxQzsabsu/u6kPs96GVrk1khPFMT2dDmeN/DDmXb8nqXf2LwaA
 QxfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727070841; x=1727675641;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tRAIj4Q23UWEk3LtT5vjr0jUqh0v/xvvcl6hrQFaQfs=;
 b=owWLVvVCXbzjqyCPXNjv13vYgLStfc/i4k4ab2jpRaubAsEGJzMwhUl/YXQFY6Fl0A
 1f8z+xTRM/MO+zbKL3YSz5piaZpYq2Aat1i3T3U/bywDG0o4gqlIY6mAwkZ9LOEXMLWC
 OrnRcmRLM8S3zfAXcP1yBkNU+R+U0WY/ZawLpnR1NU/Lqwoh6m6+z/RNIya+++XMiy0A
 G5k8AIbH2yK0Yx9gKZqN7A3Ak1u6q5bdtre+Amdt5b+Orgc0d+amOsIjMtZ5lSEvkhNI
 SV6Nw4fIUCKoVtYgZdh2NH/YCQPqWN/dwhAlF2gIctAnv/GGhm922c4mBk7PqTjRP+ht
 HEjg==
X-Gm-Message-State: AOJu0YyKmpukbNeulfg3gVK39LrnB3YIg97KoBdmD2D2Ooq2TBXmz3i7
 6nkFCZ9hTe6n8wqbCg9Ao43hg62Uy6I0LNWNugKE/GUHc8xX8qUkb3cCKhGPufcTAupBOEs1OsU
 =
X-Google-Smtp-Source: AGHT+IEGxsTHb6kzHR0WNH+Ag1l6kOei8B0fTKR+0opOX1WtwLwjjzw/UdIjzw1KReGLkg2mP0w1XA==
X-Received: by 2002:a05:6214:3111:b0:6c1:6eca:4eea with SMTP id
 6a1803df08f44-6c7bc72feeamr92909246d6.15.1727070840907; 
 Sun, 22 Sep 2024 22:54:00 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e586c58sm43725906d6.140.2024.09.22.22.53.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:53:59 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] tests/util/grub-shell-luks-tester: Add missing line to
 create RET variable in cleanup
Date: Mon, 23 Sep 2024 00:53:19 -0500
Message-Id: <0bb35ed0f4793759cffe903955cb59381358ee42.1727070469.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727070469.git.development@efficientek.com>
References: <cover.1727070469.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf29.google.com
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

U2V0IHRoZSBSRVQgdmFyaWFibGUgdG8gdGhlIGV4aXQgc3RhdHVzIG9mIHRoZSBzY3JpcHQsIGFz
IHdhcyBhc3N1bWVkIGluIHRoZQpjbGVhbnVwKCkgZnVuY3Rpb24uCgpSZXBvcnRlZC1ieTogVGhv
bWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1z
aGVsbC1sdWtzLXRlc3Rlci5pbiB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluIGIvdGVz
dHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCmluZGV4IGIyYThhOTFiNDFmMi4uODU1
YWQzOWMxOWMzIDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIu
aW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCkBAIC0xNDMsNiAr
MTQzLDcgQEAgZmkKIAogIyBNYWtlIHN1cmUgdGhhdCB0aGUgZG0tY3J5cHRvIGRldmljZSBpcyBz
aHV0ZG93bgogY2xlYW51cCgpIHsKKyAgICBSRVQ9JD8KICAgICBpZiBbIC1lICIkbHVrc2RldiIg
XTsgdGhlbgogICAgICAgICBjcnlwdHNldHVwIGNsb3NlICIkbHVrc2RldiIKICAgICBmaQotLSAK
Mi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
