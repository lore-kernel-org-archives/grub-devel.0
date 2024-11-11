Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DE56D12D7F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:46:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP7D-0004DC-ME; Mon, 11 Nov 2024 02:45:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7B-0004D3-Sk
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:38 -0500
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7A-0006Yk-At
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:37 -0500
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-539f72c913aso7218919e87.1
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311134; x=1731915934; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=JZC6A/HI5hTXJy0VC5dG/dPXJTI0iGR04H7v1G737QpXQGBTUJYWPR8O+8jwjXYBt2
 lhi0edpMoPPcRLHgl6HQ3itz2WnCRTG3HcEZRxAkFXulpwgE/xwmC4ksWRJ8/UhfZfQT
 heqtdWEzQ71DuTdgGWvE/G7Tce1pLwL+HZPm4yvAU2Ot1YI+jZgjKkU3mvitXK2nx4jt
 Ad4qN0GQ5Laadm6seSBXpmvqocUHDXVIoHcQbxvr5BDfiH4XTI+wCKnBmsIo11q1tHja
 +J5Ewy6syfYixGdxGIRvhQcTw9IJLS2LVraNzleabg2OA3Lk2NvXMwqMkQPOrKT1zohK
 FSsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311134; x=1731915934;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JEz1DOiaWN8AGDo30bhSHuJ2tHReLj/d+5CagbZrTJU=;
 b=LPuw9lxXE52r7kDOvK2VrGtlbohgzZ69RYMSGN5396L/8DZDjh6YR6/k1Fhgwa/BB/
 WGQkfH547jdKpifi5XxRVtvLY93Z7LwDsK/8Syx3nGgfRwF8MQtYch2ChFlp3cUkmaWY
 v/GPxWZkYi4o/9ztGm9X4MbCCsyRvGlJpjL08Yw3DbKse57BqdXpXaJtJy/keOBwVamE
 RbDRbw3DGZ8KWbYpCNufKlCfQ/ZaDAPQf2Km3qPyfvk9sl6WtUFFPpvWBJPOVQE+TzM6
 tLAFHR/Vb4jFN3m+rhY30bWsy90KqjlOr8ppnUkADr9FTQ3qMXzSIMBVumRtcVHhZ7O0
 NZdA==
X-Gm-Message-State: AOJu0YxJMZIbuttvoetMgnGvtKJpYwfvGhUGZaXJS2QlXgIASBcpinBi
 vCtn+qD7YP3d5EubEVeQ+FvtN/H7hkzuaRMvP0KyHTo05RjM5P2n2qZeZbF63NJfkk7f1jRMyrU
 h
X-Google-Smtp-Source: AGHT+IGkFs+oF7odpT9zWrmuKj7mnBXtz7rsjp1ZZjjWO7iwClnm6qbdypIRiIscAUoxw7y9LDU9dQ==
X-Received: by 2002:a05:6512:220c:b0:539:f468:a51c with SMTP id
 2adb3069b0e04-53d862f8070mr4855992e87.52.1731311134066; 
 Sun, 10 Nov 2024 23:45:34 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e9a5e6b549sm8933487a91.0.2024.11.10.23.45.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:45:33 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 07/33] libtasn1: Use grub_divmod64() for division
Date: Mon, 11 Nov 2024 15:44:41 +0800
Message-ID: <20241111074508.32285-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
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
