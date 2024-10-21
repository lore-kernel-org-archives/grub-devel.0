Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5A93D0E6C1
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:08:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nS2-0004pg-VK; Mon, 21 Oct 2024 04:07:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nS1-0004pE-3i
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:41 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nRz-0001rx-H6
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:40 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2fb58980711so41542691fa.0
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:07:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498058; x=1730102858; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=L/whhJ8tGzyjiYDsHWmZCd8Nm121fjAdJvRZrM9gcZD09vXkaUWX3na3cVpaBN8U3T
 0g1GBfTPRRNDI8qkz2sygpyS7Xq6fOEVOoFSJe5nBVJN8g6gFTWNHjHpK4cg/6c6wfuV
 6CgToWZ2xOVnvrVbyuFoTJZZJRsX2NwB10+N6725QKfRkwLTpU7hbiCZQFVGvPMy4Hjo
 sjQStnnp00zn7xst5ntFRZQfc4usCfvJb9U8sCF1UsJ3FrF0smWVLN2cZpwm6sBFN5qa
 BZiVK3Z0czPlM1DCu6ix6m5mW3vg7Nr3Q2ZYIfak7E1Y4x8y/wuXDeRNGKVdJQj3nzJ0
 ogpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498058; x=1730102858;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=uOEWYh4WXLb9VEt2rLlAfiWbPA0v8MRrfRbmYA5dJoYiHNFCqhvOFpFgnI9luEHCbT
 5tzYo4q2kDgcbQS6h9Se2eY57LtdZEkc+ZjDpf3f+cggc+bR1BGWodK7+U6apzvAVtrg
 m70JqGKH4pfDlwTSaTB4Zfi+uTGBSkj9vOfHYFMtrX8/RH8TmQbwh1gE8YzHVVVcNUi4
 ulqIZlFPlP6wR58jX1Rcm37WoceS0mFL4HNun5lCancaHwxHXPd74ShtAUAoEuMCFOii
 7W4jQHP6WIaP9UUsUOoSasYw9XUd/+kWr57aErinaLpa066vO0RhR47ET/Nu1CvUXDPD
 0CVg==
X-Gm-Message-State: AOJu0YxgL7aQlo0aff6gfzIJMokyictjvWd2NdobMUF3tojSL/mZ5zsS
 Npk8f8vCS7zMZisIlD502yvDKmnitZgnUXOE/O9cc4NZkUZLbgWjXuLPYdLq4zjR2MB1Im1gSLw
 o
X-Google-Smtp-Source: AGHT+IGPODnOthpSr36L0XYfAJZrYr2go1PmKN1gItJtmJ02vP9UvNSxGnCltZBXVTQBWvbk+eJbfw==
X-Received: by 2002:a2e:a58a:0:b0:2fb:8774:4412 with SMTP id
 38308e7fff4ca-2fb87744ebamr35155851fa.24.1729498057567; 
 Mon, 21 Oct 2024 01:07:37 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e5ad366c85sm2947219a91.13.2024.10.21.01.07.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:07:37 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 06/33] libtasn1: adjust the header paths in libtasn1.h
Date: Mon, 21 Oct 2024 16:06:44 +0800
Message-ID: <20241021080712.14138-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=glin@suse.com; helo=mail-lj1-x232.google.com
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

