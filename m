Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 285E9C282CD
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 07:52:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toHcy-0002rV-F3; Sat, 01 Mar 2025 02:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHcv-0002r1-Dy
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:13 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHcs-00073j-Mx
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:13 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-7be6fdeee35so539647885a.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 23:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740815469;
 x=1741420269; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=77P5U8ujl/9VBsRYGKaJMbaQDhQgfbGV68xwWPQkVhg=;
 b=F/CWAmk8UodBx7g/muhGfzG5WJhkeD1kSRhTCIc0jBKRR80JzQ6/pkUc6kQqvk/wei
 +p1DDxnrNcUdfFwEdurdmPn7k6i+s2O0OFcwZicMjlJqoP1X4hSKxeEtMAScmwDLg0nG
 srrBcIrQHoWfY78ARcdhMp89T5RA8xrroyjWtXK6C78QPsW/eINymJDK6ak6V1zpZ8YV
 hpcl4JIlEQIq/0UyKFXlU7lAOUzbFZiUoeG2VKZ5nRCe45npT3sPwYgcPln6a0ox0qOR
 /oEXNwEwVM7ZJnscp8yHquSq7GJDRvuJRjUH8Zaj3RJPuvK27/3oJSbOIXkWJZXk4okk
 1J/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740815469; x=1741420269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=77P5U8ujl/9VBsRYGKaJMbaQDhQgfbGV68xwWPQkVhg=;
 b=NymYuK87WJwgQSl5iE9k65OJx1mOSPPwiGx+mfSmA1kEXQCoUe6DcckKQo0TAzkeeu
 V9RZwZnegVzUoSdMQJ9l3n3smg3+ix3mSQ7Rjsw6nvwnAshtqEIKiHJqI4gGrCeIp4to
 +q0W0bHnCHgkPXVposFHQNYqPALuX58urQAVAOMJAPlYPz3iRmBkfm/spr9vi75a5Vnu
 Zyu0J4BMem9Xe5PGd5xvmZv6rh28tN522FVQMCAODWhPyxiA4OCnewxQJmOm262/uyF5
 BGkRCjtsxEz4hKv6FkYQkQMOjxcLJm0pAdff9ZRMPm7gIb1SCRVhGHoVhf+DDi4uW8uH
 RM6Q==
X-Gm-Message-State: AOJu0YzHE2pt8tYQYoXtRtbEE9XwCrhJf0KKcTQsmkIkQFdpQp3/HAvw
 /G1mltT2T7q/1sK6NzT/cHSvy+BgaoYK/qX6jtqAhYOr1JkWniMulBXEpsjX8kMrqTUNr36VtNQ
 =
X-Gm-Gg: ASbGncsTl/E3L2fckY355vR49TG+MagK52Iri1G83OC0qo4QqgPSFAe5dV+FMKxvUZN
 jbmnjfpoM1DDQVc5u9ZEstoicDQP+RAOXchxy6YVYsYE4b2Co31aDY3ciQx/u201vDbRhMXfnP7
 ovDtvY+eqAjGrbB9O7EQl/qwmn7ye0J/+oLG++muPwpNDMQmMzrOXmZQWA/BvDYRjASgBM7ispv
 lNwUOvIjrDL3PIO76e5/fHudN3EbZ2yrLwk83r7ybK0xHyf6Isi+Ivy4idJUEyNlj4N4hTQSIzJ
 Q893uc0IqoK7m3u2f1qbIHilj5zoKuCd+kAuZthkw5mu/9yijTcOLMN+TfSB8sKRrw==
X-Google-Smtp-Source: AGHT+IFqkV7F4xG1yxcUdnhwkRL4LQFN2QrRfLIb0rqTUzI8vX370YGDfWIql9UlpiJThIwd0OiYYA==
X-Received: by 2002:a05:622a:152:b0:471:f539:481c with SMTP id
 d75a77b69052e-474bc0f6308mr73394041cf.39.1740815468996; 
 Fri, 28 Feb 2025 23:51:08 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-47472409a9fsm33666181cf.56.2025.02.28.23.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 23:51:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 2/6] commands/ls: Merge print_files_long and print_files
 into print_file
Date: Sat,  1 Mar 2025 01:50:20 -0600
Message-Id: <6cb474ddb291dd73031a4628ee6621d0c15cbd43.1740814921.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740814921.git.development@efficientek.com>
References: <cover.1740814921.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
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
