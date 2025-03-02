Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 037DAC19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:17:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgO-0001Jl-BJ; Sun, 02 Mar 2025 00:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgL-0001JV-96
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:05 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgI-00020x-LA
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:04 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7c0ac2f439eso422867485a.0
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892561;
 x=1741497361; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=77P5U8ujl/9VBsRYGKaJMbaQDhQgfbGV68xwWPQkVhg=;
 b=yuTnB4fiSO4KLAykvNj4kJBuyUcFffCoJjx04rWWlE3JJxh+qSOQXgcyf1tNgd1lvS
 ep/wT9OrRY9JkiyQvK9FN/aBdrnVPOzI4FL/JrAFfu3B5uPfN+zPdHWPALhdKyG6vqeh
 9bDdrEqTD6rSIqr/qmukq87hlgfcRef9WQnoopShCz1YT7r4wba600n8LgF7ZF1/D4Fl
 1bpD/h+ncaYiGcCSNjcdooFFc0iLRxSyNr5YPVXvrMOtOPwPE2n0T+YkMqk/tfrFiwdV
 AgA8h/VKZe3bTX/fE9lBx38WXky9Y2qXCnlIYuY/UuTZ2TE6ig2fJ25mctrn0RwNv3XW
 AZ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892561; x=1741497361;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=77P5U8ujl/9VBsRYGKaJMbaQDhQgfbGV68xwWPQkVhg=;
 b=cII2Z56KxTyIxZfEYBuxVbNiyXX58fy8Hgn62AnghJGyFSdvRtgr5ynpExfVgsEQF2
 02ccnm9wBF2Ov+f7XYx5N2hdKw5PG57+OHOiP6BizooHAdNsxCpmafLfO9VbkrrSdqqt
 2lgwYk0z++YLiClYX/snpAYK2E05FKtP+H9DSGoaLgHgDkcb2bTjut2t740VrCyu9Sfg
 OdmPUEjoLuXY54kuJg271yvuWZjNOExQtk9D1d6PNQDXzt9FTPGPopzC1oQ/9d4dnXP1
 SR0P2bW1N+xMhvWa0sfCsGPtjITtAM/GgHO0HUvr4tXioH9B2RNQbXm7WZ8CPsHUBrP9
 okVw==
X-Gm-Message-State: AOJu0YwMgYHecJSzktxcYeFJcyBqVHgOyvWqgFcE1Iz5vPZKM4d+Ands
 gpf66KPxsX8G11TDBGz628D3JTQ8Fo1u6Mv9hWbBna5Ak3dZ1U0jk3wiESSYyecghtY/KncoNXM
 =
X-Gm-Gg: ASbGnct9WlOYJ9xhHCDv7tVNNfIUgDOHa4xaema/Il/MD+ABS7gUVbvvjdJ8OIExdfp
 arq0ke8TvtarDEQT/qinIYeVJhuoF7r3xLvawrsEen5HcyNTqmDrFIAc+QKjVspJ0wYN+num+e1
 t94iwq5nw2zIBYkPva/uooyWl6NpBm8QCD1SNkh3yNDK25RoH9MWAFzHWSkUp4/NXk1vZr0rCe2
 ijz/ICBNPr5H/9Wtod6bCKuwyOCH/4zSWTMahahQye4cOkdjmfn9cBkxVyqGv73ui2+7HwMmqaq
 ug2q+anaN/HTCVNzSyJUIcYSFzQT67bhLc5Z9LO8gacGFXqFRbGzA6jo769sD5jZYA==
X-Google-Smtp-Source: AGHT+IGg7RGzq+OoHQpifJOY5DhJ0UCpXiJBW/BPSl4sGurBJXFzTlSyxuwtlOyTg4ZJ/uun5fHl5Q==
X-Received: by 2002:a05:620a:1918:b0:7c0:a550:89c4 with SMTP id
 af79cd13be357-7c39c6778a4mr1381168285a.50.1740892561213; 
 Sat, 01 Mar 2025 21:16:01 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:16:00 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 2/6] commands/ls: Merge print_files_long and print_files
 into print_file
Date: Sat,  1 Mar 2025 23:15:33 -0600
Message-Id: <310a52b42d6d74316828b4f9a63278d3b0f3fcd6.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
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

U2ltcGxpZnkgdGhlIGNvZGUgYnkgcmVtb3ZpbmcgbG9naWMgYXJvdW5kIHdoaWNoIGZpbGUgcHJp
bnRlciB0byBjYWxsLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50
QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDM1ICsrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0
aW9ucygrKSwgMjMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwppbmRleCA2NWIxNzc2OGI2MDUuLjJlYWVm
YWY5MDI3YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1j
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
dWJfc3RybGVuIChwYXRoKSAtIDFdICE9ICcvJykKQEAgLTI1MSwxMCArMjQzLDcgQEAgZ3J1Yl9s
c19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBo
dW1hbikKIAkgICAgZ290byBmYWlsOwogCiAJICBncnViX21lbXNldCAoJmluZm8sIDAsIHNpemVv
ZiAoaW5mbykpOwotCSAgaWYgKGxvbmdsaXN0KQotCSAgICBwcmludF9maWxlc19sb25nIChwLCAm
aW5mbywgJmN0eCk7Ci0JICBlbHNlCi0JICAgIHByaW50X2ZpbGVzIChwLCAmaW5mbywgJmN0eCk7
CisJICBwcmludF9maWxlIChwLCAmaW5mbywgJmN0eCk7CiAKIAkgIGdydWJfZnJlZSAoY3R4LmRp
cm5hbWUpOwogCX0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
