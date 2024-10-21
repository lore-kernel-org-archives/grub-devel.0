Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DBB82D0E6C8
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:09:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nTB-0006oG-W9; Mon, 21 Oct 2024 04:08:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT5-0006WM-95
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:49 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT3-00020D-KY
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:47 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-37d63a79bb6so3232047f8f.0
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:08:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498123; x=1730102923; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/g4n1IUnUCrbn+SfmqyjaRfztSTQjCFbHcScE1ni9K8=;
 b=OTAhMOMusduQ4kgCvJEG5WBI3+Q2yG5sRelWHgbyFR4opYdubZ2n8jL99siO6+iqPw
 Tc2DKeZM0a8ydZGZXsrGroI8YyWX3W8j2pE4rYhf8Rp7gKGGf3ZDUzCF6zBj8P3fjDke
 p9auNG1fHH4gzne8fJK/ADpJId6FjMVR+osF8SGsClYI+qHXwvS9sgXHV2+KdABOiyAO
 UWA6uOLuuhgHNdam0wf2vRFgLOTIUsqKuCxnB7JWlVoXcd7kbLx5+mPfInh8qdBvCkEr
 bTwl2SiM7lPBSV1OmHO78SgKhXEn2qbtSui5tWJBAfFskmmkoflm0anVuxVpqggPG41N
 tHFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498123; x=1730102923;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/g4n1IUnUCrbn+SfmqyjaRfztSTQjCFbHcScE1ni9K8=;
 b=iotAFP7V3fCWg7hzINi3hRo6VAbMPyZnCM6K5C3zK+YCAlimdxPB5kyAXhS5MKDcSk
 fgVBlz9doIM65igBWBs6ecfmzSXfiSYePi77x31pggk00kIQslTY6SwHlDfV8A608Mpj
 sun9YgiEX147Oya6uPlSHUvUIKXwmYubFqpAE4gjVYcO2KXFzNUE4DDVvtzantni+X5t
 6ZxvLpzVuB/mMlweC9w1e1j+g+Ypl1lZwkCMVLZpSPpT4L6S9xaFs5CwgahZbFJrcMFr
 xDHXr3+YbSCx5d5J4dYEfP8+uccAEYwbsKhyPksi5r7J7ndjwsjOxZwqEEvw1F96bcCL
 qYkA==
X-Gm-Message-State: AOJu0YwxT2+oHZ5A7PrtNxICwu5vnr/rL1DmiTYWNAdvDekq88oEz2FW
 6cag16tNCY0X5dkyTwgeUSpeMDksH4WSDfbpuMIBBtlYQmpgvD6UOZPPXj1wMVNouJ5Xz39bKFm
 o
X-Google-Smtp-Source: AGHT+IERtYhahAU+G6jmj3ZLgipIXO0XN2K4460XyJiiVqpcACihh9XgKNpQOjVVNun8q2UkoVFvig==
X-Received: by 2002:a05:6000:e51:b0:37d:5173:7a54 with SMTP id
 ffacd0b85a97d-37eb4897acfmr6749467f8f.52.1729498122876; 
 Mon, 21 Oct 2024 01:08:42 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e5ad365d4dsm2958439a91.14.2024.10.21.01.08.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:08:42 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 27/33] tpm2_key_protector: Implement NV index
