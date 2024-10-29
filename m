Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3444AD3E2DF
	for <grub-devel@archiver.kernel.org>; Tue, 29 Oct 2024 07:58:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t5h6c-00062F-6d; Tue, 29 Oct 2024 03:57:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t5h6a-00061k-7h
 for grub-devel@gnu.org; Tue, 29 Oct 2024 03:57:32 -0400
Received: from mail-lf1-x144.google.com ([2a00:1450:4864:20::144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t5h6X-0002zA-Bx
 for grub-devel@gnu.org; Tue, 29 Oct 2024 03:57:30 -0400
Received: by mail-lf1-x144.google.com with SMTP id
 2adb3069b0e04-539eb97f26aso5237872e87.2
 for <grub-devel@gnu.org>; Tue, 29 Oct 2024 00:57:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730188641; x=1730793441; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=lLdqT4cHMPeCutTa0Yp64GDCaeCsGkoibq8DX4M+L34=;
 b=WPUr4VEMNnjizSOSP0B/4HCi2vI37F24pws5/mnvYFroZbh5muj0CnVRxIS6bML6vl
 +JlnMHxN51SFIbOZ1D4H7uYdeLjm+k4nd+rTUWKZVyVcpG/25UPEgntwihLdUAZYpnvf
 OJTFENakHymITf9ljB94nVJGdcA8u8q5l0a4KLUpF22t52tG0OcSinwmqGovgiTpEv88
 N0NC5FxvGBU8HZwJpGpN//LeJ8ezSMB9RSUdtpUmvWF3HnJnAK0wCBKfivL1tqkQXzXe
 bu0KOtiUAp+6IXbAugWtOOABtGFDE3vR7e6Peo1INnfYR8JKyCwvi2PndhmeKJ5NuwkR
 ISqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730188641; x=1730793441;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lLdqT4cHMPeCutTa0Yp64GDCaeCsGkoibq8DX4M+L34=;
 b=ZOQTHq5pnYNg8ihvObnfkAOa3AU/qqav6jvNqyBlogKN51F1f3V16ycvMhNQdNDQ2A
 RWk3it39gLODoBi+Yr275dQfcQXcigRDhwYcJpEOH87dlX9ZUnYUW9ig4pcQRyLX/VhU
 uTxMO2FABgiPMPVFbdAcEbLRBeaGwmwpRN26+hoVHXgU/yx6hBENae7DItQdKKbgRByq
 GGf+A65/hpLPH9LySQbD4lghtMc73G32S1rKFmTa+Y6I796H6slyIIXsnCwTpdbRPmms
 MXgye3Jdi9kHrKw6SlxlN/oHqvEZkaWXWwmVlrQDKmSADy0GWsOMZRA1gNpEvJgtnALx
 VKbA==
X-Gm-Message-State: AOJu0YyL9esEemtVGjQmh7sUThTcBOjginWYPFwLpcV6PNbwVhD9BqB9
 VHJJkribbRLtEHbyyz3PmQFwNzX/UWvbhpgyliaQZp/AFwmU4b6gL972rcSJlK7j0CRerxj6xZI
 Gzer6MA==
X-Google-Smtp-Source: AGHT+IHAvcS6Ho0OHFNeqPgIM+8dsEsCIDHcsLEicyupvgQDv7Mj4WY9Cv4zdLB20GKE/5iVHGO/Eg==
X-Received: by 2002:a05:6512:3e0d:b0:539:ebe5:2986 with SMTP id
 2adb3069b0e04-53b348b98a0mr4791590e87.12.1730188640889; 
 Tue, 29 Oct 2024 00:57:20 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9f72-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9f72:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e8e3555c8asm8741050a91.5.2024.10.29.00.57.20
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Oct 2024 00:57:20 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] kern/main: Fix cmdpath in root directory
Date: Tue, 29 Oct 2024 15:57:18 +0800
Message-ID: <20241029075718.377757-1-mchang@suse.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::144;
 envelope-from=mchang@suse.com; helo=mail-lf1-x144.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlICJjbWRwYXRoIiBlbnZpcm9ubWVudCB2YXJpYWJsZSBpcyBzZXQgYXQgc3RhcnR1cCB0byB0
aGUgbG9jYXRpb24KZnJvbSB3aGljaCB0aGUgZ3J1YiBpbWFnZSBpcyBsb2FkZWQuIEl0IGluY2x1
ZGVzIGEgZGV2aWNlIHBhcnQgYW5kLApvcHRpb25hbGx5LCBhbiBhYnNvbHV0ZSBkaXJlY3Rvcnkg
bmFtZSBpZiB0aGUgZ3J1YiBpbWFnZSBpcyBib290ZWQgYXMgYQpmaWxlIGluIGEgbG9jYWwgZmls
ZS1zeXN0ZW0gZGlyZWN0b3J5LCBvciBpbiBhIHJlbW90ZSBzZXJ2ZXIgZGlyZWN0b3J5LApsaWtl
IFRGVFAuCgpUaGlzIGVudGlyZSBwcm9jZXNzIHJlbGllcyBvbiBmaXJtd2FyZSB0byBwcm92aWRl
IHRoZSBjb3JyZWN0IGRldmljZQpwYXRoIG9mIHRoZSBib290ZWQgaW1hZ2UuCgpXZSBlbmNvdW50
ZXJlZCBhbiBpc3N1ZSB3aGVuIHRoZSBpbWFnZSBpcyBib290ZWQgZnJvbSB0aGUgcm9vdApkaXJl
Y3RvcnksIHdoZXJlIHRoZSBhYnNvbHV0ZSBkaXJlY3RvcnkgbmFtZSAiLyIgaXMgZGlzY2FyZGVk
LiBUaGlzCm1ha2VzIGl0IHVuY2xlYXIgd2hldGhlciB0aGUgcm9vdCBwYXRoIHdhcyBtaXNzaW5n
IGluIHRoZSBmaXJtd2FyZQpwcm92aWRlZCBkZXZpY2UgcGF0aCBvciBpZiBpdCBpcyBzaW1wbHkg
dGhlIHJvb3QgZGlyZWN0b3J5LiBUaGlzCmFtYmlndWl0eSBjYW4gY2F1c2UgY29uZnVzaW9uIGlu
IGN1c3RvbSBzY3JpcHRzLCBwb3RlbnRpYWxseSBjYXVzaW5nCnRoZW0gdG8gaW50ZXJwcmV0IGZp
cm13YXJlIGRhdGEgaW5jb3JyZWN0bHkgYW5kIHRyaWdnZXIgdW5pbnRlbmRlZApmYWxsYmFjayBt
ZWFzdXJlcy4KClRoaXMgcGF0Y2ggZml4ZXMgdGhlIHByb2JsZW0gYnkgcHJvcGVybHkgYXNzaWdu
aW5nIHRoZSAiZndwYXRoIiByZXR1cm5lZApieSAiZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRp
b24oKSIgdG8gImNtZHBhdGgiLiBUaGUgZml4IGlzIGJhc2VkIG9uCnRoZSBmYWN0IHRoYXQgZndw
YXRoIGlzIE5VTEwgaWYgdGhlIGZpcm13YXJlIGRpZG7igJl0IHByb3ZpZGUgYSBwYXRoIHBhcnQK
b3IgYW4gTlVMIGNoYXJhY3RlciwgIiIsIGlmIGl0IHJlcHJlc2VudHMgdGhlIHJvb3QgZGlyZWN0
b3J5LiBXaXRoIHRoaXMsCml0IGJlY29tZXMgcG9zc2libGUgdG8gY2xlYXJseSBkaXN0aW5ndWlz
aDoKCi0gY21kcGF0aD0oaGQwLDEpIC0gRWl0aGVyIHRoZSBpbWFnZSBpcyBib290ZWQgZnJvbSB0
aGUgZmlyc3QgKHJhdykKICBwYXJ0aXRpb24sIG9yIHRoZSBmaXJtd2FyZSBmYWlsZWQgdG8gcHJv
dmlkZSB0aGUgcGF0aCBwYXJ0LgotIGNtZHBhdGg9KGhkMCwxKS8gLSBUaGUgaW1hZ2UgaXMgYm9v
dGVkIGZyb20gdGhlIHJvb3QgZGlyZWN0b3J5IGluIHRoZQogIGZpcnN0IHBhcnRpdGlvbi4KCkFz
IGEgc2lkZSBub3RlLCB0aGUgZml4IGlzIHNpbWlsYXIgdG8gWzFdLCBidXQgd2l0aG91dCB0aGUg
cmVuYW1pbmcKcGFydC4KClsxXSBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1
Yi1kZXZlbC8yMDI0LTEwL21zZzAwMTU1Lmh0bWwKClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hh
bmcgPG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9tYWluLmMgfCA2ICsrKysr
LQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL21haW4uYyBiL2dydWItY29yZS9rZXJuL21haW4uYwppbmRl
eCBkMjk0OTRkNTQuLjY2NDUxNzNjMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5j
CisrKyBiL2dydWItY29yZS9rZXJuL21haW4uYwpAQCAtMTM2LDcgKzEzNiwxMSBAQCBncnViX3Nl
dF9wcmVmaXhfYW5kX3Jvb3QgKHZvaWQpCiAgICAgewogICAgICAgY2hhciAqY21kcGF0aDsKIAot
ICAgICAgY21kcGF0aCA9IGdydWJfeGFzcHJpbnRmICgiKCVzKSVzIiwgZndkZXZpY2UsIGZ3cGF0
aCA/IDogIiIpOworICAgICAgaWYgKGZ3cGF0aCAmJiAqZndwYXRoID09ICdcMCcpCisJY21kcGF0
aCA9IGdydWJfeGFzcHJpbnRmICgiKCVzKS8iLCBmd2RldmljZSk7CisgICAgICBlbHNlCisJY21k
cGF0aCA9IGdydWJfeGFzcHJpbnRmICgiKCVzKSVzIiwgZndkZXZpY2UsIGZ3cGF0aCA/IDogIiIp
OworCiAgICAgICBpZiAoY21kcGF0aCkKIAl7CiAJICBncnViX2Vudl9zZXQgKCJjbWRwYXRoIiwg
Y21kcGF0aCk7Ci0tIAoyLjQ3LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
