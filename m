Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C976EEB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 18:58:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVcl5-0001uy-Ka; Mon, 14 Aug 2023 14:57:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcl2-0001Pm-GR
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:40 -0400
Received: from mail-vk1-xa2d.google.com ([2607:f8b0:4864:20::a2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcl0-0000AZ-Re
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:40 -0400
Received: by mail-vk1-xa2d.google.com with SMTP id
 71dfb90a1353d-487d56c5c4dso1192923e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 11:57:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692039457;
 x=1692644257; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=36OZ9WkanoKGTr+KNfUVGFFSeVP5dcFTjtYbXXiO9cE=;
 b=vGKGvLI1Jozqez2sojhz7rj+vt+C6Qfgfhi0CcZRvZC3nDDgn0FOEVAWZvCgFlOt/3
 WTTOLFkRxFdYaDqzP0HDNKzfos/oPDEerwbzL22zdumIbeL/HXCIS/irRCfC9769NIcD
 eKRySxhfhRKNwxYzlCKaNPwOkUcXR7wyFGbm44lXCgAc9MXtNmYZnSwrqTuN7XmXEJup
 vGT0836G3xNPF4GmN02ARd1lc3pa3d9AB4KaRTDWKuwe3F54Af1XLCLRZpY8VDaI4US1
 Lt4U+9wPXvJS3sv/cnQ/CBt2jRCu88yfQ+vWUYzb58l+QtZTpBbiDLXTw802CCkYTDk+
 //cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692039457; x=1692644257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=36OZ9WkanoKGTr+KNfUVGFFSeVP5dcFTjtYbXXiO9cE=;
 b=c0tJR4JfFASa0KVmztAerzJdkOdyK7XlZYurx7Xvwt1MuWQAK5tdbmCAa+e4P3z9A+
 zfbUsxWNQ6FsdTmJPNyKq/1f7xcMEBI9bdtAXmqqTZ16aJqhi9kg/lr0kxIEozl1jkM2
 21pQFVbXYZKruzgS4ihkfOjqmjFzix0H5GA/gYfeFsZqsNYX9hTfbCywF9ExAKw29PSR
 DIscMroP3Swl+Cg7e0UrhT1jkJl5aqlAe3JwwCwxdL02N3VKrSjDN/7M+LHN5mBJT9fN
 +G1vQvYbd0GH6YhSTxFc6XpKylfmymR5/dhaajCwZ/GYAEY+9A/X+s+cI33d0pNnYCo/
 6bZQ==
X-Gm-Message-State: AOJu0YwoirxRRg3qdHosA9z5L5pcMWulZvMlYM43mGWvxlKXZ5wLqhOT
 +naCNUHRu8gc0eHSt/cPqrO3IkHL+sO6K8+RYIs=
X-Google-Smtp-Source: AGHT+IF7qmVsP4krnVBzPZPbpBRHIfThL2/7mRzxeyqXjDTRDU0aMUNNAWLLyz6U9pT27itcrm7xXQ==
X-Received: by 2002:a1f:4987:0:b0:487:62c1:f093 with SMTP id
 w129-20020a1f4987000000b0048762c1f093mr12490890vka.9.1692039457409; 
 Mon, 14 Aug 2023 11:57:37 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f18-20020ac5c5b2000000b00486051dc660sm1610524vkl.3.2023.08.14.11.57.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 11:57:36 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] commands/ls: Proper line breaks between arguments
Date: Mon, 14 Aug 2023 13:57:10 -0500
Message-Id: <d6e10a6bd8fbcc681c4384985decea953e35d305.1692039025.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
References: <cover.1692039025.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2d;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2d.google.com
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
bmRleCBmYzFlZTMyODE4NDEuLjkwZmI0ZDJiOWVjNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Nv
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
YXRoLCBwcmludF9maWxlcywgJmN0eCk7CkBAIC0yNTYsMTEgKzI3NCwxMSBAQCBncnViX2xzX2xp
c3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFu
LCBpbnQgZGlyaGRyKQogCiAJICAoZnMtPmZzX2RpcikgKGRldiwgY3R4LmRpcm5hbWUsIHByaW50
X2ZpbGUsICZjdHgpOwogCisJICAqcHJldl9maWxlID0gMTsKIAkgIGdydWJfZnJlZSAoY3R4LmRp
cm5hbWUpOwogCX0KLQotICAgICAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKLQln
cnViX3hwdXRzICgiXG4iKTsKKyAgICAgIGVsc2UKKwkqcHJldl9maWxlID0gMDsKIAogICAgICAg
Z3J1Yl9yZWZyZXNoICgpOwogICAgIH0KQEAgLTI3OCwxNCArMjk2LDE0IEBAIHN0YXRpYyBncnVi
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
