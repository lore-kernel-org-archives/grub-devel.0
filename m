Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C8EEC41513
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 22:00:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG46I-0000as-RN; Sat, 08 Jun 2024 17:59:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46H-0000ac-Se
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:49 -0400
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG46G-0007RJ-DP
 for grub-devel@gnu.org; Sat, 08 Jun 2024 17:59:49 -0400
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-4405a5425baso2850051cf.2
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 14:59:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717883986;
 x=1718488786; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s0nyOzlkYDgPnOlCKIoXPBbx3pWgcY2mGIjs0R+jq4Y=;
 b=G1IrPJt9qycDA0GUNbCz1Mp3Px3CKVaaX/PigdVzE3y/JrmQqVr2llfUF+k2zWdUbk
 oOaJTApEXzSwiSU+RKQfEu0elUREAjHlRQm/ru+NNrPxifKSmfxOTanH9yWm4vyuj4Zo
 9EQtZJwSpveBR2iryxGtOGwcOUHbUILnR7r5Ymgoh5QskKTbn0lW7E6eF7aKNof/T6/F
 0pVKhdtPn2mslOMpJybvuC9gFKzW3hUOfjbgN+TiVHIHyL6+iRMgjql86t4v/4y9NWhz
 InHLJafl3Ct5++i5YZa1o8zHybZUSMzt+yV1HGJs97AgX/kOIVr6lJhrgYtqy/kuEf9I
 M1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717883986; x=1718488786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=s0nyOzlkYDgPnOlCKIoXPBbx3pWgcY2mGIjs0R+jq4Y=;
 b=eA0td5qHR19chy8y16x8KmL1BgdHX4jRkyCrFVq+xcS7BhDBJNiXbGY34/tRy2ZIhy
 vqXByYl3XR5v4fPzF4zAnIgwVKYFERvfXrS7vjz7zk9RRpG6zX7DyJ6A8qKmKnVg0+Yp
 aNyg3iwnh02Mh+0svPRd/OdMe4cOI3DC+MK/SgUJXdgPO69b6jwNcz16pDK/OHjzKGMS
 QkjHI54yUrjVmJixLUSMYkOU7YvZhYglE+mVepYb1H30lx9icXyfWWYhFpryD+oKngKe
 qSNZ16cwAtQlGMrxf0lGN8IbXanuWwFQTg10Rq4u69kH26B5nZdeslabgHCHtUgNy5NU
 0P9Q==
X-Gm-Message-State: AOJu0Yx/LSOr9ogTCrEcbZRZTYG8j2xBYyPYyx6PNpBlI4tRVgXgFhXm
 dsK2urUQ3hDyIR0A3oBEnWbIFZWldPjeA4oETkoG7HASJLcCg4lR/kQ7zjrGW5nc9I38VIz1B33
 M6A==
X-Google-Smtp-Source: AGHT+IF+gSO9pAwwyB4mfCBskEu8H7ZWXT8CqYs8li7p6i2Oc46BI+vQQ4J/4j3VboB1t1ZPlD9Quw==
X-Received: by 2002:ac8:5d02:0:b0:440:25d4:805a with SMTP id
 d75a77b69052e-44041c69e21mr92555731cf.28.1717883986194; 
 Sat, 08 Jun 2024 14:59:46 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4406203775bsm2394711cf.72.2024.06.08.14.59.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 14:59:45 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/3] commands/ls: Add directory header for dir args and
 print full paths for file args
Date: Sat,  8 Jun 2024 16:58:32 -0500
Message-Id: <cd02a1fa4512ee6470934da90b312566024ab9e3.1714214367.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1714214367.git.development@efficientek.com>
References: <cover.1714214367.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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

