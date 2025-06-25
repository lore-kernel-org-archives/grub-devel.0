Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AFC2DC7EE30
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:43:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP8-0004kd-6Z; Wed, 25 Jun 2025 09:43:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP3-0004it-TL
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:06 -0400
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP1-0001GQ-4G
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:04 -0400
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6088d856c6eso3091148a12.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:43:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858981; x=1751463781; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8mh8mdwPBaLfImBrjK0w1UrFtUBkpFqv5rxHA4YNyBk=;
 b=StFLA4PTcaXalqc2BghcQ4bKw/+s8EsAdE9ZDHfQoq8yIT4tTPGKvvECXSCKFmK9AD
 2fqs0D5JqiX72NdYJ4YvUWaIfOfl/8vU5XuOBxdKU+5C2lNFjPlnCIuYRx4VYLqxhbHj
 7q1NSXikpnVkeetjGiMmIVGg0gMkAIyh4AAd4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858981; x=1751463781;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8mh8mdwPBaLfImBrjK0w1UrFtUBkpFqv5rxHA4YNyBk=;
 b=DuCRgg1ZgYFV8TlMEwcwZrF1ww8A2ZQT8oziNZWR5s3P6d3yWRG8j2xC7HH+SmJAD6
 iPt/C2xd2PU2QL/7EbKDDY1l3aCk5jWiTF/pKaUASOfrjHRBNp3bTUC4JtBldUGR+mwH
 0iymplThEncnjvBMW+gDzYEbJ/IPEzACuZ2swK7MZUtXUVUgdDC4+3xE5uuwoIilqVp0
 pOl1nkTVcrzR/KFH81T30eGuzsyMWShZ4Z/yKl88BzFzbe+F+n6rhk/y3Aoxq36s7FRw
 dfC23n2B2wlT/ewa0bofexq0BL7PQVdrBNBeRwORVRPkyzA77LP+ra4hHNmpIwLgF4Y6
 P55w==
X-Gm-Message-State: AOJu0Yyyog8AB5wuvKXFFWZOOzAVoqQkneDwhNJTUsQlYBoQNAS7TrUR
 vaGohuL3ikq+PXQP3E3+kjM4ILtDu15GSr0gRiWiOSvDbeZxKg8Qf85UX6fLpIq91Fcz6IZbzgc
 od8JwGx4=
X-Gm-Gg: ASbGncvdbK7sxlkluMxIb15rJnhqM6zfdrvHsjYadVQCp/gOYAdivso3oTCQPjjOnho
 H+HbDHFdd17+JQPuEo4SNlsx6VC5NDasv5mHAxuox/1pEy55T33PDR+UNfcyIwQjwlR5Q1LFgd6
 u0NFBYwLNqCF2VcHeK0hjMQGssmWhzM/Y18XjKLTxMyfTCnp7KJOVMKUc+aH4qSQn+s9aWiV5UB
 W1T3hj0P8yg9wUGbkogy0WT6iOAnUbfCnmN5v6ptQsH4NtscIUX9THfkUfN9ZnIo3BQYdNAPg0s
 5Lfmua1zvDLqmK1JT3he+Df+7omr0dy4GSoWZGEadFAZ6zcTXEqDyduxJkeQd5GZpj+3vWhd3c0
 YqM37JR0sB7fwnpq9VaAvxNnOjg==
X-Google-Smtp-Source: AGHT+IGNWkbljONvFdiMNrIhq07aK1B0nZ7rv4s7IKwlnSotXvw3FS2ex3TK0FmBItFMBMiqg/PWuA==
X-Received: by 2002:a05:6402:3507:b0:602:29e0:5e2f with SMTP id
 4fb4d7f45d1cf-60c4d3a4185mr2532875a12.10.1750858981194; 
 Wed, 25 Jun 2025 06:43:01 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.43.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:43:00 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 6/6] loader/efi/linux: Correctly terminate LoadOptions field
Date: Wed, 25 Jun 2025 14:42:43 +0100
Message-ID: <20250625134245.36800-7-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgYSBzaW1wbGUgc3RyaW5nIGZvciBhcmd1bWVudHMgYXJlIHBhc3NlZCBpdCBzaG91bGQgYmUg
TlVMCnRlcm1pbmF0ZWQuIFRoaXMgaXMgdHJ1ZSBmb3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAi
bGludXgiCmNvbW1hbmQuCgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5v
LnppZ2xpb0BjbG91ZC5jb20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxCi0gcmVtb3ZlIHVzZWxlc3Mg
YXNzaWdubWVudC4KCkNoYW5nZXMgc2luY2UgdjIKLSBzcGxpdCBjaGFuZ2VzOwotIGNvcnJlY3Qg
c3BhY2luZy4KLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMiArKwogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDVhMmI3YjVh
MS4uMWJmODAyZWIyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisr
KyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIzMyw2ICsyMzMsOCBAQCBncnVi
X2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90
IHNpemUsIGNoYXIgKmFyZ3MpCiAKICAgbGVuID0gZ3J1Yl91dGY4X3RvX3V0ZjE2IChsb2FkZWRf
aW1hZ2UtPmxvYWRfb3B0aW9ucywgbGVuLAogCQkJICAgIChncnViX3VpbnQ4X3QgKikgYXJncywg
YXJnc19sZW4sIE5VTEwpOworICAvKiBOVUwgdGVybWluYXRlICovCisgICgoZ3J1Yl9lZmlfY2hh
cjE2X3QgKikgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMpW2xlbisrXSA9IDA7CiAgIGxvYWRl
ZF9pbWFnZS0+bG9hZF9vcHRpb25zX3NpemUgPSBsZW4gKiBzaXplb2YgKGdydWJfZWZpX2NoYXIx
Nl90KTsKIAogICBncnViX2RwcmludGYgKCJsaW51eCIsICJzdGFydGluZyBpbWFnZSAlcFxuIiwg
aW1hZ2VfaGFuZGxlKTsKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
