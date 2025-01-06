Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A9BDE77188
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:07:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBp-0001Ts-58; Mon, 06 Jan 2025 02:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBm-0001TL-KQ
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:14 -0500
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBh-0001Xv-RH
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:14 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-6dd16e1cfa1so121975826d6.1
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147167;
 x=1736751967; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pX7p8QSQ6wTcNZjv3nuK3WQAb6M4GzN0TgKJ/E7Z5Xo=;
 b=tO9iF18mtYbhcw5QB1iEiM4Yl8siM9YWyVsThF0Q/Cmq/d+GDtytoWUVH7jktVq2NX
 KX+pubb6jCFeSlAblkBvxhBmlNjp7rcJEyZf3+KoASpjE2mcBv59QZHzk5knegOqfWYt
 Bkiguj05nQRZIRygMrpStmN/xNe/tAbj196lEDrjSP82H2CptDqr67GQvS2IzcffFO+2
 al4r+90azRby43iUQ44uk7pfsTr6faL5TGyhoS3bUSS/X6oB4fMupegVVreDo3fsmG5K
 WzLynkas2tFZXwM67STRiWDu9EpDjlz5arOiYnGfEFleUOLbdgHYfd4096fdUwXKCHvy
 YD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147167; x=1736751967;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pX7p8QSQ6wTcNZjv3nuK3WQAb6M4GzN0TgKJ/E7Z5Xo=;
 b=Bqd4y/j/HZUvnr+By3iWt540o1mRjV/njP6RW2llopvDB0sGPUL8zm71ctQRRHeKFQ
 PcVbmOHACRqZpjBcMJDFjnoq/JWbZ78E0qikBaAEz9Rhwdc+zorxBAkAusWPOtI7NuJ7
 oY2I69+t7/ICE1oErSZyig82BCp6G+HhuVSY0jbwAOpdLSdHLADwCg+r2ilrXjLMxK3q
 xtH+6j718WEZTGLLbahOY6ZHbzmgl8ZOQghBbZ7LSg8b3+sFckrJXc/XAa6++Dba1r4I
 9x6fDWqGyhOy0q+5PhBlBq8S2oWqNyBsyMnDpxXODVdJ9jk+mzTqX9XenDyuKks2kF19
 mTMA==
X-Gm-Message-State: AOJu0YwrJ7+aZdOqG/Z17uDpdT2L9l6fAeKdQ62BGxbmc39/cxFhlcgo
 2+28JTCQTqcUDM8gJNEGpYzu754Xwc8vZP9WvhTRJAIG+zZNDLUpihflHr1ujx9Hj8GYRpsksQs
 =
X-Gm-Gg: ASbGnctMb2+vEUoRK1TRjWxR01A0NIaT3jgP5cGUTc9Oe4w8Dt1wx668fIjEhqscgUk
 mdjj9j7yb+J0Qgf5WJkhhLN+Sgpd5xHgNJkX/Qu/iy3urttTy4xPopkmU4qfxFqiiPeOAOWPW2u
 mz6ujkHBlhpVcsPF/iqM5m8Bs3h1EXBTGLAPYePtN3JUYyCkuFR2Fe/uEL6NIC4y1cz+uVv82X+
 DyqALDc4qah19/34Ssyxz3633iFEWXbUVTgW5yL6Dek3/Ow9gxnEsbs1qA5QHSd3VVZjMxwj91E
 1g==
X-Google-Smtp-Source: AGHT+IE5MGfUMSHWMRQE5NNE5x+f3UnQaWADoowzGBVkhope9g38zLmES0zDNPuC9JbS8xyf060dfg==
X-Received: by 2002:a05:6214:624:b0:6d8:a69c:875e with SMTP id
 6a1803df08f44-6dd233a4560mr860816896d6.42.1736147167639; 
 Sun, 05 Jan 2025 23:06:07 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:06 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 2/6] commands/ls: Merge print_files_long and print_files
 into print_file
Date: Mon,  6 Jan 2025 01:02:40 -0600
Message-Id: <3192dc2471d0e180c9f89a08b87971254053068e.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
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

