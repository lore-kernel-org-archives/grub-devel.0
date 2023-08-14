Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7B46EB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 18:57:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVcl2-0001NN-4G; Mon, 14 Aug 2023 14:57:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcky-0001Do-Ow
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:36 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVckw-00009R-DM
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:36 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-4871e5dd7ebso1392771e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 11:57:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692039453;
 x=1692644253; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dMbjRrN5+MgPESuwvXsB0a2/OAWIGArjPrJzmFd4Wk4=;
 b=KdHjPRD+xiuuRsFMRozqr/ouSNeNX41LLk9X1MgaIouwDh2JpVfg6niDcvLfDNKMiz
 VN9B6bCG8l+alu+ZwCXhxpMlsKEIPOgL1F8AlRrzp10NIQKKS7zQmzfgTrnOoR+RiGw8
 Tx7ceSoViWT5OSBouYL1I+EM83jkv/dsD7+/jMxiY619tPy3j7nKQ1H8WHBarIqewIxM
 4+86fQFAmlE3zjUnP8EfPerBI3KzhWCOYrnCzFZoUSxMygQQVPsxeU0M2+CnUmxjM3f7
 i7wTye1b5U3COqaypkjzcuuUGAv/31eBTx2Q0A3ae4YpM8Cz1NwW+PvgXzFHmxe0iJMm
 PGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692039453; x=1692644253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dMbjRrN5+MgPESuwvXsB0a2/OAWIGArjPrJzmFd4Wk4=;
 b=StPL36PSUv0n7XTa49b2ZwTfd4B2/RxAkYrlovVBmzig7zsHftYxbN+lxoncTgf4RA
 rbaI70KbrIx7st2KnEOrjSXora71nBtisEUGIXDL3qfqcjXz1DoHTc7/6IY+0p7mKJTu
 FINKgEhbd62WKho7TO595CCga6ZXbRM6rZ3ZVDVVhjFdorDZJk627BljOkK5q4f2ljYa
 O33mT+gDMhLrtbG2K4kf9oJ+1dZzA98nw1ywmDhiT/JvOVWSHJnXBA/4D3UcMwBkZ03d
 SxOtvZ5VUxiH6yV6yadv8iBDC6eaKz//E5Oihc3sgkAGGax0FmdLSJQO9uKHWSTT3s1y
 WcDA==
X-Gm-Message-State: AOJu0YzgF0f62ZG1HBLrvAmdJLsiQE5tUiuG3FI5gjEeKiocO5ZbvQAx
 24WvbUGUdxR7L/0hAMhETwx/TlpdVuHxSanO15M=
X-Google-Smtp-Source: AGHT+IEwjblqpDCDNcfASjlz4n+rkdXz29/6tO5XFAh+fXMKJqGkJN/A6AcmrD3i3VgRTQog9GnnFA==
X-Received: by 2002:a1f:5e4d:0:b0:487:36a0:9f82 with SMTP id
 s74-20020a1f5e4d000000b0048736a09f82mr11696949vkb.10.1692039452875; 
 Mon, 14 Aug 2023 11:57:32 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f18-20020ac5c5b2000000b00486051dc660sm1610524vkl.3.2023.08.14.11.57.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 11:57:32 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] commands/ls: Allow printing mtime for file arguments
Date: Mon, 14 Aug 2023 13:57:08 -0500
Message-Id: <d45d1a7f9c9d3591a0faa717e6fb4e839fd0d38c.1692039025.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
References: <cover.1692039025.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2e.google.com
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

