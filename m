Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20542C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 12:35:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBC4r-0000Mp-6i; Sat, 03 May 2025 08:34:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBC4o-0000MW-HM
 for grub-devel@gnu.org; Sat, 03 May 2025 08:34:42 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBC4l-0004pC-NL
 for grub-devel@gnu.org; Sat, 03 May 2025 08:34:41 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-30eef9ce7feso26657801fa.0
 for <grub-devel@gnu.org>; Sat, 03 May 2025 05:34:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746275677; x=1746880477; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=7+OlYh1FR5+i/FuSBNCuEbiX7ddmBwOhTuAGXeNjxBQ=;
 b=CeqhO+4rocqpwQX3VrzXIUePCf86NHEe4gszu3vZ62ZLN64pPQGRpaQjSLMJ3sRQG/
 FthyyE9NDxzXpGWfNczDkJIJ3uw5D9PXMwyQZH4xY2XeyBSkiL2hSogYxCJKy6HX0HmE
 hTnwVNDsy3bYazeblaot4LGGrrSeWNAY61SLAfYiCHm1Pe0DKwI3fkrZHQAVLo1SOW+/
 EYrNH1NQwuq+mEjuV2lfZY0PMuniFchUyCeg5JMNyL26IlsVqsNJ37xNKQzEtullLZPh
 SNqzTO9tmjRYBaSW2AbegozLDcBJh92fnuoNb3HdmEtVX4Rtt9O4A1hepNdaXQsYaQnM
 ORLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746275677; x=1746880477;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=7+OlYh1FR5+i/FuSBNCuEbiX7ddmBwOhTuAGXeNjxBQ=;
 b=CGgdWX3OYkH8LmIuvtoYbMF2FP/aHmdmx9WTdLUvQBzh8TLU4N3Vvk9QqDvYc8MAe9
 nPxWLheIQOoCLuAJ7kJG/6Wx1DrG8PG4EpYR5jCn4eoLFjkwDkNGyLkIgt5AUnCjRTvi
 nq3tfMWvYwbORKxRX8mhQZidGb/TNC1Miou1K5yQZdjWN7ylYCrPHHC/ZEIwCgu0+4+m
 jCqaJ+bIgUfZ9GYDJ57QcHE7TQbpK577/9L+QQzaz+Fo3OrBd+kFW0VVyUrhxvMBtjqw
 qCWTm3eoOI5+WI8PJ04RYakE4CDi/EEQ1sSTiJvCsPdL/afdQIOrD6zivSAR88mhSDaM
 7x1Q==
X-Gm-Message-State: AOJu0YwUaF9FZ6IJSH4f01ESmIsEY7aTsufIe4nFLu7p1xCaVYxNP5pm
 3x3GZ8/f1SPbMZrg/wxLohLDRC0PSnhsXGCKReDzZe1epmXqg+FHM6sPDg==
X-Gm-Gg: ASbGncsA6uxWU+ZjelfjUhiDN3QSId8/dnSycmQhEycpiIx7ikDjfbogBJDCXmn0E75
 uVPqfR9rXRR85DF67F4ya5xnI1T9Ar0KuLdIYCbNffaxJrWCDspsmbmMBwqJ/JsAqQdcfoU6Tsa
 giMqYGE2YeO9Y1hbVemqkfH3mzpPC6lHlS0+SFDgA3wBhXOSI5W/tu9A04rOdzRxkiKU0LwRGhX
 JbqIbKdCDFESt3TQt/qmPA+RjO8KLKHvDTw/zECPk448jin8Cjk4xJDEE8P/URYcn6W+VXLDpwe
 9PG07Z4v1NLBWTcbtEYR7HG8gFrEjfODFQ==
X-Google-Smtp-Source: AGHT+IG5kXwTe5VK4dTKxtQO4s1/litbz8Yb06KBx4IWl6HmJ/PUiGnKrC7g0bfKqWCdvPdA68jctQ==
X-Received: by 2002:a05:6512:4006:b0:549:86c8:1132 with SMTP id
 2adb3069b0e04-54f9efcc8f4mr322274e87.17.1746275676446; 
 Sat, 03 May 2025 05:34:36 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94f1fcdsm773203e87.205.2025.05.03.05.34.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 05:34:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2] ia64: Disable optimizations using floating-point
 arithmetics
