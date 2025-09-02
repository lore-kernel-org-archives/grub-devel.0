Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 06D40CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:20:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLI4-0001e2-3A; Tue, 02 Sep 2025 03:18:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLI2-0001dj-5A
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:50 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLI0-0005UD-10
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:49 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-45b84367affso25719205e9.3
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797526; x=1757402326; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=diONQGe498OTD2pV5lj2YboEFvRt31fCTSEV7+p7M6c=;
 b=HXpGtzBvz6pUeFgbY1Kz7SIT5SGc/GphkWCaMt5Fso1dtClwn6VDJJ++mjV9n1t6qX
 AX3qEmkMhQfrcM9d/wMDnszCRK/inkETUa9oQBfr2xEbHQ9d5rgudZSgmJnrNE5gpuxO
 HOF1Y/hMoNLKw+rdZmPxZV/dYUmyZDHGC1mdt7zqL7VNQ2vKsRlLZoTcfMMBw7lBMsa8
 f1Na1Le0F1Fc5a+AB/phZsH9T/FDavElCYnnWSsFbH29BCPHEyzhXZ0ULLn8EZa6B4J3
 Ey32UqH09q/PQ2tcO0qSN5cj+sbmvHBIyeJQdPS0pCB/OQTY+2HhKPVItr92CRRUxxl2
 55NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797526; x=1757402326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=diONQGe498OTD2pV5lj2YboEFvRt31fCTSEV7+p7M6c=;
 b=n5QSXtR2WjYnhtFdzfOYZHn34DgoTGC0rhKT3LK2HGwdRqL/BT6XDa54uo3+o2habs
 8dE+R2vnVELTTlVnQFaRo+x9Dl8uCBVeVA+Ile3lGxitk9XLNUL9huVuGHcMtQz9wyze
 Re1TSTtSDdQM1V9Gj5f1uI9nMNGRa5W8BqSB9CRUrSyz1s4qZ3MMj03OCtb7zi1tIJdx
 trfNQQs0+5N72eRzcVa0lOj/uuC4/CJZEeqv5IN25wzZJsd8V3ElBkEkDQShPHg/fr7Z
 8BPS8tzZDpe2732VxTANMomOZScNF0thfx1QgV1Dqzq53/zr2s2FNgUzeKVpyPT9VHRH
 XPHw==
X-Gm-Message-State: AOJu0YwtnWVwyUuGyEs9agIERfl7DbqZrD25O9s7ohoheU6aVdOHFaJn
 2jcMf/aC7e0HCDp6l79/gFmmgCjUi/HICCkkcEUH7RwB/Y85El9PLh98ng06lDAf9Bu+FJc3Ux8
 luDd5
X-Gm-Gg: ASbGncv4qcrAkd6rJknLo4Gu859oe+L9WH5rn40fdNwoRm7LXAjeqUj9NpfSCqiDEH0
 1emUJZ7ljiwnDtXasZs2B9rVIp9iwz8Z52TWEvn/P0082wGe6wLBE/E0A4/26eu7nx+BtAZWVMI
 L7Qj0lT/8AnNSDJaat//v5y2rTkEfdH58xq///Fv1h3INFRtr19J8jV1/N0ngRUsspTZWoZlIDv
 G+OeUScXP4p8ZFYaQMBseKwiFhMBGph4uWiczlQCn5dEyspdSumbcFUrUsrz4i4CoU7Ia2MYNHZ
 vuUSR88BoE5waBJZvl/PSxt6eI4fPPBYlKRqTKzmik7YeMPxkZ6eFmeFDgT00NOg1wEz91vNnhI
 uc+f3FMOYtBLdRfer32Ebyv6BqY4m5mtC+t1DYVx0VsFK4M4K9qB2mMsD/hy5n2c=
X-Google-Smtp-Source: AGHT+IFa+w8fv8TT0vxr7uSC9oDTGg/1Pve+9JZxXB0YKasCLX+6gnq0nW1C5fhNnM3I93fGmZ361w==
X-Received: by 2002:a05:6000:2c0f:b0:3d0:64c1:1a37 with SMTP id
 ffacd0b85a97d-3d1ded77810mr7758101f8f.51.1756797526216; 
 Tue, 02 Sep 2025 00:18:46 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b4f80181dacsm4635663a12.40.2025.09.02.00.18.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:45 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 13/13] kern/misc: Implement faster grub_memcpy() for
 aligned buffers
