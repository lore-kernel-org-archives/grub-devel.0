Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7B4BCE7AF3
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:14:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0Z-0004oC-Gp; Fri, 06 Sep 2024 05:12:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0V-0004mi-FA
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:55 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0T-0002fD-8i
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:55 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-374c6187b6eso1059015f8f.0
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:11:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613912; x=1726218712; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=q6bGPPXZZjEwdMcH/+tH0WoaOt8kdDycJsMTAs1dLhg=;
 b=JHpIks39g8t8ol1R+8fMydQ0G6fdAGknxbkpddTlX0jCcG/uu4ZW5r7jOjxCV806ye
 VcffpTbWKCkN6YUQfLvLsAeUZ4UOyfP5Tssgv4smuziEvaXYgqa3iVPU3HHdhtD/Huzw
 PI9GZokOFegzOrPztCZXzAog2bysZeJT/e2TyBoMxaBvHWlnIdkm88SXBi4s4EirN9F9
 MXnAsihfbgtxJO1ITKxXFDq2bCAMvVOQXwLexAZZXA82oeJvH4ohDQNxqUBIMPlHQjc0
 mf5JjsSkWySY7Iti/h7UiSEjadPYluKJZF/zly4SEHfHBRQ1rN4cJRfohSiQh4U3I3Jb
 gIXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613912; x=1726218712;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=q6bGPPXZZjEwdMcH/+tH0WoaOt8kdDycJsMTAs1dLhg=;
 b=u48SUGbic/PKLbqT3udoFRsci/vsfimDJtt8v1bCehwU7oTkOTsKNWbGNubKnUsRnz
 +5sQnVzVHPlubpMOBmXxQEagmUklTe1PjHyaYvqTlUwhx2tjlSICnql+BJ6CEf4Ib8z7
 /SDMR88PMZOc0OnSzOuykP89PloSH7eG0k5VLVpZj/i5qdFIpVybtyftaPu2cm/4NywJ
 oYXBiTJ5Ru6SEWlYcNmm5pt6YZdgRKFBSZDKv6bic/BX4PZ0Ap0O9Buj7D0mBQnkcL/N
 ytVEMa3elT1ldUbBN00nor+ndd+gpVVLZQ+mA6yixUFu422CCEqmoqYNlr0bXtoE5WfP
 sjrg==
X-Gm-Message-State: AOJu0YxVuOhjSLZ7JFkw3NHOVZRkNhHAOxJaVRTYGpX2zElSc19PEno3
 iWwxW+Ub1Zr67IoFYCNWUf3Yi27+Poq39gMjLi7WXWu68UA4p/d+axpXIPNIsTTgksoVerd3eun
 yXzc=
X-Google-Smtp-Source: AGHT+IHS7bpjuvFJ1d985KEtGZjGZIhsONXkn8nvvh1lYHLWQZYtC/A5N86Hphyn3sAnnzEmqPXABA==
X-Received: by 2002:adf:fa43:0:b0:374:c9dd:2b15 with SMTP id
 ffacd0b85a97d-378895d6392mr1099531f8f.31.1725613911591; 
 Fri, 06 Sep 2024 02:11:51 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206aea73d15sm39603155ad.299.2024.09.06.02.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:11:51 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 07/33] libtasn1: Use grub_divmod64() for division
Date: Fri,  6 Sep 2024 17:10:59 +0800
Message-Id: <20240906091125.11570-8-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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
MDAwLi41Y2Q2NGJiNDUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
LXBhdGNoZXMvMDAwNS1saWJ0YXNuMS1Vc2UtZ3J1Yl9kaXZtb2Q2NC1mb3ItZGl2aXNpb24ucGF0
Y2gKQEAgLTAsMCArMSwzMSBAQAorRnJvbSBmNGQwODZjYzgyOTU0NGEzM2ZkNmZkNzA1NTM4Y2Q4
ZDgyMGQ2YzQwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+CitEYXRlOiBUdWUsIDI1IEp1biAyMDI0IDE2OjMyOjUwICswODAwCitTdWJqZWN0
OiBbUEFUQ0ggMDUvMTJdIGxpYnRhc24xOiBVc2UgZ3J1Yl9kaXZtb2Q2NCgpIGZvciBkaXZpc2lv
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
YXIpIHI7CisgICAgICAgY291bnQrKzsKKy0tIAorMi4zNS4zCisKLS0gCjIuMzUuMwoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
