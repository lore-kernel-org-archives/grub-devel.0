Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E02FC282CD
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:17:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgf-0001PI-I3; Sun, 02 Mar 2025 00:16:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgU-0001Kw-6v
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:23 -0500
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgS-00021w-I4
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:13 -0500
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-6e889e77249so29501656d6.1
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892571;
 x=1741497371; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bgQ5QsGzXAabj+z7NCxmRStnN57xFOW98mLy4E1Zpoc=;
 b=BBkLym/45J7BbiX4Kshni4gDcNEiWWK0/hF9CueVxs8mfOppHzMdxYXrd+DdR8jUv8
 iNbfxfSSATlzaju1WP3FUr195/3yskC0zndZezaDiwxtusIcATdt5CUnz+RfSFzJqTG6
 UVYKYj76e/Vb6I3HXxPOfqfgb826cEC/pKIhdgtCERyLs92lB5JQVOdc2EwHyvu3Zbpj
 E4sXRS7nFjY7RjbqWZs/iQ3lgzhHxVasam0Z50L5jKUyw735JbkXsVo+8StHG+8oB7y/
 01v8nhXugmRMQjQSn98m6uJovmyxBH2lhhiFK3BpO6AV+cRuY2PcKvjU4wzsSvfN8iVb
 +pOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892571; x=1741497371;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bgQ5QsGzXAabj+z7NCxmRStnN57xFOW98mLy4E1Zpoc=;
 b=AKkvv0VsOhBMl5FlowTdA3qCfFew1GReRXGWT2WixB8BJ3i+vg/sBJHODIDKiEZFVL
 x8gqLsNg1nM27mAzmcCu5zYEyA1/+MPOsdtEW6BUAZmZROaEZ3ar7AUqKaLZSXaX5lfJ
 o7dJvC5zGnEd5lg3qXLA9GTS43JHctl7t6xJtyfhyt8u+/mfogIVSrb76rWaCpXazoDe
 DQRiWhDhFdb9Hp4pmTCqOFQAwbHQWBQwO5G9ae6ySWbsi82nHrvL+Xk4dWmk3XA2yGYW
 iBCMxeWWzEr8CZtBzlzz5dxLAMeISMYAmZyb7eJb7CjROJMnLpws1Fvh61vc/zUhRbR7
 +4Vw==
X-Gm-Message-State: AOJu0YxDP32L3ttB321J9SWoGMZWqT12PfZrLiMYTxY71Er9djS9bK8m
 Lp/wri8d7wWiFymJF3ZmyusZJvfdcbk2VCVf2vN2M8wC0oZ+UmLH0mR3cuV95wknjZN6nP4ketw
 =
X-Gm-Gg: ASbGncuV3XgigFAfm7knkIGXkAOWT3gmwaJhBbkEwkwHZaInZk89lXU+t3pfiDjZ0Xg
 BCVK0jO+8kh5p6wjGuX1cH4k4mVPe00BoW7e2zAOCHzDdzHIUry9FyY8AdymL+CvIJXItTw0daD
 0i9cPZivs0nV9Te+zn7nvCUZexr6EF5ThcbC9vylTCjL1jFSEzTGnImfLsBzFZjx9YhaB/GoHGM
 ZkJ+H+1XTaklsxyTTy+ObbsUk4k+5c65mkksxHkacxYSCHgUq+bG8/wo1z9oyh19Jh4kyD7sm52
 nlMv2lkFV+S563mrgBRoNIZHbOzIkv6qZulH0uXGC4sj3xaJ7h/nAEElU/mq5gCeeA==
X-Google-Smtp-Source: AGHT+IHMUiC6LpFnbOS8bAws4MrBwTKqRTerlByNVCwy7gnEb2gmtXrkv6CdwzMQr/XwPd/91LXmOw==
X-Received: by 2002:a05:6214:e67:b0:6e4:2e00:dda9 with SMTP id
 6a1803df08f44-6e8a0d84d8dmr141145796d6.31.1740892570906; 
 Sat, 01 Mar 2025 21:16:10 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.16.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:16:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 5/6] commands/ls: Print full paths for file args