Date: Tue,  2 Sep 2025 15:18:05 +0800
Message-ID: <20250902071805.2584-14-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=glin@suse.com; helo=mail-wm1-x335.google.com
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBib3RoICJkZXN0IiBhbmQgInNyYyIgYXJlIGFsaWduZWQsIGNvcHlpbmcgdGhlIGRhdGEg
aW4gY2h1bmtzCih1bnNpZ25lZCBsb25nKSBpcyBtb3JlIGVmZmljaWVudCB0aGFuIGEgYnl0ZS1i
eS1ieXRlIGNvcHkuCgpBbHNvIHR3ZWFrICdfX2FlYWJpX21lbWNweSgpJywgJ19fYWVhYmlfbWVt
Y3B5NCgpJywgYW5kCidfX2FlYWJpX21lbWNweTgoKScsIHNpbmNlICdncnViX21lbWNweSgpJyBp
cyBub3QgaW5saW5lIGFueW1vcmUuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgIDggKysrKy0tLS0KIGdy
dWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgfCAzMCArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKIGluY2x1ZGUvZ3J1Yi9taXNjLmggICAgICAgICAgfCAgOCArLS0tLS0tLQogMyBmaWxl
cyBjaGFuZ2VkLCAzNSBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIGIvZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXIt
cnQuYwppbmRleCBlZGE2ODlhMGMuLjhmMzg2NWU5NSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tl
cm4vY29tcGlsZXItcnQuYworKysgYi9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCkBAIC0y
NCw3ICsyNCw3IEBACiB2b2lkICogR1JVQl9CVUlMVElOX0FUVFIKIG1lbWNweSAodm9pZCAqZGVz
dCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQogewotCXJldHVybiBncnViX21lbW1v
dmUgKGRlc3QsIHNyYywgbik7CisJcmV0dXJuIGdydWJfbWVtY3B5IChkZXN0LCBzcmMsIG4pOwog
fQogdm9pZCAqIEdSVUJfQlVJTFRJTl9BVFRSCiBtZW1tb3ZlICh2b2lkICpkZXN0LCBjb25zdCB2
b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCkBAIC0zNzIsMTEgKzM3MiwxMSBAQCBncnViX2ludDMy
X3QKIF9fYWVhYmlfaWRpdiAoZ3J1Yl9pbnQzMl90IGEsIGdydWJfaW50MzJfdCBiKQogICBfX2F0
dHJpYnV0ZV9fICgoYWxpYXMgKCJfX2RpdnNpMyIpKSk7CiB2b2lkICpfX2FlYWJpX21lbWNweSAo
dm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQotICBfX2F0dHJpYnV0
ZV9fICgoYWxpYXMgKCJncnViX21lbWNweSIpKSk7CisgIF9fYXR0cmlidXRlX18gKChhbGlhcyAo
Im1lbWNweSIpKSk7CiB2b2lkICpfX2FlYWJpX21lbWNweTQgKHZvaWQgKmRlc3QsIGNvbnN0IHZv
aWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKLSAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgiZ3J1Yl9t
ZW1jcHkiKSkpOworICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJtZW1jcHkiKSkpOwogdm9pZCAq
X19hZWFiaV9tZW1jcHk4ICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90
IG4pCi0gIF9fYXR0cmlidXRlX18gKChhbGlhcyAoImdydWJfbWVtY3B5IikpKTsKKyAgX19hdHRy
aWJ1dGVfXyAoKGFsaWFzICgibWVtY3B5IikpKTsKIHZvaWQgKl9fYWVhYmlfbWVtc2V0ICh2b2lk
ICpzLCBpbnQgYywgZ3J1Yl9zaXplX3QgbikKICAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgibWVt
c2V0IikpKTsKIApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3Jl
L2tlcm4vbWlzYy5jCmluZGV4IDJiNzkyMjM5My4uMDE2OTMyNTgzIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9taXNjLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCkBAIC05OSw2ICs5
OSwzNiBAQCBncnViX21lbW1vdmUgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9z
aXplX3QgbikKICAgcmV0dXJuIGRlc3Q7CiB9CiAKK3N0YXRpYyB2b2lkICoKK19fbWVtY3B5X2Fs
aWduZWQgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKK3sKKyAg
dW5zaWduZWQgbG9uZyAqZHcgPSAodW5zaWduZWQgbG9uZyAqKSBkZXN0OworICBjb25zdCB1bnNp
Z25lZCBsb25nICpzdyA9IChjb25zdCB1bnNpZ25lZCBsb25nICopIHNyYzsKKyAgZ3J1Yl91aW50
OF90ICpkOworICBjb25zdCBncnViX3VpbnQ4X3QgKnM7CisKKyAgZm9yICg7IG4gPj0gc2l6ZW9m
ICh1bnNpZ25lZCBsb25nKTsgbiAtPSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpKQorICAgICpkdysr
ID0gKnN3Kys7CisKKyAgZCA9IChncnViX3VpbnQ4X3QgKikgZHc7CisgIHMgPSAoY29uc3QgZ3J1
Yl91aW50OF90ICopIHN3OworICBmb3IgKDsgbiA+IDA7IG4tLSkKKyAgICAqZCsrID0gKnMrKzsK
KworICByZXR1cm4gZGVzdDsKK30KKwordm9pZCAqCitncnViX21lbWNweSAodm9pZCAqZGVzdCwg
Y29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQoreworICAvKiBDaGVjayBpZiAnZGVzdCcg
YW5kICdzcmMnIGFyZSBhbGlnbmVkICovCisgIGlmICgoKGdydWJfYWRkcl90KSBkZXN0ICYgKHNp
emVvZiAodW5zaWduZWQgbG9uZykgLSAxKSkgPT0gMCAmJgorICAgICAgKChncnViX2FkZHJfdCkg
c3JjICYgKHNpemVvZiAodW5zaWduZWQgbG9uZykgLSAxKSkgPT0gMCkKKyAgICByZXR1cm4gX19t
ZW1jcHlfYWxpZ25lZCAoZGVzdCwgc3JjLCBuKTsKKworICByZXR1cm4gZ3J1Yl9tZW1tb3ZlIChk
ZXN0LCBzcmMsIG4pOworfQorCiBjaGFyICoKIGdydWJfc3RyY3B5IChjaGFyICpkZXN0LCBjb25z
dCBjaGFyICpzcmMpCiB7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbWlzYy5oIGIvaW5jbHVk
ZS9ncnViL21pc2MuaAppbmRleCBlMDg3ZTdiM2UuLmI2YjE0Y2E1NSAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRlL2dydWIvbWlzYy5oCkBAIC0zOCw2ICszOCw3
IEBACiAjZGVmaW5lIGdydWJfZHByaW50Zihjb25kaXRpb24sIC4uLikgZ3J1Yl9yZWFsX2Rwcmlu
dGYoR1JVQl9GSUxFLCBfX0xJTkVfXywgY29uZGl0aW9uLCBfX1ZBX0FSR1NfXykKIAogdm9pZCAq
RVhQT1JUX0ZVTkMoZ3J1Yl9tZW1tb3ZlKSAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBn
cnViX3NpemVfdCBuKTsKK3ZvaWQgKkVYUE9SVF9GVU5DKGdydWJfbWVtY3B5KSAodm9pZCAqZGVz
dCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKTsKIGNoYXIgKkVYUE9SVF9GVU5DKGdy
dWJfc3RyY3B5KSAoY2hhciAqZGVzdCwgY29uc3QgY2hhciAqc3JjKTsKIAogc3RhdGljIGlubGlu
ZSBjaGFyICoKQEAgLTEwMywxMyArMTA0LDYgQEAgZ3J1Yl9zdHJsY3B5IChjaGFyICpkZXN0LCBj
b25zdCBjaGFyICpzcmMsIGdydWJfc2l6ZV90IHNpemUpCiAgIHJldHVybiByZXM7CiB9CiAKLS8q
IFhYWDogSWYgZ3J1Yl9tZW1tb3ZlIGlzIHRvbyBzbG93LCB3ZSBtdXN0IGltcGxlbWVudCBncnVi
X21lbWNweS4gICovCi1zdGF0aWMgaW5saW5lIHZvaWQgKgotZ3J1Yl9tZW1jcHkgKHZvaWQgKmRl
c3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKLXsKLSAgcmV0dXJuIGdydWJfbWVt
bW92ZSAoZGVzdCwgc3JjLCBuKTsKLX0KLQogI2lmIGRlZmluZWQoX194ODZfNjRfXykgJiYgIWRl
ZmluZWQgKEdSVUJfVVRJTCkKICNpZiBkZWZpbmVkIChfX01JTkdXMzJfXykgfHwgZGVmaW5lZCAo
X19DWUdXSU5fXykgfHwgZGVmaW5lZCAoX19NSU5HVzY0X18pCiAjZGVmaW5lIEdSVUJfQVNNX0FU
VFIgX19hdHRyaWJ1dGVfXyAoKHN5c3ZfYWJpKSkKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
