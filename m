Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53046D6DDE0
	for <grub-devel@archiver.kernel.org>; Fri, 15 Nov 2024 07:38:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tBqrt-0000Ax-EY; Fri, 15 Nov 2024 02:35:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqrq-0000Aa-KS
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:35:46 -0500
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqrn-0008U1-Ed
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:35:45 -0500
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-539fb49c64aso2356462e87.0
 for <grub-devel@gnu.org>; Thu, 14 Nov 2024 23:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731656142; x=1732260942; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=emt6DKFwc2HsVL1t+h4HGWiZVLWE9N6i4jWTzFaFHwl8B9zK54QKOSJ67+LI1RVX9v
 IGDSErjFignQNNRcl9uwUrO1tbsH0SIawoypT7ZvcdryT3vDSEEZPA3825Z8J55ETe18
 1SpG0GKSpXeD7s7ZUIDKhm9IRo5uYpCpMIDCufO7aHPykIQh5Co028p1qUvvRn9zeDd3
 +yfmZZDTsCOyd4xlnBrri2FNercuD9KqZG0DClJ/UOCCDasrQjk0b2LhG6K/NWynoYiP
 alZgN2QQ+0faZZWybv+R+qUUFuWQckAeiXt9Lj31JKXq+jKbhyHB5CLaIJS9zacar3GP
 MJiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731656142; x=1732260942;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hGqyOmzrICAyXcDNJ70mGP3QpfX8S5n665u7QDTcxfg=;
 b=TlqnfWmBbPnr28GuhTtK/7Q6stTRcSSDkeyjArQSrL3xTBvjieA7d8oln3BirxAJw1
 VYiowIej0CwUVGfobh2DeMM8TzDdg+B+vTnbK2e30b8kkjx2mLAip77e6cUtKpVClQqW
 CzmPR7R5a8y7HsYp7w8MyLjTIUObmxFipzX1Hzuj8JDuUU943ps/JOVeLid2bWHddbBG
 B8+8fYcPG3XCom5wx6e00kl4bLAPZbpWrLZHM2ePiaXOMY3V+QlyZoQ1CZz9TE1hLaM3
 F1pvi9WRyzWc9IYyDn/oPj7n+ss5SASf/QFrtxIOdFbc+v6JsV5XpRnjtKei4uP/FxhW
 FSTw==
X-Gm-Message-State: AOJu0Yw7u2z2W0FmnfVZEdE6vED0oooQVVvSHNqpqH2HN4FsWNyU9vfi
 6y8pq7aNX2Ln/rHaenTQ+MPbv+bIerwjj8xjrQ2K2ADf7KKWFteR5qJuLqCwU3xD7bOzdPEPNEP
 A
X-Google-Smtp-Source: AGHT+IHezOXiQcOfMxI3poWButRGBzmBBbSvO0E/MdFicFXFEFU6DwXCcJSany19BB1r6N8F29G7sw==
X-Received: by 2002:ac2:4c48:0:b0:536:a7a4:c3d4 with SMTP id
 2adb3069b0e04-53dab3b176bmr1062906e87.39.1731656141071; 
 Thu, 14 Nov 2024 23:35:41 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7247720265bsm743701b3a.191.2024.11.14.23.35.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Nov 2024 23:35:40 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v23 06/33] libtasn1: adjust the header paths in libtasn1.h
Date: Fri, 15 Nov 2024 15:34:34 +0800
Message-ID: <20241115073506.2784-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241115073506.2784-1-glin@suse.com>
References: <20241115073506.2784-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=glin@suse.com; helo=mail-lf1-x133.google.com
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
