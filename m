Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09639C3065A
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6ph-0004zk-Ed; Fri, 28 Jun 2024 04:19:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pg-0004zB-8N
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:48 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pe-0000Gr-3t
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:47 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2ec1620a956so2877101fa.1
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562784; x=1720167584; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MNXj1/P634lEsZDhqasEicEmvR1C2KXyZh6Dy8B6nfU=;
 b=AQZcdLda+L75u8pYX93yPrMpisxnMTyfYEzjVy2gOOA7j+0utynw737Vh/DD33rcEC
 hkvGdB8K4eVAkHPEVpRfhbnz+kuqc1xZ/AaDSKyA35/CjmANMTgg3rz1X7FzRFTMLg4y
 GZrN0ojaLYp+JWnNSLjPc30H+T+AaLJo/QfQkVtOVBYI0EFOOtl497+RKYe37QOdT3qn
 UUW28B+U5JS2wVjz2G5Q1whXpBqWm6VXWtm6KRHOfBQn+G8K36eFMz90+cOXEsAAw2IM
 nsKFqVajADIbWuI1NoeaGIQZT1S2Ovb5aruhpFAbvL9lz2+aWqBMXASO0ZUhlC7oC3Ub
 6plg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562784; x=1720167584;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=MNXj1/P634lEsZDhqasEicEmvR1C2KXyZh6Dy8B6nfU=;
 b=dUp/eh0QkUa5qnR/jZsdVzf5vHa+/Gx7KpJD8JFz5SLStfojWkvsQn+sHbIgTQMHOq
 NVJ3nldOAaND2G+ayqtY7pUxEntE0R/ZUYPKGwVopZeUAdQdwh4L1FQN6JugnSPo6n/x
 gTaNQdpLdavBr7w7qL8V0Gp+9dmODJiYZs5vA8jDlUaparkTiCx4FhnCg1wZ1Tdhl8kb
 OVovaK6C9bLJb1Kp+hxQdNFcAdt80m7oQi8SRSxmFkUc73MQs1nfj22D943vx7zfAw7A
 6ys5qtbKO83+A2GbjbfGzBSNypQc8fLrHYo11CM6ye0PSRZtqKn968jPGUdX62Och+7o
 A7HQ==
X-Gm-Message-State: AOJu0YyQHSlHq8KxMZz4UyhdtFeEhSEk0tkJtKMTRfObRskhcRB8XwJj
 aP0oYIVHiNjbZTlv0xSYk/PpMvbz/6ufxO9CNUWOqJjhZe/eMzSnL9mNh8vGNtaIYceFuRRWCX6
 I
X-Google-Smtp-Source: AGHT+IGGlH69d/ZeGsophNWpYIVEdx2CMU0lgAd/9BGDldEmPk49O8pHqocnbgeKqjHEB1w5HDxgCA==
X-Received: by 2002:a2e:a16e:0:b0:2ec:500c:b2e1 with SMTP id
 38308e7fff4ca-2ec5b3199c0mr90209051fa.5.1719562784218; 
 Fri, 28 Jun 2024 01:19:44 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fac15b892bsm9555515ad.303.2024.06.28.01.19.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 11/25] libtasn1: Add the documentation
