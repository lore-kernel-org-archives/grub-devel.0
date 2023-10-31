Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A498C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 18:28:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxtTC-0000Hx-Sh; Tue, 31 Oct 2023 14:28:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qxtTB-0000Eu-5U
 for grub-devel@gnu.org; Tue, 31 Oct 2023 14:28:05 -0400
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qxtT7-0000XK-Kw
 for grub-devel@gnu.org; Tue, 31 Oct 2023 14:28:03 -0400
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-41cd444d9d0so37437621cf.2
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 11:28:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698776879; x=1699381679; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=HAQzRp/jfbBG/w89iYGH8kJHZ6jUobu5xbc3h1ntFFQ=;
 b=ZJ1e4xh6kgXBZbCWXxo9SVamh64KutjZhjoGsJCAUJ2jvJnO/aBkwuOV2+kLfOnawi
 hsZQl3NqcaKtpiSAJAZVwW8lWmMNWR/G3Ya2v06b8y2LtGTkeVTsk8CaI4MhSeQH/w3U
 c8kWDQ4SfZX51LxEdD5l05ZpB8L/wcxfzgDupipmrqandhEmG8YmVSqynoVzgZs0yfIY
 Vzi8bT0twWbITom+aHTZoK4BdLOb9oV0yfeHLFHkFqdx79efCHPNy0zUDqEeItIub3Bw
 8hpW7B+t8P+ekLVyeuZa12UAH1ngLFAuyf7CEVA4tSf0fxYaf+NzRPjGZRiYKvM9qmH+
 3uQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698776879; x=1699381679;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=HAQzRp/jfbBG/w89iYGH8kJHZ6jUobu5xbc3h1ntFFQ=;
 b=lG25s867TpNuqEpmfbCRmGeps8tvOnoFQ2KUOon0YMeR97JG6tTy5hQ1M8cH+x3rdW
 WtCy83bthSQjxN1RyjbNXhyungv7ptInuCTyHu9XCIi5BxBvj5Fz3H/BQYajjbOkLYKC
 VBPHxNDsuDT/e8KYqrMWJOrZCGi66PRgJeIhJdpLnWsxi2bCQAkvyOAIvYEDpGTvnz9g
 2RoiqXzYrSPrg8K4udQkeFqpfRMGgNTaQ9Xq3PO+P4lA2LS5Ru1p3LRmbEiRu3ubFcgc
 6h2sg854SLoiEI1POm6iW5yYEsu64XRngGRj7vktXcDczgV+ayNjFCkgqZsDb+qeZCSn
 sMkQ==
X-Gm-Message-State: AOJu0YxgtcVueMCwkFsxXYY+kHJwllBVvTzbXmBlGVfUKh3+u0PTaJMk
 We9D9D6BBE2QG3TN42irLwELsyd+biM=
X-Google-Smtp-Source: AGHT+IFGXnHh96BSrxR+7Bf+298K25AQEYJ/sAr5q5C54uiRUgV9SlYAtb6Sub7MO4mFNAATSNBn8w==
X-Received: by 2002:ad4:5961:0:b0:66d:19b5:9a9 with SMTP id
 eq1-20020ad45961000000b0066d19b509a9mr13559879qvb.65.1698776879366; 
 Tue, 31 Oct 2023 11:27:59 -0700 (PDT)
Received: from pm2-ws13.praxislan02.com
 (207-172-141-204.s8906.c3-0.slvr-cbr1.lnh-slvr.md.cable.rcncustomer.com.
 [207.172.141.204]) by smtp.gmail.com with ESMTPSA id
 dw16-20020a0562140a1000b00655e2005350sm751987qvb.9.2023.10.31.11.27.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 31 Oct 2023 11:27:58 -0700 (PDT)