TGlrZSB0aGUgR05VIGxzIGZpcnN0IHByaW50IGEgbGluZSB3aXRoIHRoZSBkaXJlY3RvcnkgcGF0
aCBiZWZvcmUgcHJpbnRpbmcKZmlsZXMgaW4gdGhlIGRpcmVjdG9yeSwgd2hpY2ggd2lsbCBub3Qg
aGF2ZSBhIGRpcmVjdG9yeSBjb21wb25lbnQsIGJ1dCBvbmx5CmlmIHRoZXJlIGlzIG1vcmUgdGhh
biBvbmUgYXJndW1lbnQuIEFsc28sIGZvciBhcmd1bWVudHMgdGhhdCBhcmUgcGF0aHMgdG8KZmls
ZXMsIHByaW50IHRoZSBmdWxsIHBhdGggb2YgdGhlIGZpbGUuCgpTaWduZWQtb2ZmLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9j
b21tYW5kcy9scy5jIHwgMjUgKysrKysrKysrKysrKysrKysrLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDE4IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwppbmRleCA2YTQ1Yjk5
OGUzMGQuLjEwOTM5ZWVmZWFiNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMK
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAgLTkxLDYgKzkxLDcgQEAgc3RydWN0IGdy
dWJfbHNfbGlzdF9maWxlc19jdHgKICAgaW50IGFsbDsKICAgaW50IGh1bWFuOwogICBpbnQgbG9u
Z2xpc3Q7CisgIGludCBwcmludF9kaXJoZHI7CiB9OwogCiAvKiBIZWxwZXIgZm9yIGdydWJfbHNf
bGlzdF9maWxlcy4gICovCkBAIC05OCwxMSArOTksMTggQEAgc3RhdGljIGludAogcHJpbnRfZmls
ZXMgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8g
KmluZm8sCiAJICAgICB2b2lkICpkYXRhKQogeworICBjaGFyICpwYXRobmFtZSA9IE5VTEw7CiAg
IHN0cnVjdCBncnViX2xzX2xpc3RfZmlsZXNfY3R4ICpjdHggPSBkYXRhOwogCiAgIGlmICgoISBj
dHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09ICcuJykpCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYg
KGN0eC0+cHJpbnRfZGlyaGRyKQorICAgIHsKKyAgICAgIGdydWJfcHJpbnRmICgiJXM6XG4iLCBj
dHgtPmRpcm5hbWUpOworICAgICAgY3R4LT5wcmludF9kaXJoZHIgPSAwOworICAgIH0KKwogICBp
ZiAoISBjdHgtPmxvbmdsaXN0KQogICAgIHsKICAgICAgIGlmIChjdHgtPmZpbGVuYW1lICE9IE5V
TEwpCkBAIC0xMTQsNyArMTIyLDYgQEAgcHJpbnRfZmlsZXMgKGNvbnN0IGNoYXIgKmZpbGVuYW1l
LCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAgIGlmICghIGluZm8tPmRp
cikKICAgICB7CiAgICAgICBncnViX2ZpbGVfdCBmaWxlOwotICAgICAgY2hhciAqcGF0aG5hbWU7
CiAKICAgICAgIGlmIChjdHgtPmRpcm5hbWVbZ3J1Yl9zdHJsZW4gKGN0eC0+ZGlybmFtZSkgLSAx
XSA9PSAnLycpCiAJcGF0aG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIiVzJXMiLCBjdHgtPmRpcm5h
bWUsIGZpbGVuYW1lKTsKQEAgLTE0MCw3ICsxNDcsNiBAQCBwcmludF9maWxlcyAoY29uc3QgY2hh
ciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgICAg
IGVsc2UKIAlncnViX3hwdXRzICgiPz8/Pz8/Pz8/Pz8/Iik7CiAKLSAgICAgIGdydWJfZnJlZSAo
cGF0aG5hbWUpOwogICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAgICAgfQogICBl
bHNlCkBAIC0xNjIsNyArMTY4LDEwIEBAIHByaW50X2ZpbGVzIChjb25zdCBjaGFyICpmaWxlbmFt
ZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogCQkgICAgIGRhdGV0aW1l
LmRheSwgZGF0ZXRpbWUuaG91ciwKIAkJICAgICBkYXRldGltZS5taW51dGUsIGRhdGV0aW1lLnNl
Y29uZCk7CiAgICAgfQotICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIGZpbGVuYW1lLCBpbmZvLT5k
aXIgPyAiLyIgOiAiIik7CisgIGdydWJfcHJpbnRmICgiJXMlc1xuIiwgKGN0eC0+ZmlsZW5hbWUp
ID8gcGF0aG5hbWUgOiBmaWxlbmFtZSwKKwkJCSBpbmZvLT5kaXIgPyAiLyIgOiAiIik7CisKKyAg
Z3J1Yl9mcmVlIChwYXRobmFtZSk7CiAKICAgcmV0dXJuIDA7CiB9CkBAIC0xODEsNyArMTkwLDcg
QEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rp
cmhvb2tfaW5mbyAqaW5mbywKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfbHNfbGlzdF9m
aWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4pCitn
cnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwg
aW50IGh1bWFuLCBpbnQgZGlyaGRyKQogewogICBjaGFyICpkZXZpY2VfbmFtZTsKICAgZ3J1Yl9m
c190IGZzOwpAQCAtMjI5LDcgKzIzOCw4IEBAIGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAqZGly
bmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4pCiAJLmZpbGVuYW1lID0gTlVM
TCwKIAkuYWxsID0gYWxsLAogCS5odW1hbiA9IGh1bWFuLAotCS5sb25nbGlzdCA9IGxvbmdsaXN0
CisJLmxvbmdsaXN0ID0gbG9uZ2xpc3QsCisJLnByaW50X2RpcmhkciA9IGRpcmhkcgogICAgICAg
fTsKIAogICAgICAgKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzLCAmY3R4KTsK
QEAgLTI0NCw2ICsyNTQsNyBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJS
X05PTkU7CiAKIAkgIC8qIFBBVEggbWlnaHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4
LnByaW50X2RpcmhkciA9IDA7CiAJICBjdHguZmlsZW5hbWUgPSBncnViX3N0cnJjaHIgKGRpcm5h
bWUsICcvJykgKyAxOwogCSAgY3R4LmRpcm5hbWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIGN0
eC5maWxlbmFtZSAtIGRpcm5hbWUpOwogCSAgaWYgKGN0eC5kaXJuYW1lID09IE5VTEwpCkBAIC0y
NzksOCArMjkwLDggQEAgZ3J1Yl9jbWRfbHMgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBp
bnQgYXJnYywgY2hhciAqKmFyZ3MpCiAgICAgZ3J1Yl9sc19saXN0X2RldmljZXMgKHN0YXRlWzBd
LnNldCk7CiAgIGVsc2UKICAgICBmb3IgKGkgPSAwOyBpIDwgYXJnYzsgaSsrKQotICAgICAgZ3J1
Yl9sc19saXN0X2ZpbGVzIChhcmdzW2ldLCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJdLnNldCwKLQkJ
CSAgc3RhdGVbMV0uc2V0KTsKKyAgICAgIGdydWJfbHNfbGlzdF9maWxlcyAoYXJnc1tpXSwgc3Rh
dGVbMF0uc2V0LCBzdGF0ZVsyXS5zZXQsIHN0YXRlWzFdLnNldCwKKwkJCSAgYXJnYyA+IDEpOwog
CiAgIHJldHVybiAwOwogfQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