Date: Fri, 28 Jun 2024 16:18:54 +0800
Message-Id: <20240628081908.32502-12-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhpIGFuZCBhZGQgdGhlIHVwZ3Jh
ZGUgc3RlcHMuCkFsc28gYWRkIHRoZSBwYXRjaGVzIHRvIG1ha2UgbGlidGFzbjEgY29tcGF0aWJs
ZSB3aXRoIGdydWIgY29kZS4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PgpSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogZG9jcy9ncnViLWRldi50ZXhpIHwgMzUgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzNSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9j
cy9ncnViLWRldi50ZXhpIGIvZG9jcy9ncnViLWRldi50ZXhpCmluZGV4IDEyNzZjNTkzMC4uMGUx
MzY3OTBiIDEwMDY0NAotLS0gYS9kb2NzL2dydWItZGV2LnRleGkKKysrIGIvZG9jcy9ncnViLWRl
di50ZXhpCkBAIC01MDYsNiArNTA2LDcgQEAgdG8gdXBkYXRlIGl0LgogKiBHbnVsaWI6OgogKiBq
c21uOjoKICogbWluaWx6bzo6CisqIGxpYnRhc24xOjoKIEBlbmQgbWVudQogCiBAbm9kZSBHbnVs
aWIKQEAgLTU5Niw2ICs1OTcsNDAgQEAgY3AgbWluaWx6by0yLjEwLyouW2hjXSBncnViLWNvcmUv
bGliL21pbmlsem8KIHJtIC1yIG1pbmlsem8tMi4xMCoKIEBlbmQgZXhhbXBsZQogCitAbm9kZSBs
aWJ0YXNuMQorQHNlY3Rpb24gbGlidGFzbjEKKworbGlidGFzbjEgaXMgYSBsaWJyYXJ5IHByb3Zp
ZGluZyBBYnN0cmFjdCBTeW50YXggTm90YXRpb24gT25lIChBU04uMSwgYXMKK3NwZWNpZmllZCBi
eSB0aGUgWC42ODAgSVRVLVQgcmVjb21tZW5kYXRpb24pIHBhcnNpbmcgYW5kIHN0cnVjdHVyZXMg
bWFuYWdlbWVudCwKK2FuZCBEaXN0aW5ndWlzaGVkIEVuY29kaW5nIFJ1bGVzIChERVIsIGFzIHBl
ciBYLjY5MCkgZW5jb2RpbmcgYW5kIGRlY29kaW5nCitmdW5jdGlvbnMuCisKK1RvIHVwZ3JhZGUg
dG8gYSBuZXcgdmVyc2lvbiBvZiB0aGUgbGlidGFzbjEgbGlicmFyeSwgZG93bmxvYWQgdGhlIHJl
bGVhc2UKK3RhcmJhbGwgYW5kIGNvcHkgdGhlIGZpbGVzIGludG8gdGhlIHRhcmdldCBkaXJlY3Rv
cnk6CisKK0BleGFtcGxlCitjdXJsIC1MIC1PIGh0dHBzOi8vZnRwLmdudS5vcmcvZ251L2xpYnRh
c24xL2xpYnRhc24xLTQuMTkuMC50YXIuZ3oKK3RhciB4ZiBsaWJ0YXNuMS00LjE5LjAudGFyLmd6
CitybSAtcmYgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS8KK21rZGlyIC1wIGdydWItY29yZS9saWIv
bGlidGFzbjEvbGliLworbWtkaXIgLXAgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS90ZXN0cy8KK2Nw
IGxpYnRhc24xLTQuMTkuMC9AbGJyYWNlY2hhcnt9UkVBRE1FLm1kLENPUFlJTkdAcmJyYWNlY2hh
cnt9IGdydWItY29yZS9saWIvbGlidGFzbjEvCitjcCBsaWJ0YXNuMS00LjE5LjAvbGliL0BsYnJh
Y2VjaGFye31jb2RpbmcuYyxkZWNvZGluZy5jLGVsZW1lbnQuYyxlbGVtZW50LmgsZXJyb3JzLmMs
Z3N0ci5jLGdzdHIuaCxpbnQuaCxwYXJzZXJfYXV4LmMscGFyc2VyX2F1eC5oLHN0cnVjdHVyZS5j
LHN0cnVjdHVyZS5oQHJicmFjZWNoYXJ7fSBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi8KK2Nw
IGxpYnRhc24xLTQuMTkuMC9saWIvaW5jbHVkZXMvbGlidGFzbjEuaCBncnViLWNvcmUvbGliL2xp
YnRhc24xLworY3AgbGlidGFzbjEtNC4xOS4wL3Rlc3RzL0BsYnJhY2VjaGFye31DVkUtMjAxOC0x
MDAwNjU0LTFfYXNuMV90YWIuaCxDVkUtMjAxOC0xMDAwNjU0LTJfYXNuMV90YWIuaCxDVkUtMjAx
OC0xMDAwNjU0LmMsb2JqZWN0LWlkLWRlY29kaW5nLmMsb2JqZWN0LWlkLWVuY29kaW5nLmMsb2N0
ZXQtc3RyaW5nLmMscmVwcm9kdWNlcnMuYyxUZXN0X292ZXJmbG93LmMsVGVzdF9zaW1wbGUuYyxU
ZXN0X3N0cmluZ3MuY0ByYnJhY2VjaGFye30gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS90ZXN0cwor
cm0gLXJmIGxpYnRhc24xLTQuMTkuMCoKK0BlbmQgZXhhbXBsZQorCitBZnRlciB1cGdyYWRpbmcg
dGhlIGxpYnJhcnksIGl0IG1heSBiZSBuZWNlc3NhcnkgdG8gYXBwbHkgdGhlIHBhdGNoZXMgaW4K
K0BmaWxle2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy99IHRvIGFkanVzdCB0aGUgY29k
ZSB0byBiZSBjb21wYXRpYmxlIHdpdGgKK0dSVUIuIFRoZXNlIHBhdGNoZXMgd2VyZSBuZWVkZWQg
dG8gdXNlIHRoZSBjdXJyZW50IHZlcnNpb24gb2YgbGlidGFzbjEuIFRoZQorZXhpc3RpbmcgcGF0
Y2hlcyBtYXkgbm90IGFwcGx5IGNsZWFubHksIGFwcGx5IGF0IGFsbCwgb3IgZXZlbiBiZSBuZWVk
ZWQgZm9yIGEKK25ld2VyIHZlcnNpb24gb2YgdGhlIGxpYnJhcnksIGFuZCBvdGhlciBwYXRjaGVz
IG1heSBiZSBuZWVkZWQgZHVlIHRvIGNoYW5nZXMgaW4KK3RoZSBuZXdlciB2ZXJzaW9uLiBJZiBl
eGlzdGluZyBwYXRjaGVzIG5lZWQgdG8gYmUgcmVmcmVzaGVkIHRvIGFwcGx5IGNsZWFubHksCitw
bGVhc2UgaW5jbHVkZSB1cGRhdGVkIHBhdGNoZXMgYXMgcGFydCBvZiB0aGUgYSBwYXRjaCBzZXQg
c2VudCB0byB0aGUgbGlzdC4KK0lmIG5ldyBwYXRjaGVzIGFyZSBuZWVkZWQgb3IgZXhpc3Rpbmcg
cGF0Y2hlcyBhcmUgbm90IG5lZWRlZCwgYWxzbyBwbGVhc2Ugc2VuZAorYWRkaXRpb25zIG9yIHJl
bW92YWxzIGFzIHBhcnQgb2YgYW55IHBhdGNoIHNldCB1cGdyYWRpbmcgbGlidGFzbjEuCisKIEBu
b2RlIERlYnVnZ2luZwogQGNoYXB0ZXIgRGVidWdnaW5nCiAKLS0gCjIuMzUuMwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
