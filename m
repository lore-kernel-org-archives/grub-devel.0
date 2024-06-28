Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2102DC30659
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6pU-0004uu-Kh; Fri, 28 Jun 2024 04:19:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pR-0004uA-VC
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:34 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pO-0000Ec-LW
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:32 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2ec002caeb3so3630591fa.2
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562768; x=1720167568; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nRDMRsBb0TxCit2cyiUj4hxYdcK4nTi/F9VQeb3n8Eg=;
 b=N4GNAjPlW4Y0AvIuaBquX1xM57lY1lYiNhU9boCfGscJ3LMFXWrmF8+SnbbAdJfENQ
 k0fut5Cbq6UQuGXlmckoP39dxBKEgapbc+tYiERmmkodwNOMQasxNvhFiyE34HVdq5px
 PxUxI8CbXBc9mUtvxBdvQIaOxZqfuBXQWwXZsH+lRgTaNqKFw6aSKL1ahZfrOOcJO0PR
 +F9DheWFDzQHpEgh7TtTzOYigoYRpoIgxl2ccvqRkkKq/WZ4nG7f8aQkJ+/616D+sUYE
 HNFVJwUALtK842gns2JF1OtiseSEELzm+KAi0y5/y9ImHH8T76mh/7gvZbdcUXZEfssb
 YLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562768; x=1720167568;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=nRDMRsBb0TxCit2cyiUj4hxYdcK4nTi/F9VQeb3n8Eg=;
 b=SoyXsa2pf1sWEivmfqkJujVF5jM49atZDANwuAEInD7u2EGDQp+9tXTG0qDgsqqMgU
 yxr1tiq0qQnirGqq7dLbwqXYmrAbuBM0tTOc+QXnNfSQdwNFw7JN0hxUUHc9vByXRsmc
 KXgZcilk9q201BWLa+t0DKYWBFsF2s4CJ3Ty5w+4jDAY440DAx2XZrS1D+NR9hQaayZC
 TxIdMvhx78EJRUOSK/vA8rf0FF7JlRfiB4Tg0MbVxqHEOnkAYy8uVVkt2Fqb5d0zBkvv
 9EioKcefgVT92f4uUci2QuM7brDFDhDdXcw3tW+ahMCZR9AdxWuhJwpnT7oalcZgmh97
 jxqA==
X-Gm-Message-State: AOJu0YyLsUTxA3HHI7UNlBnvYcyGsLwRIyAoILsTLAphfwTomdQ7SuV4
 B0HvzNId1ASyXGWOoV9XKg2owF/HX2jqoLvYZ+ANtNhXdz+cOnWh//3hTd//7YOF/hqqoN6ofwg
 H
X-Google-Smtp-Source: AGHT+IHMiq+2bJ28XJ5Wq0MUoB4X8i2ZABiGkoQsys8e2FWmwOz52H0gJUk6QSmjZe+Vnf1wwpaCsg==
X-Received: by 2002:a2e:9cc8:0:b0:2ec:3fb8:6a91 with SMTP id
 38308e7fff4ca-2ec5797a562mr107903471fa.19.1719562768416; 
 Fri, 28 Jun 2024 01:19:28 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fac15966a6sm9622835ad.257.2024.06.28.01.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:27 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 05/25] libtasn1: adjust the header paths in libtasn1.h
Date: Fri, 28 Jun 2024 16:18:48 +0800
Message-Id: <20240628081908.32502-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=glin@suse.com; helo=mail-lj1-x22d.google.com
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

VXNlIHRoZSBncnViIGhlYWRlcnMgaW5zdGVhZCBvZiB0aGUgc3RhbmRhcmQgUE9TSVggaGVhZGVy
cy4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWduZWQt
b2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiAuLi5kanVzdC10aGUtaGVhZGVy
LXBhdGhzLWluLWxpYnRhc24xLmgucGF0Y2ggfCAzMiArKysrKysrKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgMzIgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29y
ZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRhc24xLWFkanVzdC10aGUtaGVhZGVyLXBh
dGhzLWluLWxpYnRhc24xLmgucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1hZGp1c3QtdGhlLWhlYWRlci1wYXRocy1pbi1saWJ0
YXNuMS5oLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDMtbGlidGFz
bjEtYWRqdXN0LXRoZS1oZWFkZXItcGF0aHMtaW4tbGlidGFzbjEuaC5wYXRjaApuZXcgZmlsZSBt
b2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmY4MzJhYjgzYgotLS0gL2Rldi9udWxsCisrKyBi
L2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRhc24xLWFkanVzdC10aGUt
aGVhZGVyLXBhdGhzLWluLWxpYnRhc24xLmgucGF0Y2gKQEAgLTAsMCArMSwzMiBAQAorRnJvbSBk
YTdhYzRkNmRmZjg4NzZmYzE4ZjAwNmRlM2M3MmRhM2M5MzgzM2Y1IE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBUdWUsIDI1IEp1
biAyMDI0IDE2OjMwOjQwICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMy82XSBsaWJ0YXNuMTogYWRq
dXN0IHRoZSBoZWFkZXIgcGF0aHMgaW4gbGlidGFzbjEuaAorCitVc2UgdGhlIGdydWIgaGVhZGVy
cyBpbnN0ZWFkIG9mIHRoZSBzdGFuZGFyZCBQT1NJWCBoZWFkZXJzLgorCitTaWduZWQtb2ZmLWJ5
OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgorLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYnRh
c24xLmggfCA1ICsrLS0tCisgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWJ0
YXNuMS5oIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYnRhc24xLmgKK2luZGV4IDA1
OGFiMjdiMC4uN2Q2NGI2YWI3IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1n
cnViL2xpYnRhc24xLmgKKysrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWJ0YXNu
MS5oCitAQCAtNTQsOSArNTQsOCBAQAorICMgIGRlZmluZSBfX0xJQlRBU04xX1BVUkVfXworICMg
ZW5kaWYKKyAKKy0jIGluY2x1ZGUgPHN5cy90eXBlcy5oPgorLSMgaW5jbHVkZSA8dGltZS5oPgor
LSMgaW5jbHVkZSA8c3RkaW8uaD4JCS8qIGZvciBGSUxFKiAqLworKyMgaW5jbHVkZSA8Z3J1Yi90
eXBlcy5oPgorKyMgaW5jbHVkZSA8Z3J1Yi90aW1lLmg+CisgCisgIyBpZmRlZiBfX2NwbHVzcGx1
cworIGV4dGVybiAiQyIKKy0tIAorMi4zNS4zCisKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
