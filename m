Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C82ECD6DDE0
	for <grub-devel@archiver.kernel.org>; Fri, 15 Nov 2024 07:36:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tBqrv-0000Bo-5F; Fri, 15 Nov 2024 02:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqrt-0000B2-Gq
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:35:49 -0500
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tBqrq-0008U7-C7
 for grub-devel@gnu.org; Fri, 15 Nov 2024 02:35:47 -0500
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-539f84907caso1550323e87.3
 for <grub-devel@gnu.org>; Thu, 14 Nov 2024 23:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731656144; x=1732260944; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=aFMdBcy/EqCgUBfR8Tfpj2vhv0hsw1s+znA/wCKiuOpC/7Eo8LdHEut/W1mLwsvQrq
 mXtBExYR9AVduZZwNUhLWziarahkfcvKoN4jchbDI2dDBEqevlKPMFr6WuS7b43TD5N/
 rtM8fg+KxuH3hR/S/aGcfiEeaCj3RdpIETlxAKVp8Kt1tGfjEH8FwxNwkvgI2OR2FOn6
 cclHAoNyyL9cxdI+wJaYlr3PG4/xy3eOK1xN2F7nhk33HobbdKL/mlJWFegiBJXLJ/zX
 xNmObz/LXtHnVvEBN4Y5qNtUv/cIHOeJULmZGo3gNO7AuPvL+HcJoIKd/3dODJPtOpvO
 r2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731656144; x=1732260944;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=dYsKUHYpi2u+FOIPs1J3dtLSI7WxMXjk7qFcdvGYv9SvYMM4S6oHF1tFuJYOrHhGKH
 ArFzmu/b/p03I6+vA1jEUXL44zuCQU/9is1Go8JPLXvJMRsVNTGP6yhQz0ans/xBJzNj
 1Uh8nLnx5CMwlDomzfAtcJorG1dlpomDe9bO+r0aq/I9Xi0AvOpItGDCbE7dOVfDe3IH
 P6gu51CR30XmrWagJB1a3aHxAdymOvvoMbSPCysJtByk2koUBsxp4GL9+QzwS7fliDux
 PW/DBW6AHHKjm0lUSWHfGARLGtQSzC8UEwhKpMNDmKzUgNeemihOnDg9KivRK/jzFbVT
 Fq9A==
X-Gm-Message-State: AOJu0Yw5f66JhQxyycF1ER5ck4auhkU/uNzJhXITZcIs1sURJoKHOQ5L
 S3sTJWIZH5I5JmH/GyuVkXQS4uc0/6KU8LgSxVCO2zW+KxyV3haYun9377T+YRvtYd42IGwh7C3
 /
X-Google-Smtp-Source: AGHT+IH2IM8zImNdfzxZAEKI3q3aM3cuNMd5clOk9q0z8lruWzS4x02GldC1OBwodRhjbRzyEjao7Q==
X-Received: by 2002:a05:6512:131b:b0:53c:74de:3cd2 with SMTP id
 2adb3069b0e04-53dab29d9d0mr633964e87.18.1731656144519; 
 Thu, 14 Nov 2024 23:35:44 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-724771e7cc7sm748738b3a.170.2024.11.14.23.35.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Nov 2024 23:35:44 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v23 07/33] libtasn1: Use grub_divmod64() for division
Date: Fri, 15 Nov 2024 15:34:35 +0800
Message-ID: <20241115073506.2784-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241115073506.2784-1-glin@suse.com>
References: <20241115073506.2784-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=glin@suse.com; helo=mail-lf1-x12f.google.com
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

UmVwbGFjZSBhIDY0LWJpdCBkaXZpc2lvbiB3aXRoIGEgY2FsbCB0byBncnViX2Rpdm1vZDY0KCks
IHByZXZlbnRpbmcKY3JlYXRpb24gb2YgX191ZGl2ZGkzKCkgY2FsbHMgb24gMzItYml0IHBsYXRm
b3Jtcy4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogLi4udGFzbjEtVXNlLWdydWJfZGl2
bW9kNjQtZm9yLWRpdmlzaW9uLnBhdGNoIHwgMzEgKysrKysrKysrKysrKysrKysrKwogMSBmaWxl
IGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUv
bGliL2xpYnRhc24xLXBhdGNoZXMvMDAwNS1saWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZtb2Q2NC1mb3It
ZGl2aXNpb24ucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNo
ZXMvMDAwNS1saWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZtb2Q2NC1mb3ItZGl2aXNpb24ucGF0Y2ggYi9n
cnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwNS1saWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZt
b2Q2NC1mb3ItZGl2aXNpb24ucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi4yMDFkZjEwZjcKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
LXBhdGNoZXMvMDAwNS1saWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZtb2Q2NC1mb3ItZGl2aXNpb24ucGF0
Y2gKQEAgLTAsMCArMSwzMSBAQAorRnJvbSA1ZWUzOWYwYmI4YjBiNzEzZjc2NmMwZmM4MzQzOWQ4
M2FjMmMwYmYyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+CitEYXRlOiBUdWUsIDI1IEp1biAyMDI0IDE2OjMyOjUwICswODAwCitTdWJqZWN0
OiBbUEFUQ0ggMDUvMTNdIGxpYnRhc24xOiBVc2UgZ3J1Yl9kaXZtb2Q2NCgpIGZvciBkaXZpc2lv
bgorCitSZXBsYWNlIGEgNjQtYml0IGRpdmlzaW9uIHdpdGggYSBjYWxsIHRvIGdydWJfZGl2bW9k
NjQoKSwgcHJldmVudGluZworY3JlYXRpb24gb2YgX191ZGl2ZGkzKCkgY2FsbHMgb24gMzItYml0
IHBsYXRmb3Jtcy4KKworU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5u
ZXQ+CitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK1Jldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgorLS0tCisgZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMS1ncnViL2xpYi9wYXJzZXJfYXV4LmMgfCAyICstCisgMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL2xpYnRhc24xLWdydWIvbGliL3BhcnNlcl9hdXguYyBiL2dydWItY29yZS9saWIvbGli
dGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5jCitpbmRleCBjMDViZDIzMzkuLmU0ZTRjMDU1NiAx
MDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5j
CisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL3BhcnNlcl9hdXguYworQEAg
LTYzMiw3ICs2MzIsNyBAQCBfYXNuMV9sdG9zdHIgKGludDY0X3QgdiwgY2hhciBzdHJbTFRPU1RS
X01BWF9TSVpFXSkKKyAgIGNvdW50ID0gMDsKKyAgIGRvCisgICAgIHsKKy0gICAgICBkID0gdmFs
IC8gMTA7CisrICAgICAgZCA9IGdydWJfZGl2bW9kNjQodmFsLCAxMCwgTlVMTCk7CisgICAgICAg
ciA9IHZhbCAtIGQgKiAxMDsKKyAgICAgICB0ZW1wW3N0YXJ0ICsgY291bnRdID0gJzAnICsgKGNo
YXIpIHI7CisgICAgICAgY291bnQrKzsKKy0tIAorMi40My4wCisKLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