From: Jason Andryuk <jandryuk@gmail.com>
To: grub-devel@gnu.org
Cc: Jason Andryuk <jandryuk@gmail.com>
Subject: [PATCH v2] gzio: Avoid spurious failures
Date: Tue, 31 Oct 2023 14:27:52 -0400
Message-ID: <20231031182752.83117-1-jandryuk@gmail.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=jandryuk@gmail.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl9nemlvX3JlYWRfcmVhbCgpIHVzZXMgZ3J1Yl9lcnJubyB0byBpZGVudGlmeSBkZWNvbXBy
ZXNzaW9uIGZhaWx1cmVzCndoZW4gdGhlIGZ1bmN0aW9uIGNvbXBsZXRlcy4gIEl0cyBjYWxsZWVz
IGluIGd6aW8uYyBhcmUgdm9pZC1yZXR1cm5pbmcKZnVuY3Rpb25zIHRoYXQgc2V0IGdydWJfZXJy
bm8gb24gdGhlaXIgZXhpdCBwYXRocy4KCkEgRmVkb3JhIDM4IG1hY2hpbmUgd2FzIG9ic2VydmVk
IHRvIGZhaWwgYG11bHRpYm9vdDIgL3hlbi5nemAgd2l0aAoicHJlbWF0dXJlIGVuZCBvZiBmaWxl
Ii4gIHhlbi5neiB3YXMgd2VsbCBmb3JtZWQgYW5kIGNvdWxkIGJlCnN1Y2Nlc3NmdWxseSBndW56
aXAtZWQgaW4gTGludXguCgpUaGUgVFBNIGlzIGZsYWt5IGFuZCBwcm9kdWNlcyBlcnJvcnMgd2hl
biB0aGUgdmVyaWZpZXIgdHJpZXMgdG8gZXh0ZW5kClBDUnMgd2l0aCBtZWFzdXJlbWVudHMuICBM
b2dzIHNob3cgIlVua293biBUUE0gZXJyb3IiIGFuZCBncnViX2Vycm5vIGlzCnNldCB0byBHUlVC
X0VSUl9VTktOT1dOX0RFVklDRS4gIFRoaXMgcHJlLWV4aXN0aW5nIGdydWJfZXJybm8gY2F1c2Vz
IGFuCm90aGVyd2lzZSBzdWNjZXNzZnVsIGdydWJfZ3ppb19yZWFkX3JlYWwoKSBjYWxsIHRvIHJl
dHVybiBlcnJvci4KCkFkZCBhIGdydWJfZGVidWdfZXJybm8oKSBtYWNybyB0byBwcmludCBleGlz
dGluZyBncnViX2Vycm5vIG1lc3NhZ2VzIGF0CnRoZSBzdGFydCBvZiB0aGUgZnVuY3Rpb24sIGFu
ZCByZXNldCBncnViX2Vycm5vIHRvIGF2b2lkIHN1Y2ggZXJyb3JzLgoKU2lnbmVkLW9mZi1ieTog
SmFzb24gQW5kcnl1ayA8amFuZHJ5dWtAZ21haWwuY29tPgotLS0KdjI6CkFkZCBncnViX2RlYnVn
X2Vycm5vIGhlbHBlcgpTZXBhcmF0ZSBkZWJ1ZyBmcm9tIHJlc2V0LgotLS0KIGdydWItY29yZS9p
by9nemlvLmMgfCA0ICsrKysKIGluY2x1ZGUvZ3J1Yi9lcnIuaCAgfCA5ICsrKysrKysrKwogMiBm
aWxlcyBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2lv
L2d6aW8uYyBiL2dydWItY29yZS9pby9nemlvLmMKaW5kZXggY2E5MzU1NzUxLi44ODNkZjAwMTEg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9pby9nemlvLmMKKysrIGIvZ3J1Yi1jb3JlL2lvL2d6aW8u
YwpAQCAtMTI5NCw2ICsxMjk0LDEwIEBAIGdydWJfZ3ppb19yZWFkX3JlYWwgKGdydWJfZ3ppb190
IGd6aW8sIGdydWJfb2ZmX3Qgb2Zmc2V0LAogewogICBncnViX3NzaXplX3QgcmV0ID0gMDsKIAor
ICAvKiBBdm9pZCBzcHVyaW91cyBmYWlsdXJlcyBvbiBleGl0IHdoZW4gZ3J1Yl9lcnJubyBpcyBh
bHJlYWR5IHNldC4gKi8KKyAgZ3J1Yl9kZWJ1Z19lcnJubygpOworICBncnViX2Vycm5vID0gR1JV
Ql9FUlJfTk9ORTsKKwogICAvKiBEbyB3ZSByZXNldCBkZWNvbXByZXNzaW9uIHRvIHRoZSBiZWdp
bm5pbmcgb2YgdGhlIGZpbGU/ICAqLwogICBpZiAoZ3ppby0+c2F2ZWRfb2Zmc2V0ID4gb2Zmc2V0
ICsgV1NJWkUpCiAgICAgaW5pdGlhbGl6ZV90YWJsZXMgKGd6aW8pOwpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2Vyci5oIGIvaW5jbHVkZS9ncnViL2Vyci5oCmluZGV4IDFjMDcwMzRjZC4uZjY5
NDhlY2Y4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZXJyLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2Vyci5oCkBAIC05Niw0ICs5NiwxMyBAQCBleHRlcm4gaW50IEVYUE9SVF9WQVIoZ3J1Yl9lcnJf
cHJpbnRlZF9lcnJvcnMpOwogaW50IGdydWJfZXJyX3ByaW50ZiAoY29uc3QgY2hhciAqZm10LCAu
Li4pCiAgICAgIF9fYXR0cmlidXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDEsIDIpKSk7CiAK
KyNkZWZpbmUgZ3J1Yl9kZWJ1Z19lcnJubygpIFwKK2RvIHsgXAorICBpZiAoIGdydWJfZXJybm8g
IT0gR1JVQl9FUlJfTk9ORSApIFwKKyAgICB7IFwKKyAgICAgIGdydWJfZHByaW50ZiAoImVycm5v
IiwgIiVzOiBjbGVhcmluZyBwcmUtZXhpc2luZyBlcnJtc2cgJXNcbiIsIFwKKyAgICAgICAgICAg
ICAgICAgICAgX19mdW5jX18sIGdydWJfZXJybXNnKTsgXAorICAgIH0gXAorfSB3aGlsZSAoMCk7
CisKICNlbmRpZiAvKiAhIEdSVUJfRVJSX0hFQURFUiAqLwotLSAKMi40MS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
