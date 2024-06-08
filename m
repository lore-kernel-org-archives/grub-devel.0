Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA35BC25B76
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 22:00:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG46L-0000bx-Vc; Sat, 08 Jun 2024 17:59:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46K-0000bd-Cr
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:52 -0400
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46I-0007SW-Q9
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:52 -0400
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-4405304d062so7714391cf.1
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 14:59:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717883988;
 x=1718488788; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hjDOQUpSe1+KkWVssGAlUGHad3007a/RFoptyje3PXA=;
 b=Nnf6uoIgntpzpGntkUGhkBgICUd4FKStz6iyL6Wdd+Pm2Ds6CTLxS1IyOgxQCO4TXw
 g4SMxAXbsr10tEhjuyFW5ppIYQV3mwYEkVk7jadHhNL5OD7/MwzPBQGGLSdewmpAacMD
 MyH7QjCWbKKWKIzkg83+lbpv+3bpBwns6RKqZv7T5b5msMRMsX4chxNW0DUrPJNcuzMm
 rtMjiLdl80PuxpBxujiJbU302rk/5nw0TNlfme51wLXnIBatQ96c6f3HM7D0cRi7G99l
 oWsYadDbBsvXSkPKSqyg1Q6MnjeAe0mMzahoYNWktwqRxQwKTtqkPYIZltTPOq1c6Wm/
 vbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717883988; x=1718488788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hjDOQUpSe1+KkWVssGAlUGHad3007a/RFoptyje3PXA=;
 b=L/14N93FcJ13tfHijllZXWqRjMPULHhIm6y7XuEViPy8GA9pvQlAB9R+rBiihe/XAh
 enbHdmk/mGWfdS8rWxrbzR0x58+x468cnaMO95qHojJ5KxNHm4lAQwFlXln851F7uqDp
 qppOsb/73dMNgEQO5i0UALpyuKUI2TeP5Eq6vWuyOWEHhbR7BpmM8rXZCXnSs9DDqrp1
 V+mXzTbB6cH83SNOMOOxutUm3kS9JthBU5rW9Jt3l5KDmtC/w/i7Jgpr6s1oOfBcjpBA
 ZK7lvDR9ZXfyRz2QajNB5feK0AMpVQm8ehOgkLlzShWCa+NO/lS2UPaTGV27DA2tc5jL
 J0Kg==
X-Gm-Message-State: AOJu0YxXPPupRm2sxcolE9HOcd9KAAeujH5+8q2rvkE7KJX/TadR6Oun
 5hsn1ZMB7ibVFBnCwjiRm8KhW+SmUB/VXT5A65vEY4Hiesi3qD/d4XjSypoi1DbfSqphBsNBs6d
 sYw==
X-Google-Smtp-Source: AGHT+IG/XCm8iwj552MSW3UqkWSkXMwitFiE3zK57kb9gkRrU+M8qXtMaSSxe0GHT9ZTNMybA6pyjQ==
X-Received: by 2002:a05:622a:1449:b0:440:25f2:4af3 with SMTP id
 d75a77b69052e-44041c139f4mr69656631cf.45.1717883988123; 
 Sat, 08 Jun 2024 14:59:48 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4406203775bsm2394711cf.72.2024.06.08.14.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 14:59:47 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 3/3] commands/ls: Proper line breaks between arguments
Date: Sat,  8 Jun 2024 16:58:33 -0500
Message-Id: <6988321447bea1613d81c959b7dc983d01d106f7.1714214367.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1714214367.git.development@efficientek.com>
References: <cover.1714214367.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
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

