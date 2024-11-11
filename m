Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22FADD12D7F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:47:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP7W-0004Fu-1a; Mon, 11 Nov 2024 02:45:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP78-0004Cl-9X
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:34 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP76-0006YM-OB
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:34 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-37d4ac91d97so4037933f8f.2
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311131; x=1731915931; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=GQGFZYB4hGf2ytHhBbE0Ds/YTIFpEJWm955bEmyWKTe6K/j31ImLCzwbG16Ep7BRvJ
 4qjhs4rdUNsrCbNuSktpxwM555gM8xUqS2247mIpzyBIzsF7+XLV2frTwJPzqMR2IRUH
 dEtQ9vhTndyFUIT+AbMkmUaYwegw+lqrYSVAuNil9lgTjdfxtGj6/WRjJFOXLRegFZtY
 poSuCq8douD1QJ1akueX+JaUjHrmyFkqs+UF0sXUoA4c3X4Brlw2khaUPYGdHmCEufxz
 +WeopDQX2zd2NTq1BfoDUo1pJY2d+Cm6qHhFKbQtKf6+K+meFRuHGQBPJ2/GU/U9TQSd
 hfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311131; x=1731915931;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=BXdIe6CnZ45Z2s8cQhsuv7Q5K+wxRaTACU1wAtOJl+TFeDWYQoqE052nAbeA5NSVR1
 X3CdZ+cdQ3mbI1Li1RvIuDI7Hkxi9leEiqU4xFpHvelszYrxoFdZUtouyoqQ6QGlcPZQ
 nv+//gdxBcjU0KWSDMY2tQ0urjlYRjGG4R5e82Sd7a/a/9HLDwDmBXy24EZItZsMaVLa
 DYvNy69lLXSkezUaYL6O1R/fdqXt586xABAo4rvBaKZYCUeiCPfDHKuUHlvXFnOhu6Oa
 Y5jKT0b/R5ZGujhslxj606cL2fefC5QgyCO6RHEo1xhQC2HBQsyUIxU/FGAqWkVtZbzY
 zXLw==
X-Gm-Message-State: AOJu0YxKZfqkNroCp8I55kJgDhbkbG5XaR9eIM/PaFKAARV9Hgc9qk+U
 U3Nm0YHPyf0h6VRq8GKBVyo8IoYr/aCAvcLNxc0XbA7ehS/waKTAxOuZhzNSsdyToX3FU2OhWLN
 z
X-Google-Smtp-Source: AGHT+IEYz04jGDzHcJeH8UNADjk1nlVvK0vFwKyWnh+cCKVFw082hsHDEsiP8RL4hsCHFrCcbgr3vA==
X-Received: by 2002:a5d:6da6:0:b0:37d:4b26:54ca with SMTP id
 ffacd0b85a97d-381f186bd00mr12600500f8f.14.1731311130839; 
 Sun, 10 Nov 2024 23:45:30 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72407a571eesm8340289b3a.178.2024.11.10.23.45.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:45:30 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 06/33] libtasn1: adjust the header paths in libtasn1.h
Date: Mon, 11 Nov 2024 15:44:40 +0800
Message-ID: <20241111074508.32285-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=glin@suse.com; helo=mail-wr1-x434.google.com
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
