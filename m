Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8DA95CFA443
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:57:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9qJ-0001G4-RL; Thu, 20 Nov 2025 13:57:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qI-0001Bp-C2
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:18 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qG-0002s8-TS
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:18 -0500
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-8b220ddc189so138994885a.0
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763665035;
 x=1764269835; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cmVLeZwpWobBk5ipduO0I/StleDiitPlcBKwXXeqz0I=;
 b=mUFmhcquzku9QHw7l2R8YKWMSOjV8UOyIypzAYEC2joz7OMwxu09HL/dwTrZQP71CL
 AiZvByVnDbFqzyhirkNqAg1qGZ1C1hiUn26pHFVTBCnl+xjOsC43NCNNsaWI7yvNa6M+
 QrvsdLGpC+xmMUb4l3OOlUkQ47HCJFq6bIOJ5yowE07j6SBDuPe2KdlICE/6WXXGGTKz
 PgeyG73zzPh8C4oKFm9xnAUKQ1azCYuz3AiNIGAEIYzxOlCWeAijg8AmlWNYdX+H3JW0
 pUk2aN9PcBdIpXVU/ei87eCdcn5bP5mR8ywzYjueQj1wcBwhche7eYPN/ASkpXMiHeeB
 9/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763665035; x=1764269835;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=cmVLeZwpWobBk5ipduO0I/StleDiitPlcBKwXXeqz0I=;
 b=uB9ayvcyArSI2bKI3dnvyowf/lAXbHaMeEyyKQjcc+ZUVSBE2+shNO9d3jl58Cl464
 X9n+84bWN343hRNlHGItayCTZuDIsCMO/JILSQzzB09DDLlWgHC8ZpaMg292nZF8mGwW
 Am3+oqJDBKt+x7o5NuEF6WdtK+lglZZczz441aVeW74uI1B7ROk7KNZm/aQ+a5LAre+X
 qMQGIYyJ47Ld4WNBLBI8UEVj0yE/ZWPg5x+uqHMStIIvLvDKbw43V2V2F9HqbrXIlFMi
 1AcXIWaj+mg1RvaEazBaK5UBB2qkPj3g1zSdm63E9pYsiqhPkXIEeoS1zUqnJpO94fmq
 1c/w==
X-Gm-Message-State: AOJu0YymF8dgGpe2/Ylc7i2UcZv5cZ12D+oTCS6cSZ9Tx1IRuFms4CJ0
 br7lA4UnPz8hl5wqW1Z2Dg6e8wbgA71i8AjFw+we1gQZBXtW9RgrEsCqUye8MPXmJhw0f6pdvW0
 RSlo=
X-Gm-Gg: ASbGncudJ+rgzbNcTtAwZXUhsyTcu2butuBs+PPr9WxRZLTbpKkK76JJE6fUXVyAW/2
 OiwHwuxtrxiyFGtLB/pmIvqkEAat3QXRFxBzXxEMRmZ4d1SEK1Z9uGPdWwSzAVIozpJcImlyD2l
 B57TtA6PrKLE1TAnmGAzqTvNpmcDwdd2FIh+fsiKBzTLjqvVRYHRgVALWjT8vPp3OKr2/qJZt8u
 /9u8FA0C1VjJtT+PnJIYrqsb/NHGDQVriKwZmomYTif6idrRuC5BiKiMuBtJ/He+YugnjzPHn4G
 nPDWFI0x63aAHs8SAGIADT8GncAuQd0WN/d7hg/Dplgyi47KGBf3867yj1rU1L7lN8/8eRP6sY8
 paTOejp87GOV2zjd6z/QcSYVRXhHgA7D1eJTh/D31dcHsK4BQtOZY9MmzYXZaCgniFl+9ASyawB
 JSvwjusPrLLwyf3Ph2Umoz2tR2nQOH62pNbrfREiqEmG6aSA==
X-Google-Smtp-Source: AGHT+IFoVWjOa31MqwhQmJ1IQGbejbVs5ZY9EGBqlTllWJBH7se24lA0vgDPO9VA/3Mxps39Yb+P9g==
X-Received: by 2002:a05:620a:4488:b0:85c:bb2:ad9c with SMTP id
 af79cd13be357-8b327489755mr627067885a.53.1763665035636; 
 Thu, 20 Nov 2025 10:57:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3294336besm206009085a.19.2025.11.20.10.57.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:57:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 4/4] INSTALL: Fix a grammatical error
Date: Thu, 20 Nov 2025 12:56:48 -0600
Message-Id: <fe15bb1a05bfed3584b2081f08c69302d3041b58.1763664648.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763664648.git.development@efficientek.com>
References: <cover.1763664648.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWxzbywgYWRkIG1vcmUgZG9jdW1lbnRhdGlvbiBtZW50aW9uaW5nIHRoYXQgdGhlIHRlc3RzIHJl
cXVpcmUgYQoic3BlY2lhbGx5IGNyYWZ0ZWQgZW52aXJvbm1lbnQiIHRvIHJ1bi4gSnVzdCBydW5u
aW5nIGFzIHJvb3QgaXMgbm90CmVub3VnaC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogSU5TVEFMTCB8IDggKysrKy0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggMDU2ZTM2ZTA2ZGYzLi45ZDY3ZDQ3MTllZDEg
MTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAtMTQzLDggKzE0Myw4IEBAIFRo
ZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMi4gVHlwZSBg
Li9ib290c3RyYXAnLgogCi0gICAgIFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFw
KSB1c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRvZGV0ZWN0Ci0gICAgIGl0LCBidXQgaXQgY2Fu
IGJlIG92ZXJyaWRkZW4gYnkgc2V0dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgorICAgICBUaGUg
YXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkgdXNlcyBweXRob24uIEJ5IGRlZmF1bHQg
aXQgaXMKKyAgICAgYXV0b2RldGVjdGVkLCBidXQgaXQgY2FuIGJlIG92ZXJyaWRkZW4gYnkgc2V0
dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgogCiAgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBj
b25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lzdGVtLgogICAgICBJZiB5b3UncmUgdXNp
bmcgYGNzaCcgb24gYW4gb2xkIHZlcnNpb24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodApAQCAtMTU3
LDggKzE1Nyw4IEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6
CiAgIDQuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCiAKICAgNS4gT3B0aW9u
YWxseSwgdHlwZSBgbWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3
aXRoCi0gICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWly
ZSByb290IHByaXZpbGVnZXMgaW4KLSAgICAgb3JkZXIgdG8gcnVuLgorICAgICB0aGUgcGFja2Fn
ZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxlZ2VzIGFu
ZAorICAgICBhIHNwZWNpYWxseSBjcmFmdGVkIGVudmlyb25tZW50IGluIG9yZGVyIHRvIHJ1bi4K
IAogICA2LiBUeXBlIGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBh
bnkgZGF0YSBmaWxlcyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