Date: Sat,  1 Mar 2025 23:15:36 -0600
Message-Id: <16c2203f04dc624009a8902f547d22f4ac38207d.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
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

Rm9yIGFyZ3VtZW50cyB0aGF0IGFyZSBwYXRocyB0byBmaWxlcywgcHJpbnQgdGhlIGZ1bGwgcGF0
aCBvZiB0aGUgZmlsZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgfCAxNCArKysr
KysrKysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29t
bWFuZHMvbHMuYwppbmRleCA4ODY0NDE1NzVjYWMuLjA5ZGUyM2JiMGIzYSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAg
LTk4LDYgKzk4LDcgQEAgc3RhdGljIGludAogcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5h
bWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKIAkJICB2b2lkICpkYXRh
KQogeworICBjaGFyICpwYXRobmFtZSA9IE5VTEw7CiAgIHN0cnVjdCBncnViX2xzX2xpc3RfZmls
ZXNfY3R4ICpjdHggPSBkYXRhOwogCiAgIGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBd
ID09ICcuJykpCkBAIC0xMTcsNyArMTE4LDYgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmls
ZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgaWYgKCEgaW5m
by0+ZGlyKQogICAgIHsKICAgICAgIGdydWJfZmlsZV90IGZpbGU7Ci0gICAgICBjaGFyICpwYXRo
bmFtZTsKIAogICAgICAgaWYgKGN0eC0+ZGlybmFtZVtncnViX3N0cmxlbiAoY3R4LT5kaXJuYW1l
KSAtIDFdID09ICcvJykKIAlwYXRobmFtZSA9IGdydWJfeGFzcHJpbnRmICgiJXMlcyIsIGN0eC0+
ZGlybmFtZSwgZmlsZW5hbWUpOwpAQCAtMTQzLDcgKzE0Myw2IEBAIHByaW50X2ZpbGUgKGNvbnN0
IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAg
ICAgICBlbHNlCiAJZ3J1Yl94cHV0cyAoIj8/Pz8/Pz8/Pz8/PyIpOwogCi0gICAgICBncnViX2Zy
ZWUgKHBhdGhuYW1lKTsKICAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwogICAgIH0K
ICAgZWxzZQpAQCAtMTY1LDcgKzE2NCwxNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxl
bmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogCQkgICAgIGRhdGV0
aW1lLmRheSwgZGF0ZXRpbWUuaG91ciwKIAkJICAgICBkYXRldGltZS5taW51dGUsIGRhdGV0aW1l
LnNlY29uZCk7CiAgICAgfQotICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIGZpbGVuYW1lLCBpbmZv
LT5kaXIgPyAiLyIgOiAiIik7CisgIC8qCisgICAqIE9ubHkgcHJpbnQgdGhlIGZ1bGwgcGF0aCB3
aGVuIGxpc3RpbmcgYSBmaWxlIHBhdGggZ2l2ZW4gYXMgYW4gYXJndW1lbnQKKyAgICogdG8gbHMg
KGllLiB3aGVuIGN0eC0+ZmlsZW5hbWUgIT0gTlVMTCkuIEZpbGUgbGlzdGluZ3MgdGhhdCBhcmUg
cHJpbnRlZAorICAgKiBkdWUgdG8gc2hvd2luZyB0aGUgY29udGVudHMgb2YgYSBkaXJlY3Rvcnkg
ZG8gbm90IG5lZWQgYSBmdWxsIHBhdGggYmVjYXVzZQorICAgKiB0aGUgZnVsbCBwYXRoIHRvIHRo
ZSBkaXJlY3Rvcnkgd2lsbCBoYXZlIGFscmVhZHkgYmVlbiBwcmludGVkLgorICAgKi8KKyAgZ3J1
Yl9wcmludGYgKCIlcyVzXG4iLCAoY3R4LT5maWxlbmFtZSAhPSBOVUxMKSA/IHBhdGhuYW1lIDog
ZmlsZW5hbWUsCisJCQkgaW5mby0+ZGlyID8gIi8iIDogIiIpOworCisgIGdydWJfZnJlZSAocGF0
aG5hbWUpOwogCiAgIHJldHVybiAwOwogfQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