U2ltcGxpZnkgdGhlIGNvZGUgYnkgcmVtb3ZpbmcgbG9naWMgYXJvdW5kIHdoaWNoIGZpbGUgcHJp
bnRlciB0byBjYWxsLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50
QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDM1ICsrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0
aW9ucygrKSwgMjMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwppbmRleCA5ZTY5YjE5MzcxZDUuLjQzZWU2
YWNhMDg1YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMKQEAgLTg5LDI0ICs4OSwxMiBAQCBzdHJ1Y3QgZ3J1Yl9sc19saXN0
X2ZpbGVzX2N0eAogICBjaGFyICpkaXJuYW1lOwogICBpbnQgYWxsOwogICBpbnQgaHVtYW47Cisg
IGludCBsb25nbGlzdDsKIH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAg
Ki8KIHN0YXRpYyBpbnQKLXByaW50X2ZpbGVzIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qg
c3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAotCSAgICAgdm9pZCAqZGF0YSkKLXsKLSAg
c3RydWN0IGdydWJfbHNfbGlzdF9maWxlc19jdHggKmN0eCA9IGRhdGE7Ci0KLSAgaWYgKGN0eC0+
YWxsIHx8IGZpbGVuYW1lWzBdICE9ICcuJykKLSAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKLQotICByZXR1cm4gMDsKLX0KLQotLyogSGVs
cGVyIGZvciBncnViX2xzX2xpc3RfZmlsZXMuICAqLwotc3RhdGljIGludAotcHJpbnRfZmlsZXNf
bG9uZyAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5m
byAqaW5mbywKK3ByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3Qg
Z3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAJCSAgdm9pZCAqZGF0YSkKIHsKICAgc3RydWN0IGdy
dWJfbHNfbGlzdF9maWxlc19jdHggKmN0eCA9IGRhdGE7CkBAIC0xMTQsNiArMTAyLDEyIEBAIHBy
aW50X2ZpbGVzX2xvbmcgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9k
aXJob29rX2luZm8gKmluZm8sCiAgIGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09
ICcuJykpCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYgKCEgY3R4LT5sb25nbGlzdCkKKyAgICB7Cisg
ICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmlsZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIi
KTsKKyAgICAgIHJldHVybiAwOworICAgIH0KKwogICBpZiAoISBpbmZvLT5kaXIpCiAgICAgewog
ICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKQEAgLTIxNywxMyArMjExLDExIEBAIGdydWJfbHNfbGlz
dF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4p
CiAgICAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCBjdHggPSB7CiAJLmRpcm5hbWUg
PSBkaXJuYW1lLAogCS5hbGwgPSBhbGwsCi0JLmh1bWFuID0gaHVtYW4KKwkuaHVtYW4gPSBodW1h
biwKKwkubG9uZ2xpc3QgPSBsb25nbGlzdAogICAgICAgfTsKIAotICAgICAgaWYgKGxvbmdsaXN0
KQotCShmcy0+ZnNfZGlyKSAoZGV2LCBwYXRoLCBwcmludF9maWxlc19sb25nLCAmY3R4KTsKLSAg
ICAgIGVsc2UKLQkoZnMtPmZzX2RpcikgKGRldiwgcGF0aCwgcHJpbnRfZmlsZXMsICZjdHgpOwor
ICAgICAgKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGUsICZjdHgpOwogCiAgICAg
ICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9CQURfRklMRV9UWVBFCiAJICAmJiBwYXRoW2dy
dWJfc3RybGVuIChwYXRoKSAtIDFdICE9ICcvJykKQEAgLTI0NywxMCArMjM5LDcgQEAgZ3J1Yl9s
c19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBo
dW1hbikKIAkgICAgZ290byBmYWlsOwogCiAJICBncnViX21lbXNldCAoJmluZm8sIDAsIHNpemVv
ZiAoaW5mbykpOwotCSAgaWYgKGxvbmdsaXN0KQotCSAgICBwcmludF9maWxlc19sb25nIChwLCAm
aW5mbywgJmN0eCk7Ci0JICBlbHNlCi0JICAgIHByaW50X2ZpbGVzIChwLCAmaW5mbywgJmN0eCk7
CisJICBwcmludF9maWxlIChwLCAmaW5mbywgJmN0eCk7CiAKIAkgIGdydWJfZnJlZSAoY3R4LmRp
cm5hbWUpOwogCX0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