VGhlcmUgc2hvdWxkIGJlIGEgYmxhbmsgbGluZSBiZWZvcmUgZWFjaCBkaXJlY3RvcnkgYXJndW1l
bnQgYW5kIGJlZm9yZQplYWNoIGZpbGUgYXJ1Z21lbnQgdGhhdCBjb21lIGFmdGVyIGEgZGlyZWN0
b3J5IGFyZ3VtZW50LiBUaGlzIGJyaW5ncyB0aGUKbHMgY29tbWFuZCBtb3JlIGlubGluZSB3aXRo
IEdOVSdzIGxzLiBBbHRob3VnaCBvbmUga2V5IGRpZmZlcmVuY2Ugc3RpbGwgaXMKdGhhdCBHTlUn
cyBscyByZW9yZGVycyB0aGUgb3V0cHV0IG9mIGFyZ3VtZW50cyBzbyB0aGF0IGFsbCBmaWxlIGFy
Z3VtZW50cwphcmUgZ3JvdXBlZCBhdCB0aGUgYmVnaW5uaW5nIG9mIG91dHB1dCwgd2hpbGUgR1JV
QidzIGxzIGRvZXMgbm8gcmVvcmRlcmluZwphbmQgc2hvd3Mgb3V0cHV0IGZvciBlYWNoIGFydW1l
bnQgaW4gdGhlIG9yZGVyIHRoYXQgaXQgd2FzIHNwZWNpZmllZCBvbgp0aGUgY29tbWFuZCBsaW5l
LiBBbHNvIGZpeGVkIGlzIGFuIGlzc3VlIHdoZXJlIHRoZXJlIHdhcyBhIGJsYW5rIGxpbmUKYmV0
d2VlbiB0aGUgb3V0cHV0IG9mIGNvbnNlY3V0aXZlIGZpbGUgcGF0aCBhcmd1bWVudHMsIHdoaWNo
IG5lZWRsZXNzbHkKd2FzdGVzIHZhbHVhYmxlIHNjcmVlbiBzcGFjZS4KClNpZ25lZC1vZmYtYnk6
IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMgfCAzMiArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDI1IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwpp
bmRleCAxMDkzOWVlZmVhYjUuLjBhMzA3MDM3MjgyMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAgLTkyLDYgKzkyLDgg
QEAgc3RydWN0IGdydWJfbHNfbGlzdF9maWxlc19jdHgKICAgaW50IGh1bWFuOwogICBpbnQgbG9u
Z2xpc3Q7CiAgIGludCBwcmludF9kaXJoZHI7CisgIGludCBmaXJzdF9hcmc7CisgIGludCBwcmV2
X2ZpbGU7CiB9OwogCiAvKiBIZWxwZXIgZm9yIGdydWJfbHNfbGlzdF9maWxlcy4gICovCkBAIC0x
MDUsNiArMTA3LDE5IEBAIHByaW50X2ZpbGVzIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qg
c3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogICBpZiAoKCEgY3R4LT5hbGwpICYmIChm
aWxlbmFtZVswXSA9PSAnLicpKQogICAgIHJldHVybiAwOwogCisgIC8qIE5ldmVyIHByaW50IGEg
bGVhZGluZyBuZXdsaW5lIGlmIHRoaXMgaXMgdGhlIGZpcnN0IGFyZyAqLworICBpZiAoISBjdHgt
PmZpcnN0X2FyZykKKyAgICAvKgorICAgICAqIFByaW50IGxlYWRpbmcgbmV3bGluZShzKSBpZiAo
dGhpcyBpcyBhIGZpbGUgYXJndW1lbnQgYW5kIHRoZSBwcmV2aW91cworICAgICAqIHdhcyBub3Qp
IG9yIHRoaXMgaXMgdGhlIGZpcnN0IGZpbGUgZnJvbSBhIGRpcmVjdG9yeSBhcmd1bWVudC4KKyAg
ICAgKi8KKyAgICBpZiAoKChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYmICghIGN0eC0+cHJldl9m
aWxlKSkgfHwgY3R4LT5wcmludF9kaXJoZHIpCisgICAgeworICAgICAgZ3J1Yl94cHV0cyAoIlxu
Iik7CisgICAgICBpZiAoISBjdHgtPmxvbmdsaXN0KQorCWdydWJfeHB1dHMgKCJcbiIpOworICAg
IH0KKwogICBpZiAoY3R4LT5wcmludF9kaXJoZHIpCiAgICAgewogICAgICAgZ3J1Yl9wcmludGYg
KCIlczpcbiIsIGN0eC0+ZGlybmFtZSk7CkBAIC0xOTAsNyArMjA1LDggQEAgcHJpbnRfZmlsZSAo
Y29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5m
bywKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGly
bmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4sIGludCBkaXJoZHIpCitncnVi
X2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50
IGh1bWFuLAorCQkgICAgaW50IGRpcmhkciwgaW50IGZpcnN0X2FyZywgaW50ICpwcmV2X2ZpbGUp
CiB7CiAgIGNoYXIgKmRldmljZV9uYW1lOwogICBncnViX2ZzX3QgZnM7CkBAIC0yMzksNyArMjU1
LDkgQEAgZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGlu
dCBhbGwsIGludCBodW1hbiwgaW50IGRpcmhkcikKIAkuYWxsID0gYWxsLAogCS5odW1hbiA9IGh1
bWFuLAogCS5sb25nbGlzdCA9IGxvbmdsaXN0LAotCS5wcmludF9kaXJoZHIgPSBkaXJoZHIKKwku
cHJpbnRfZGlyaGRyID0gZGlyaGRyLAorCS5maXJzdF9hcmcgPSBmaXJzdF9hcmcsCisJLnByZXZf
ZmlsZSA9ICpwcmV2X2ZpbGUKICAgICAgIH07CiAKICAgICAgIChmcy0+ZnNfZGlyKSAoZGV2LCBw
YXRoLCBwcmludF9maWxlcywgJmN0eCk7CkBAIC0yNjIsMTEgKzI4MCwxMSBAQCBncnViX2xzX2xp
c3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFu
LCBpbnQgZGlyaGRyKQogCiAJICAoZnMtPmZzX2RpcikgKGRldiwgY3R4LmRpcm5hbWUsIHByaW50
X2ZpbGUsICZjdHgpOwogCisJICAqcHJldl9maWxlID0gMTsKIAkgIGdydWJfZnJlZSAoY3R4LmRp
cm5hbWUpOwogCX0KLQotICAgICAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKLQln
cnViX3hwdXRzICgiXG4iKTsKKyAgICAgIGVsc2UKKwkqcHJldl9maWxlID0gMDsKIAogICAgICAg
Z3J1Yl9yZWZyZXNoICgpOwogICAgIH0KQEAgLTI4NCwxNCArMzAyLDE0IEBAIHN0YXRpYyBncnVi
X2Vycl90CiBncnViX2NtZF9scyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdj
LCBjaGFyICoqYXJncykKIHsKICAgc3RydWN0IGdydWJfYXJnX2xpc3QgKnN0YXRlID0gY3R4dC0+
c3RhdGU7Ci0gIGludCBpOworICBpbnQgaSwgcHJldl9maWxlID0gMDsKIAogICBpZiAoYXJnYyA9
PSAwKQogICAgIGdydWJfbHNfbGlzdF9kZXZpY2VzIChzdGF0ZVswXS5zZXQpOwogICBlbHNlCiAg
ICAgZm9yIChpID0gMDsgaSA8IGFyZ2M7IGkrKykKICAgICAgIGdydWJfbHNfbGlzdF9maWxlcyAo
YXJnc1tpXSwgc3RhdGVbMF0uc2V0LCBzdGF0ZVsyXS5zZXQsIHN0YXRlWzFdLnNldCwKLQkJCSAg
YXJnYyA+IDEpOworCQkJICBhcmdjID4gMSwgaSA9PSAwLCAmcHJldl9maWxlKTsKIAogICByZXR1
cm4gMDsKIH0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