Date: Mon, 21 Oct 2024 16:07:05 +0800
Message-ID: <20241021080712.14138-28-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWItcHJvdGVjdApoYXMgbm90IGJlZW4gdXBkYXRlZC4gdHBtMi10b29scyBjYW4gYmUgdXNl
ZCB0byBpbnNlcnQgYSBrZXkgaW50bwp0aGUgTlYgaW5kZXguCgpBbiBleGFtcGxlIG9mIGluc2Vy
dGluZyBhIGtleSB1c2luZyB0cG0yLXRvb2xzOgoKICAjIEdldCByYW5kb20ga2V5LgogIHRwbTJf
Z2V0cmFuZG9tIDMyID4ga2V5LmRhdAoKICAjIENyZWF0ZSBwcmltYXJ5IG9iamVjdC4KICB0cG0y
X2NyZWF0ZXByaW1hcnkgLUMgbyAtZyBzaGEyNTYgLUcgZWNjIC1jIHByaW1hcnkuY3R4CgogICMg
Q3JlYXRlIHBvbGljeSBvYmplY3QuIGBwY3JzLmRhdGAgY29udGFpbnMgdGhlIFBDUiB2YWx1ZXMg
dG8gc2VhbCBhZ2FpbnN0LgogIHRwbTJfc3RhcnRhdXRoc2Vzc2lvbiAtUyBzZXNzaW9uLmRhdAog
IHRwbTJfcG9saWN5cGNyIC1TIHNlc3Npb24uZGF0IC1sIHNoYTI1Njo3LDExIC1mIHBjcnMuZGF0
IC1MIHBvbGljeS5kYXQKICB0cG0yX2ZsdXNoY29udGV4dCBzZXNzaW9uLmRhdAoKICAjIFNlYWwg
a2V5IGludG8gVFBNLgogIGNhdCBrZXkuZGF0IHwgdHBtMl9jcmVhdGUgLUMgcHJpbWFyeS5jdHgg
LXUga2V5LnB1YiAtciBrZXkucHJpdiAtTCBwb2xpY3kuZGF0IC1pLQogIHRwbTJfbG9hZCAtQyBw
cmltYXJ5LmN0eCAtdSBrZXkucHViIC1yIGtleS5wcml2IC1uIHNlYWxpbmcubmFtZSAtYyBzZWFs
aW5nLmN0eAogIHRwbTJfZXZpY3Rjb250cm9sIC1DIG8gLWMgc2VhbGluZy5jdHggMHg4MTAwMDAw
MAoKVGhlbiB0byB1bnNlYWwgdGhlIGtleSBpbiBncnViLCBhZGQgdGhpcyB0byBncnViLmNmZzoK
CiAgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLS1tb2RlPW52IC0tbnZpbmRleD0weDgxMDAwMDAw
IC0tcGNycz03LDExCiAgY3J5cHRvbW91bnQgLXUgPFVVSUQ+IC0tcHJvdGVjdG9yIHRwbTIKClNp
Z25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9yYWNsZS5jb20+ClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiAuLi4vY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVj
dG9yL21vZHVsZS5jICAgICAgfCAyMyArKysrKysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdl
ZCwgMTkgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCAwNmU4NWM2ZGQuLjE4ZDk1ZTA5
NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1
bGUuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5j
CkBAIC05NzMsMTEgKzk3MywyNiBAQCB0cG0yX3Byb3RlY3Rvcl9zcmtfcmVjb3ZlciAoY29uc3Qg
dHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsCiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci10
cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCB0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3Qg
KmN0eCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCi0JCQkgICBncnViX3VpbnQ4X3QgKiprZXkg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAotCQkJICAgZ3J1Yl9zaXplX3QgKmtleV9zaXplIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSkKK3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0
IHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCAqY3R4LAorCQkJICAgZ3J1Yl91aW50OF90ICoqa2V5
LCBncnViX3NpemVfdCAqa2V5X3NpemUpCiB7Ci0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9OT1RfSU1QTEVNRU5URURfWUVULCAiTlYgSW5kZXggbW9kZSBpcyBub3QgaW1wbGVtZW50ZWQg
eWV0Iik7CisgIFRQTV9IQU5ETEVfdCBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IHRwbTJfcHJvdGVjdG9yX3NpbXBsZV9wb2xpY3lfc2VxIChjdHgs
ICZwb2xpY3lfc2VxKTsKKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorICAgIGdvdG8gZXhp
dDsKKworICBlcnIgPSB0cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9zZXEsIHNlYWxlZF9o
YW5kbGUsIGtleSwga2V5X3NpemUpOworCisgZXhpdDoKKyAgZ3J1Yl90cG0yX2ZsdXNoY29udGV4
dCAoc2VhbGVkX2hhbmRsZSk7CisKKyAgZ3J1Yl90cG0ya2V5X2ZyZWVfcG9saWN5X3NlcSAocG9s
aWN5X3NlcSk7CisKKyAgcmV0dXJuIGVycjsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