Date: Sat,  3 May 2025 12:34:21 +0000
Message-ID: <20250503123432.104381-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T3B0aW9ucyAtbWlubGluZS1pbnQtZGl2aWRlLSogZW5hYmxlIHBlcmZvcm1pbmcgaW50IGRpdmlz
aW9uIHVzaW5nIGZsb2F0aW5nCnBvaW50IHVuaXQuClRoZXkgZG9uJ3Qgd29yayBpbiBza2kgZW11
bGF0b3IgYW5kIHBvc3NpYmx5IG9uIHNvbWUgcmVhbCBoYXJkd2FyZS4KV2UgZG9uJ3QgcmVhbGx5
IG5lZWQgdGhlbSwgc28ganVzdCB1c2Ugbm9ybWFsIGRpdmlzaW9uLgoKU2lnbmVkLW9mZi1ieTog
VmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZmlndXJlLmFj
ICAgICAgICAgICAgICAgIHwgNCArKy0tCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgfCAy
ICstCiAyIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggZTM0ZTNjZDU5Li4y
ZTk1ZGJjZTkgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAg
LTk1OSw5ICs5NTksOSBAQCBpZiB0ZXN0IHgiJHBsYXRmb3JtIiAhPSB4ZW11IDsgdGhlbgogCQkg
ICAgICAgICBbZ3J1Yl9jdl90YXJnZXRfY2Nfc29mdF9mbG9hdD0iLW1hcmNoPXJ2NjRpbWFjX3pp
Y3NyX3ppZmVuY2VpIC1tYWJpPWxwNjQiXSwgW10pCiAgICAgZmkKICAgICBpZiB0ZXN0ICJ4JHRh
cmdldF9jcHUiID0geGlhNjQ7IHRoZW4KLSAgICAgICBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1t
bm8taW5saW5lLWZsb2F0LWRpdmlkZSAtbW5vLWlubGluZS1zcXJ0IC1XZXJyb3IiCisgICAgICAg
Q0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbW5vLWlubGluZS1pbnQtZGl2aWRlIC1tbm8taW5saW5l
LWZsb2F0LWRpdmlkZSAtbW5vLWlubGluZS1zcXJ0IC1XZXJyb3IiCiAgICAgICAgQUNfQ09NUElM
RV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11dKV0sCi0JCSAgICAgICAgIFtncnVi
X2N2X3RhcmdldF9jY19zb2Z0X2Zsb2F0PSItbW5vLWlubGluZS1mbG9hdC1kaXZpZGUgLW1uby1p
bmxpbmUtc3FydCJdLCBbXSkKKwkJICAgICAgICAgW2dydWJfY3ZfdGFyZ2V0X2NjX3NvZnRfZmxv
YXQ9Ii1tbm8taW5saW5lLWludC1kaXZpZGUgLW1uby1pbmxpbmUtZmxvYXQtZGl2aWRlIC1tbm8t
aW5saW5lLXNxcnQiXSwgW10pCiAgICAgZmkKICAgICBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUiID0g
eHNoNDsgdGhlbgogICAgICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW00LW5vZnB1IC1XZXJy
b3IiCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYKaW5kZXggOWNjMGEwYWMzLi5jZjY1ZjM2N2IgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29y
ZS5kZWYKQEAgLTU3LDcgKzU3LDcgQEAga2VybmVsID0gewogICB4ODZfNjRfZWZpX2xkZmxhZ3Mg
ICAgICAgPSAnJChUQVJHRVRfUkVMT0NBVEFCTEUpJzsKICAgeDg2XzY0X2VmaV9zdHJpcGZsYWdz
ICAgID0gJy0tc3RyaXAtdW5uZWVkZWQgLUsgc3RhcnQgLVIgLm5vdGUgLVIgLmNvbW1lbnQgLVIg
Lm5vdGUuZ251LmdvbGQtdmVyc2lvbic7CiAKLSAgaWE2NF9lZmlfY2ZsYWdzID0gJy1mc2hvcnQt
d2NoYXIgLWZuby1idWlsdGluIC1mcGljIC1taW5saW5lLWludC1kaXZpZGUtbWF4LXRocm91Z2hw
dXQnOworICBpYTY0X2VmaV9jZmxhZ3MgPSAnLWZzaG9ydC13Y2hhciAtZm5vLWJ1aWx0aW4gLWZw
aWMnOwogICBpYTY0X2VmaV9sZGZsYWdzID0gJy1zaGFyZWQnOwogICBpYTY0X2VmaV9zdHJpcGZs
YWdzID0gJy0tc3RyaXAtdW5uZWVkZWQgLUsgc3RhcnQgLVIgLm5vdGUgLVIgLmNvbW1lbnQgLVIg
Lm5vdGUuZ251LmdvbGQtdmVyc2lvbic7CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
