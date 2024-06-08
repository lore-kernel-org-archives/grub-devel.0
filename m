Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 476C8C27C55
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 22:00:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG46I-0000ar-GT; Sat, 08 Jun 2024 17:59:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46G-0000a0-Fz
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:48 -0400
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46E-0007Qm-Oe
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:48 -0400
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-44051a92f37so11318191cf.1
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 14:59:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717883985;
 x=1718488785; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SlVQaKVqGXBtpFjbaPj1b9FylwcmNqcynaQmkaTfiTU=;
 b=pgHm+qInqZ6fjd5CMxWT4y3UOXmEBKnJr6Ep9UjnVcL1Jn3SQuHTmcBNkQtirGzEfw
 gtd80qD70QCmyqpMiH9xnd3dekUtU/LfRWIeQSHb8n+Q0UuK8QhkbLKaRePcc1xt8NGk
 chu6/WMcEEIQKfnl/8EVqwGB5ucFdwaOm5uIyaPSsN0wh435IyHGSChxIKbjGWGvzojX
 aEM1P/3xdkIZAcraoR7QWloXHXO3wypL1CI/zTovMnPYr08uy8WW15Ta7XKAu0AmTFVT
 WOaV2tFZrgV5RPflNH0nr4TE+wxWLK7CPwqunPvKyUNpKK8ssYp+LyGtXwHRgTUedMmz
 EoXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717883985; x=1718488785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SlVQaKVqGXBtpFjbaPj1b9FylwcmNqcynaQmkaTfiTU=;
 b=RNQARQj3VbehpVgNgpV0bhUp6hPfUSyoDp1ZZk1gkBvOH/MhsVXc/f0TXWIQU76kQk
 3CE2IQ6PxXCAmZr0jMCKogFfJdGf8whh3IEA++/fUyeuoBBgZ9xwnX8SejIce1aFXAD3
 sojZpQFHsz0/TkqpugIEKlH220GCmV+f2NghUI+fGDUXmQipb/qrMrdLK+NoAqgcQ1Ck
 CCdg4Akp3Hxx0esNi+3lZoyz5LnNbjofTMeibkypXc0amIZfnxQo4Dm1nXP1Uciy2OTF
 kMlB7Z3fwL6DP/XxFD3/9rJIWVD+NyeLZfJK8c8DJfuQSpsNiq5ZXt9/4MK4C6OoRSXp
 ffVQ==
X-Gm-Message-State: AOJu0YxagIZJT9ZLsBBIjQsdImbnKtotsc5cJ0Z6J19U5VFxCK2WebwC
 QpPgKcWZRUgatGX7HecroTVwf/8849xcNPI23oQpFMUibEH7Z1Yu5inKT54RRB+hqh9JhZ0xqg3
 Gzw==
X-Google-Smtp-Source: AGHT+IE3DRKleWrvxLNP92EfvgD/5y3dyL0lO4PFLqPocuaCdZsvbyoREUngRxLHuzbGk41p2Ipu5w==
X-Received: by 2002:a05:622a:1344:b0:43d:fd98:78b4 with SMTP id
 d75a77b69052e-44036242e52mr151988941cf.17.1717883984626; 
 Sat, 08 Jun 2024 14:59:44 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4406203775bsm2394711cf.72.2024.06.08.14.59.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 14:59:44 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/3] commands/ls: Allow printing mtime for file arguments