U2luY2UgbGlidGFzbjEuaCBpcyB0aGUgaGVhZGVyIHRvIGJlIGluY2x1ZGVkIGJ5IHVzZXJzLCBp
bmNsdWRpbmcgdGhlCnN0YW5kYXJkIFBPU0lYIGhlYWRlcnMgaW4gbGlidGFzbjEuaCB3b3VsZCBm
b3JjZSB0aGUgdXNlciB0byBhZGQgdGhlCkNGTEFHUy9DUFBGTEFHUyBmb3IgdGhlIFBPU0lYIGhl
YWRlcnMuCgpUaGlzIGNvbW1pdCBhZGp1c3RzIHRoZSBoZWFkZXIgcGF0aHMgdG8gdXNlIHRoZSBn
cnViIGhlYWRlcnMgaW5zdGVhZCBvZgp0aGUgc3RhbmRhcmQgUE9TSVggaGVhZGVycywgc28gdGhh
dCB1c2VycyBvbmx5IG5lZWQgdG8gaW5jbHVkZQpsaWJ0YXNuMS5oIHRvIHVzZSBsaWJ0YXNuMSBm
dW5jdGlvbnMuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIC4uLmRqdXN0LXRoZS1oZWFk
ZXItcGF0aHMtaW4tbGlidGFzbjEuaC5wYXRjaCB8IDM5ICsrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtYWRqdXN0LXRoZS1oZWFkZXIt
cGF0aHMtaW4tbGlidGFzbjEuaC5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGli
dGFzbjEtcGF0Y2hlcy8wMDA0LWxpYnRhc24xLWFkanVzdC10aGUtaGVhZGVyLXBhdGhzLWluLWxp
YnRhc24xLmgucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwNC1saWJ0
YXNuMS1hZGp1c3QtdGhlLWhlYWRlci1wYXRocy1pbi1saWJ0YXNuMS5oLnBhdGNoCm5ldyBmaWxl
IG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uYTVkNWJlNDE3Ci0tLSAvZGV2L251bGwKKysr
IGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtYWRqdXN0LXRo
ZS1oZWFkZXItcGF0aHMtaW4tbGlidGFzbjEuaC5wYXRjaApAQCAtMCwwICsxLDM5IEBACitGcm9t
IDI0MDM2NDc0ZmFiNDI2OTE3NTA3ZmNhZGM4NWE4M2ZhMGIxY2VmM2IgTW9uIFNlcCAxNyAwMDow
MDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IFR1ZSwgMjUg
SnVuIDIwMjQgMTY6MzA6NDAgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAwNC8xM10gbGlidGFzbjE6
IGFkanVzdCB0aGUgaGVhZGVyIHBhdGhzIGluIGxpYnRhc24xLmgKKworU2luY2UgbGlidGFzbjEu
aCBpcyB0aGUgaGVhZGVyIHRvIGJlIGluY2x1ZGVkIGJ5IHVzZXJzLCBpbmNsdWRpbmcgdGhlCitz
dGFuZGFyZCBQT1NJWCBoZWFkZXJzIGluIGxpYnRhc24xLmggd291bGQgZm9yY2UgdGhlIHVzZXIg
dG8gYWRkIHRoZQorQ0ZMQUdTL0NQUEZMQUdTIGZvciB0aGUgUE9TSVggaGVhZGVycy4KKworVGhp
cyBjb21taXQgYWRqdXN0cyB0aGUgaGVhZGVyIHBhdGhzIHRvIHVzZSB0aGUgZ3J1YiBoZWFkZXJz
IGluc3RlYWQgb2YKK3RoZSBzdGFuZGFyZCBQT1NJWCBoZWFkZXJzLCBzbyB0aGF0IHVzZXJzIG9u
bHkgbmVlZCB0byBpbmNsdWRlCitsaWJ0YXNuMS5oIHRvIHVzZSBsaWJ0YXNuMSBmdW5jdGlvbnMu
CisKK1NpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgorU2lnbmVk
LW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGlidGFz
bjEtZ3J1Yi9saWJ0YXNuMS5oIHwgNSArKy0tLQorIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLWdydWIvbGlidGFzbjEuaCBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWJ0YXNu
MS5oCitpbmRleCAwNThhYjI3YjAuLjdkNjRiNmFiNyAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9s
aWIvbGlidGFzbjEtZ3J1Yi9saWJ0YXNuMS5oCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
LWdydWIvbGlidGFzbjEuaAorQEAgLTU0LDkgKzU0LDggQEAKKyAjICBkZWZpbmUgX19MSUJUQVNO
MV9QVVJFX18KKyAjIGVuZGlmCisgCistIyBpbmNsdWRlIDxzeXMvdHlwZXMuaD4KKy0jIGluY2x1
ZGUgPHRpbWUuaD4KKy0jIGluY2x1ZGUgPHN0ZGlvLmg+CQkvKiBmb3IgRklMRSogKi8KKysjIGlu
Y2x1ZGUgPGdydWIvdHlwZXMuaD4KKysjIGluY2x1ZGUgPGdydWIvdGltZS5oPgorIAorICMgaWZk
ZWYgX19jcGx1c3BsdXMKKyBleHRlcm4gIkMiCistLSAKKzIuNDMuMAorCi0tIAoyLjQzLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
