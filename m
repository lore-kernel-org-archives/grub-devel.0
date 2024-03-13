Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 625CFC54E67
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:07:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQBp-0000PZ-0x; Wed, 13 Mar 2024 11:06:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBm-0000PF-Vu
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:43 -0400
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBk-0005Ey-VO
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:42 -0400
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-68f571be9ddso53970206d6.0
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342398; x=1710947198; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=7dNacejZJRMQu9t2c+pDCXl+dVVU+S1TMISMGfwPh5c=;
 b=BPlfr76J7cbbJXeDJYgnaZ50ALzyfQtBNk9YbCDnET0rSkiRhtDF0OIeGD3+5xniqe
 7vCJwWIDXWDgJsH30nV41yAwZkFfcOykpAkyJt2b5B5XHlvldJfeuHFDDi84Wo+saVZW
 ei8D2asjOgQ8ali/VmG+FaYh9q5ecYciFrq8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342398; x=1710947198;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=7dNacejZJRMQu9t2c+pDCXl+dVVU+S1TMISMGfwPh5c=;
 b=gNlyzng3l6x6ljjd1809PIx7Omy25wXku3RhH+SoGwiizTHLnU4QyeGSg98aTnBxI2
 koB1v+cw3lwWaA/xW6z6mplLLVtRB7DpX7suVAMYjxGmHA/3z3sdrWybqXfSHqKG/kad
 ql4avevq+mDWfGJuZV5S4HWvQE118fxZ/N9FrJnT5ik0/jy3XViKZemdcTVZ5k1rSiZW
 EX2iHO/qbOAbq1CTQgP7KC1x8+H2slKems2mkJcoANnK6InFXWonVPkKb1ad2/IO0APe
 CGzONxsiaPcV/TYUJ6H0yUA4wqBJ5GfsTisR93rbbh3WXoDegUD5J1nrOIrw0qULNsFI
 EQeg==
X-Gm-Message-State: AOJu0YxQ76FPP/S4Ar7+aNBYBTqkKu/cJBIXcgmTKJBvEuADUxkPmvXX
 trZPVrUiDny3gUHkY0EzLxEHiKc0kJ7ur1t1GvTDILsguX8ndrowKRBRnsfJ57O4OQVoYRXXGxt
 ZbTG4
X-Google-Smtp-Source: AGHT+IFhMt8DXtazFgVZd/4MjyU0qWHW0Ln8qk4yZbgM72DpJVggRE7M2YW+oFuMogX6QJsGiBk0wQ==
X-Received: by 2002:a0c:ee8a:0:b0:690:e65d:4b26 with SMTP id
 u10-20020a0cee8a000000b00690e65d4b26mr109507qvr.31.1710342397898; 
 Wed, 13 Mar 2024 08:06:37 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:37 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 0/7] GRUB: Supporting Secure Boot of xen.gz
Date: Wed, 13 Mar 2024 15:07:41 +0000
Message-ID: <20240313150748.791236-1-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qv1-xf36.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgaW1wbGVtZW50cyBzdXBwb3J0IGZvciBsb2FkaW5nIGFuZCB2ZXJp
ZnlpbmcgYSBzaWduZWQKeGVuLmd6IGJpbmFyeS4gVGhpcyB3b3VsZCBhbGxvdyB0aGUgc2FtZSB4
ZW4uZ3ogYmluYXJ5IHRvIGJlIHVzZWQgZm9yCkJJT1MgYm9vdCwgVUVGSSBib290LCBhbmQgVUVG
SSBib290IHdpdGggU2VjdXJlIEJvb3QgdmVyaWZpY2F0aW9uLgpUaGVyZSBpcyBhbiBhY2NvbXBh
bnlpbmcgWGVuIHBhdGNoIHNlcmllcy4KClRoZSBmaXJzdCB0d28gcGF0Y2hlcyB1cGRhdGUgdGhl
IG11bHRpYm9vdDIgc3BlY2lmaWNhdGlvbiB3aXRoIHRoZQpuZWNlc3NhcnkgY2hhbmdlcy4KClBh
dGNoZXMgMyB0aHJvdWdoIDUgaW1wbGVtZW50IHRoZSBzcGVjIGNoYW5nZXMuClBhdGNoZXMgNiBh
bmQgNyBhcmUgYSBjb3VwbGUgb2Ygc21hbGwgY2hhbmdlcyB0byBhbGxvdyB0aGUgU2VjdXJlIEJv
b3QKdmVyaWZpY2F0aW9uIHRvIGhhcHBlbi4KClJvc3MKCkRpZmYgc3RhdCBmb3IgMDAwMSBhbmQg
MDAwMiAodG8gYmUgYXBwbGllZCB0byAgdGhlICJtdWx0aWJvb3QyIiBicmFuY2gpClJvc3MgTGFn
ZXJ3YWxsICgyKToKICBtdWx0aWJvb3QyOiBBZGQgbG9hZCB0eXBlIGhlYWRlciBhbmQgc3VwcG9y
dCBmb3IgdGhlIFBFIGJpbmFyeSB0eXBlCiAgbXVsdGlib290MjogQWxsb3cgNjQtYml0IGVudHJ5
IHRhZ3MKCiBkb2MvbXVsdGlib290LnRleGkgfCA3MSArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLS0tLS0tLS0tLS0tCiBkb2MvbXVsdGlib290Mi5oICAgfCAxOSArKysrKysrKysr
KystCiAyIGZpbGVzIGNoYW5nZWQsIDcxIGluc2VydGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQoK
RGlmZiBzdGF0IGZvciAwMDAzIHRvIDAwMDcgKHRvIGJlIGFwcGxpZWQgdG8gdGhlICJtYXN0ZXIi
IGJyYW5jaCkKUm9zcyBMYWdlcndhbGwgKDUpOgogIG11bHRpYm9vdDI6IEFkZCBzdXBwb3J0IGZv
ciB0aGUgbG9hZCB0eXBlIGhlYWRlciB0YWcKICBtdWx0aWJvb3QyOiBBZGQgUEUgbG9hZCBzdXBw
b3J0CiAgbXVsdGlib290MjogQWRkIHN1cHBvcnQgZm9yIDY0LWJpdCBlbnRyeSBhZGRyZXNzZXMK
ICBlZmk6IEFsbG93IGxvYWRpbmcgbXVsdGlib290IG1vZHVsZXMgd2l0aG91dCB2ZXJpZmljYXRp
b24KICB2ZXJpZmllcnM6IFZlcmlmeSBhZnRlciBkZWNvbXByZXNzaW9uCgogZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmICAgICAgIHwgICAxICsKIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAg
ICAgICAgICB8ICAgMSArCiBncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdF9tYmkyLmMgfCAgNjYg
KystCiBncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdF9wZS5jICAgfCA2OTQgKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvZWZpL3BlMzIuaCAgICAgICAgICAgfCAg
NjQgKysrCiBpbmNsdWRlL2dydWIvZmlsZS5oICAgICAgICAgICAgICAgfCAgIDIgKy0KIGluY2x1
ZGUvZ3J1Yi9tdWx0aWJvb3QyLmggICAgICAgICB8ICAgNCArCiBpbmNsdWRlL211bHRpYm9vdDIu
aCAgICAgICAgICAgICAgfCAgMTkgKy0KIDggZmlsZXMgY2hhbmdlZCwgODQ0IGluc2VydGlvbnMo
KyksIDcgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xvYWRlci9t
dWx0aWJvb3RfcGUuYwoKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