Date: Sat,  8 Jun 2024 16:58:31 -0500
Message-Id: <187a173d6e8a926e1b561cef30bbe80a4ef43682.1714214367.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1714214367.git.development@efficientek.com>
References: <cover.1714214367.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
IHwgNzYgKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAzOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCmluZGV4IDZh
MWM3ZjVkMzYyNi4uNmE0NWI5OThlMzBkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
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
KzIyNiwzMCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlz
dCwgaW50IGFsbCwgaW50IGh1bWFuKQogICAgIHsKICAgICAgIHN0cnVjdCBncnViX2xzX2xpc3Rf
ZmlsZXNfY3R4IGN0eCA9IHsKIAkuZGlybmFtZSA9IGRpcm5hbWUsCisJLmZpbGVuYW1lID0gTlVM
TCwKIAkuYWxsID0gYWxsLAotCS5odW1hbiA9IGh1bWFuCisJLmh1bWFuID0gaHVtYW4sCisJLmxv
bmdsaXN0ID0gbG9uZ2xpc3QKICAgICAgIH07CiAKLSAgICAgIGlmIChsb25nbGlzdCkKLQkoZnMt
PmZzX2RpcikgKGRldiwgcGF0aCwgcHJpbnRfZmlsZXNfbG9uZywgJmN0eCk7Ci0gICAgICBlbHNl
Ci0JKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzLCAmY3R4KTsKKyAgICAgIChm
cy0+ZnNfZGlyKSAoZGV2LCBwYXRoLCBwcmludF9maWxlcywgJmN0eCk7CiAKICAgICAgIGlmIChn
cnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUKIAkgICYmIHBhdGhbZ3J1Yl9zdHJs
ZW4gKHBhdGgpIC0gMV0gIT0gJy8nKQogCXsKLQkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFy
IGZpbGUuICAqLwotCSAgY2hhciAqcDsKLQkgIGdydWJfZmlsZV90IGZpbGU7Ci0JICBzdHJ1Y3Qg
Z3J1Yl9kaXJob29rX2luZm8gaW5mbzsKLQkgIGdydWJfZXJybm8gPSAwOwotCi0JICBmaWxlID0g
Z3J1Yl9maWxlX29wZW4gKGRpcm5hbWUsIEdSVUJfRklMRV9UWVBFX0dFVF9TSVpFCi0JCQkJIHwg
R1JVQl9GSUxFX1RZUEVfTk9fREVDT01QUkVTUyk7Ci0JICBpZiAoISBmaWxlKQotCSAgICBnb3Rv
IGZhaWw7Ci0KLQkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CisJICAvKgorCSAgICogUmVzZXQg
ZXJybm8gYXMgaXQgaXMgY3VycmVudGx5IHNldCwgYnV0IHdpbGwgY2F1c2Ugc3Vic2VxdWVudCBj
b2RlCisJICAgKiB0byB0aGluayB0aGVyZSBpcyBhbiBlcnJvci4KKwkgICAqLworCSAgZ3J1Yl9l
cnJubyA9IEdSVUJfRVJSX05PTkU7CiAKLQkgIHAgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcv
JykgKyAxOwotCSAgY3R4LmRpcm5hbWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIHAgLSBkaXJu
YW1lKTsKKwkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4LmZp
bGVuYW1lID0gZ3J1Yl9zdHJyY2hyIChkaXJuYW1lLCAnLycpICsgMTsKKwkgIGN0eC5kaXJuYW1l
ID0gZ3J1Yl9zdHJuZHVwIChkaXJuYW1lLCBjdHguZmlsZW5hbWUgLSBkaXJuYW1lKTsKIAkgIGlm
IChjdHguZGlybmFtZSA9PSBOVUxMKQogCSAgICBnb3RvIGZhaWw7CiAKLQkgIGFsbCA9IDE7Ci0J
ICBncnViX21lbXNldCAoJmluZm8sIDAsIHNpemVvZiAoaW5mbykpOwotCSAgaWYgKGxvbmdsaXN0
KQotCSAgICBwcmludF9maWxlc19sb25nIChwLCAmaW5mbywgJmN0eCk7Ci0JICBlbHNlCi0JICAg
IHByaW50X2ZpbGVzIChwLCAmaW5mbywgJmN0eCk7CisJICAoZnMtPmZzX2RpcikgKGRldiwgY3R4
LmRpcm5hbWUsIHByaW50X2ZpbGUsICZjdHgpOwogCiAJICBncnViX2ZyZWUgKGN0eC5kaXJuYW1l
KTsKIAl9CkBAIC0yNjgsNyArMjY2LDcgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJu
YW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbikKIAogICBncnViX2ZyZWUgKGRl
dmljZV9uYW1lKTsKIAotICByZXR1cm4gMDsKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAK
IHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
