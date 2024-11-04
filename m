Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18DE9D111B6
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:34:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7raK-0006Yp-0O; Mon, 04 Nov 2024 02:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZp-0006LS-6b
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:42 -0500
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZn-0006X7-CM
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:40 -0500
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-539f2b95775so4108936e87.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705558; x=1731310358; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=W3a5xu1ebMzU/ti0jseaJb0aPUertRwQblRvtmAwiNWDA3Y4BBN2SpFbD9Ryl+lpJ/
 ZkiIa5IZ+WUUIEF/p8/bEahSBrmHfaOQ+kE5Lymgs3vTlO58fZA4tgb4tq9Wr4f+Yewh
 sVWhHfWhJ1gyFzuht72YbQ+H/KMx8oHpOiwZh/0VlE2bOmHPAogqFEOTKDiM/ghwNAYi
 ax1n6W641OHL6x87dU30I5etFf8vwfpB53eVqdK4Au7wzERilXiBwj0lv85pDIha0u06
 w9zQZ1MH9odaI4iaWCaK6dwTj7aAcqjvnzFv0wl7LgDkQpSUYmBKlcd2pk2fQiieZMz2
 VkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705558; x=1731310358;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=VEZ4KtnziZG+XUo87P4uy8/TlEv0BmR9DsnrQgDslSay1MxzIQcbuPOkEAsHzXO0BE
 rVHSRlRro+C9GZquy38lzJG0RibYWGV65hfRlgtlGlffghfRDXb+vyQGtaNlCtwVMr6S
 QeibKyd+UoGY4IzfTvXm1vwutl21WWLE3DUC9Ro9HuyfwwWKvZAGpwZF3sEE/ffMbR1q
 Uv5eYCxKYsOtzwnVjako9jh8we2GT6S9ZB2s6qCDacsDp70uA+fXEQCkg47Vl7FZsBN8
 qtrCaI7pKl/HS2rXYmjbo4VRTp+pFKTdnHfW73Ky4F0Gcv87XtOeDYuHgexbXi82vBXD
 asJg==
X-Gm-Message-State: AOJu0Yze32GaFJNbn7CcZOvZO15bJCwLZqW33AJbomNjcRy4KIvGqW/D
 1ZTNcxRkkf7zZkgC3zdqUMcuwrz30/BfNy7Kphp9dnjFM8kfv5HB/UZ+vgVvlTGwrbb9V4Aarjj
 d
X-Google-Smtp-Source: AGHT+IHDTGMaPhOImYmKr5/WqINWeqa7twb7nfvi1Fr4hET8ReSmG6FXwff/6pH75TusrV5yZwyWfA==
X-Received: by 2002:a05:6512:3043:b0:52c:9ae0:beed with SMTP id
 2adb3069b0e04-53d65e1688cmr7059397e87.52.1730705557588; 
 Sun, 03 Nov 2024 23:32:37 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-211057070c8sm55669235ad.67.2024.11.03.23.32.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:32:37 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 07/33] libtasn1: Use grub_divmod64() for division
Date: Mon,  4 Nov 2024 15:31:40 +0800
Message-ID: <20241104073208.8692-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=glin@suse.com; helo=mail-lf1-x12b.google.com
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