RmlsZSBhcmd1bWVudHMgd2VyZSBwcm9jZXNzZWQgZGlmZmVyZW50bHkgdGhhbiBmaWxlcyBsaXN0
ZWQgZnJvbSBkaXJlY3RvcnkKYXJndW1lbnRzLiBBIHNpZGUgZWZmZWN0IG9mIHRoaXMgd2FzIHRo
YXQgbXRpbWUgd2FzIG5vdCBzaG93biBmb3IgZmlsZQphcmd1bWVudHMgd2hlbiBsb25nIGxpc3Rp
bmcgd2FzIGVuYWJsZWQuIFJlZmFjdG9yIHRvIGhhdmUgdGhlIHNhbWUgY29kZQpwYXRoIGZvciBw
cmludGluZyBmaWxlcyB0aGF0IGFyZSBhcmd1bWVudHMgYW5kIG9uZXMgdGhhdCBhcmUgY29udGFp
bmVkIGluCmRpcmVjdG9yaWVzLiBUaGlzIGFsc28gaGFzIHRoZSBhZGRlZCBiZW5lZml0IG9mIHNp
bXBsaWZ5aW5nIHRoZSBjb2RlIHBhdGguCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9scy5j
IHwgNzAgKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspLCAzOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IDZh
MWM3ZjVkMzYyNi4uYmM4NGM2NmIzMDYwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
bHMuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwpAQCAtODcsOCArODcsMTAgQEAgZ3J1
Yl9sc19saXN0X2RldmljZXMgKGludCBsb25nbGlzdCkKIHN0cnVjdCBncnViX2xzX2xpc3RfZmls
ZXNfY3R4CiB7CiAgIGNoYXIgKmRpcm5hbWU7CisgIGNoYXIgKmZpbGVuYW1lOwogICBpbnQgYWxs
OwogICBpbnQgaHVtYW47CisgIGludCBsb25nbGlzdDsKIH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1
Yl9sc19saXN0X2ZpbGVzLiAgKi8KQEAgLTk4LDIyICsxMDAsMTcgQEAgcHJpbnRfZmlsZXMgKGNv
bnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8s
CiB7CiAgIHN0cnVjdCBncnViX2xzX2xpc3RfZmlsZXNfY3R4ICpjdHggPSBkYXRhOwogCi0gIGlm
IChjdHgtPmFsbCB8fCBmaWxlbmFtZVswXSAhPSAnLicpCi0gICAgZ3J1Yl9wcmludGYgKCIlcyVz
ICIsIGZpbGVuYW1lLCBpbmZvLT5kaXIgPyAiLyIgOiAiIik7Ci0KLSAgcmV0dXJuIDA7Ci19Ci0K
LS8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAgKi8KLXN0YXRpYyBpbnQKLXByaW50
X2ZpbGVzX2xvbmcgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJo
b29rX2luZm8gKmluZm8sCi0JCSAgdm9pZCAqZGF0YSkKLXsKLSAgc3RydWN0IGdydWJfbHNfbGlz
dF9maWxlc19jdHggKmN0eCA9IGRhdGE7Ci0KICAgaWYgKCghIGN0eC0+YWxsKSAmJiAoZmlsZW5h
bWVbMF0gPT0gJy4nKSkKICAgICByZXR1cm4gMDsKIAorICBpZiAoISBjdHgtPmxvbmdsaXN0KQor
ICAgIHsKKyAgICAgIGlmIChjdHgtPmZpbGVuYW1lICE9IE5VTEwpCisJZ3J1Yl94cHV0cyAoY3R4
LT5kaXJuYW1lKTsKKyAgICAgIGdydWJfcHJpbnRmICgiJXMlcyAiLCBmaWxlbmFtZSwgaW5mby0+
ZGlyID8gIi8iIDogIiIpOworICAgICAgcmV0dXJuIDA7CisgICAgfQorCiAgIGlmICghIGluZm8t
PmRpcikKICAgICB7CiAgICAgICBncnViX2ZpbGVfdCBmaWxlOwpAQCAtMTcwLDYgKzE2NywxOSBA
QCBwcmludF9maWxlc19sb25nIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdy
dWJfZGlyaG9va19pbmZvICppbmZvLAogICByZXR1cm4gMDsKIH0KIAorLyogSGVscGVyIGZvciBn
cnViX2xzX2xpc3RfZmlsZXMuICAqLworc3RhdGljIGludAorcHJpbnRfZmlsZSAoY29uc3QgY2hh
ciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKKwkgICAg
dm9pZCAqZGF0YSkKK3sKKyAgc3RydWN0IGdydWJfbHNfbGlzdF9maWxlc19jdHggKmN0eCA9IGRh
dGE7CisKKyAgaWYgKGdydWJfc3RyY21wIChmaWxlbmFtZSwgY3R4LT5maWxlbmFtZSkgIT0gMCkK
KyAgICByZXR1cm4gMDsKKworICByZXR1cm4gcHJpbnRfZmlsZXMgKGZpbGVuYW1lLCBpbmZvLCBk
YXRhKTsKK30KKwogc3RhdGljIGdydWJfZXJyX3QKIGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAq
ZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4pCiB7CkBAIC0yMTYsNDIg
KzIyNiwyNCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlz
dCwgaW50IGFsbCwgaW50IGh1bWFuKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2xzX2xpc3Rf
ZmlsZXNfY3R4IGN0eCA9IHsKIAkuZGlybmFtZSA9IGRpcm5hbWUsCisJLmZpbGVuYW1lID0gTlVM
TCwKIAkuYWxsID0gYWxsLAotCS5odW1hbiA9IGh1bWFuCisJLmh1bWFuID0gaHVtYW4sCisJLmxv
bmdsaXN0ID0gbG9uZ2xpc3QKICAgICAgIH07CiAKLSAgICAgIGlmIChsb25nbGlzdCkKLQkoZnMt
PmZzX2RpcikgKGRldiwgcGF0aCwgcHJpbnRfZmlsZXNfbG9uZywgJmN0eCk7Ci0gICAgICBlbHNl
Ci0JKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzLCAmY3R4KTsKKyAgICAgIChm
cy0+ZnNfZGlyKSAoZGV2LCBwYXRoLCBwcmludF9maWxlcywgJmN0eCk7CiAKICAgICAgIGlmIChn
cnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUKIAkgICYmIHBhdGhbZ3J1Yl9zdHJs
ZW4gKHBhdGgpIC0gMV0gIT0gJy8nKQogCXsKIAkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFy
IGZpbGUuICAqLwotCSAgY2hhciAqcDsKLQkgIGdydWJfZmlsZV90IGZpbGU7Ci0JICBzdHJ1Y3Qg
Z3J1Yl9kaXJob29rX2luZm8gaW5mbzsKLQkgIGdydWJfZXJybm8gPSAwOwotCi0JICBmaWxlID0g
Z3J1Yl9maWxlX29wZW4gKGRpcm5hbWUsIEdSVUJfRklMRV9UWVBFX0dFVF9TSVpFCi0JCQkJIHwg
R1JVQl9GSUxFX1RZUEVfTk9fREVDT01QUkVTUyk7Ci0JICBpZiAoISBmaWxlKQotCSAgICBnb3Rv
IGZhaWw7Ci0KLQkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7Ci0KLQkgIHAgPSBncnViX3N0cnJj
aHIgKGRpcm5hbWUsICcvJykgKyAxOwotCSAgY3R4LmRpcm5hbWUgPSBncnViX3N0cm5kdXAgKGRp
cm5hbWUsIHAgLSBkaXJuYW1lKTsKKwkgIGN0eC5maWxlbmFtZSA9IGdydWJfc3RycmNociAoZGly
bmFtZSwgJy8nKSArIDE7CisJICBjdHguZGlybmFtZSA9IGdydWJfc3RybmR1cCAoZGlybmFtZSwg
Y3R4LmZpbGVuYW1lIC0gZGlybmFtZSk7CiAJICBpZiAoY3R4LmRpcm5hbWUgPT0gTlVMTCkKIAkg
ICAgZ290byBmYWlsOwogCi0JICBhbGwgPSAxOwotCSAgZ3J1Yl9tZW1zZXQgKCZpbmZvLCAwLCBz
aXplb2YgKGluZm8pKTsKLQkgIGlmIChsb25nbGlzdCkKLQkgICAgcHJpbnRfZmlsZXNfbG9uZyAo
cCwgJmluZm8sICZjdHgpOwotCSAgZWxzZQotCSAgICBwcmludF9maWxlcyAocCwgJmluZm8sICZj
dHgpOworCSAgKGZzLT5mc19kaXIpIChkZXYsIGN0eC5kaXJuYW1lLCBwcmludF9maWxlLCAmY3R4
KTsKIAogCSAgZ3J1Yl9mcmVlIChjdHguZGlybmFtZSk7CiAJfQpAQCAtMjY4LDcgKzI2MCw3IEBA
IGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxs
LCBpbnQgaHVtYW4pCiAKICAgZ3J1Yl9mcmVlIChkZXZpY2VfbmFtZSk7CiAKLSAgcmV0dXJuIDA7
CisgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCiBzdGF0aWMgZ3J1Yl9lcnJfdAotLSAKMi4z
NC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
