Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21264CE7AF1
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0Y-0004nZ-2M; Fri, 06 Sep 2024 05:11:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0T-0004jP-1A
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:53 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0Q-0002eq-K0
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:52 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-375e5c12042so879595f8f.3
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:11:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613909; x=1726218709; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HVcTor7LZdbE2Vdu99HVDuwTZjBPGPQZTz1OFlxCkYk=;
 b=UlOSSYwo05NV7e639UuUnWP5auGxeIVYXV1zi0cwOVGUi7jlIF7MFtSjypWdetYbwj
 tRFmYzZ4z/7vUnXrH8Z++wALgHpmZ1NS8QX0o/APqMQ1GCk2vaP1BFRVmwqoMrmqCLP/
 IgXp+4YV3H2ZKhtxVXJXJBAsk7Y6BXMz0TmvSus5rFFnApnsSd0E0IsXNCxSlPSQ3AsZ
 Hb8L/WY3kEyj6MJKW5hmZ9osHOOpn3Khkh3OC3MWMuDIlhkEpPktc8URIUyjduteVIGv
 JVl7Plmtc+YUWEj87Rw8VN8iYHz4ulNYmjiIKUEH1pSvmv4rJfk/qML9p4nlhPyjHgO7
 R48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613909; x=1726218709;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HVcTor7LZdbE2Vdu99HVDuwTZjBPGPQZTz1OFlxCkYk=;
 b=AYAl4Fzc32TyLe14OhZc/wGKGbDFgQQp1QYdf3SqWQ0wWhEkIwOLFYxRLP8/0NPF3k
 RDbd3FKhqeRAqcXJKI+gggP2lopnqzbMeXNnOLf3Cl+dc/4NNdoR0lFNGAhvzGqZA9Q3
 ZWwQtpPHC7tYrfm0eYI//EsjkwXW9el5TqejLB76gK0H9VkZls8WOzhxUBmShfgNWAlx
 8pzwIBSyYXjtDXlbMYVJSIjnWD/sqHYZx/OEW4ocgK7eTRyqEUSEUaxcdeEmAufL4zbf
 DbTbNI1Yi2qgMnR7GukPO9oirLWwIcHgD5f61jkkcq1a7J87BkBjVUJcXuB5w/WGZfFq
 vwfg==
X-Gm-Message-State: AOJu0YzoZKdVCgUUeAy5iarx4dtS/ZtOBHVvFeyEaHSTSCYycwTycINf
 /zCh3jxlcZwsh2eIXN6iGg9z3d4XHe1MVhox+kOUgZBPRG5d93BSYwPA+rov/P+3MGcjtS4ffMX
 2e0I=
X-Google-Smtp-Source: AGHT+IEKxmiq0oAueVgd6P7I5zEngkC0xdlkMFh8qD152ncrRybxfe7+NV0zjbh+rc9T8DGvN7YFQw==
X-Received: by 2002:a5d:4086:0:b0:367:8a2f:a6dc with SMTP id
 ffacd0b85a97d-378896a5b77mr1019663f8f.44.1725613909084; 
 Fri, 06 Sep 2024 02:11:49 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7d4fbda7b67sm4439417a12.72.2024.09.06.02.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:11:48 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 06/33] libtasn1: adjust the header paths in libtasn1.h
Date: Fri,  6 Sep 2024 17:10:58 +0800
Message-Id: <20240906091125.11570-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogLi4uZGp1c3QtdGhl
LWhlYWRlci1wYXRocy1pbi1saWJ0YXNuMS5oLnBhdGNoIHwgMzggKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDM4IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwNC1saWJ0YXNuMS1hZGp1c3QtdGhlLWhl
YWRlci1wYXRocy1pbi1saWJ0YXNuMS5oLnBhdGNoCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xp
Yi9saWJ0YXNuMS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtYWRqdXN0LXRoZS1oZWFkZXItcGF0aHMt
aW4tbGlidGFzbjEuaC5wYXRjaCBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA0
LWxpYnRhc24xLWFkanVzdC10aGUtaGVhZGVyLXBhdGhzLWluLWxpYnRhc24xLmgucGF0Y2gKbmV3
IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi41OTIwMDdiOTcKLS0tIC9kZXYvbnVs
bAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwNC1saWJ0YXNuMS1hZGp1
c3QtdGhlLWhlYWRlci1wYXRocy1pbi1saWJ0YXNuMS5oLnBhdGNoCkBAIC0wLDAgKzEsMzggQEAK
K0Zyb20gM2VhMjM3NmRiOThlOTlhNDQ2MTQxMWZjNDc2ODUwZGUzMzgyMjk5OSBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorRGF0ZTogVHVl
LCAyNSBKdW4gMjAyNCAxNjozMDo0MCArMDgwMAorU3ViamVjdDogW1BBVENIIDA0LzEyXSBsaWJ0
YXNuMTogYWRqdXN0IHRoZSBoZWFkZXIgcGF0aHMgaW4gbGlidGFzbjEuaAorCitTaW5jZSBsaWJ0
YXNuMS5oIGlzIHRoZSBoZWFkZXIgdG8gYmUgaW5jbHVkZWQgYnkgdXNlcnMsIGluY2x1ZGluZyB0
aGUKK3N0YW5kYXJkIFBPU0lYIGhlYWRlcnMgaW4gbGlidGFzbjEuaCB3b3VsZCBmb3JjZSB0aGUg
dXNlciB0byBhZGQgdGhlCitDRkxBR1MvQ1BQRkxBR1MgZm9yIHRoZSBQT1NJWCBoZWFkZXJzLgor
CitUaGlzIGNvbW1pdCBhZGp1c3RzIHRoZSBoZWFkZXIgcGF0aHMgdG8gdXNlIHRoZSBncnViIGhl
YWRlcnMgaW5zdGVhZCBvZgordGhlIHN0YW5kYXJkIFBPU0lYIGhlYWRlcnMsIHNvIHRoYXQgdXNl
cnMgb25seSBuZWVkIHRvIGluY2x1ZGUKK2xpYnRhc24xLmggdG8gdXNlIGxpYnRhc24xIGZ1bmN0
aW9ucy4KKworU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CitT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9s
aWIvbGlidGFzbjEtZ3J1Yi9saWJ0YXNuMS5oIHwgNSArKy0tLQorIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYnRhc24xLWdydWIvbGlidGFzbjEuaCBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1
Yi9saWJ0YXNuMS5oCitpbmRleCAwNThhYjI3YjAuLjdkNjRiNmFiNyAxMDA2NDQKKy0tLSBhL2dy
dWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWJ0YXNuMS5oCisrKysgYi9ncnViLWNvcmUvbGli
L2xpYnRhc24xLWdydWIvbGlidGFzbjEuaAorQEAgLTU0LDkgKzU0LDggQEAKKyAjICBkZWZpbmUg
X19MSUJUQVNOMV9QVVJFX18KKyAjIGVuZGlmCisgCistIyBpbmNsdWRlIDxzeXMvdHlwZXMuaD4K
Ky0jIGluY2x1ZGUgPHRpbWUuaD4KKy0jIGluY2x1ZGUgPHN0ZGlvLmg+CQkvKiBmb3IgRklMRSog
Ki8KKysjIGluY2x1ZGUgPGdydWIvdHlwZXMuaD4KKysjIGluY2x1ZGUgPGdydWIvdGltZS5oPgor
IAorICMgaWZkZWYgX19jcGx1c3BsdXMKKyBleHRlcm4gIkMiCistLSAKKzIuMzUuMworCi0tIAoy
LjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
