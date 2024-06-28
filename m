Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F4A4C2BBCA
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:20:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6pX-0004w9-RL; Fri, 28 Jun 2024 04:19:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pW-0004vQ-10
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:38 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pT-0000FN-VZ
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:37 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2ec1ac1aed2so3474741fa.3
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562774; x=1720167574; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/ToXF3Z8UiJRu/cXqkxMyz3jXsxXhLsrxmmnPgCB7Oc=;
 b=PgWkEmswX85VYkBBTdegiZLsc1ekEtyHFgIjj9YwV5kMivpiZRd9YANU9SiZ9DAZhk
 AR1MmAeQP7Nca/xlWAOLsh4CsNZB+FEERv4Q5IR9pxDRzaJ/g8OyQwPlZKmYWM0b+di+
 t7nCntm1Oslg3TcbAGlmPfRpKxyjT4a5dkLDY6cNMSbPYUHz8Nevka7VKMPnin67Lkmd
 +oBPn6rd8/B0aV0M8TkUFqSkrsT+ZnLXfrunczSwVoOiL76noisoLLVwMxz/u2hgyNxp
 yIf2WGV/vTFy6c4+oZde9Ux4dZ2XGBXFWhQk8qLZYjGoBZnkB4uWcSDYnGSowML7yB0O
 JXJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562774; x=1720167574;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/ToXF3Z8UiJRu/cXqkxMyz3jXsxXhLsrxmmnPgCB7Oc=;
 b=tXI57C1W4mZNwY7NEsW4cmGp+czKoijMcR7c+cU+37yXlzbNTVdiGJwf3HozKgqw4b
 uEKrbMRbLafH2ImRpF9YwjLYUOhkpfpvnfmlcyDAvZUOSKEBqbJJlPN2ZY1sY5pFoPy3
 SYEuWXgG6k2iNw6JQuJw21gzis8wTrdPUehiZtktAQVd+1SQJgKCYdqm4rTkKo86UDpq
 gtIl1GFr3Z6K5YPcRE6az0cqbDgFFAKWoymHVL8QR4x4Jpop5JKhDivq3OsakBQxFl4F
 /oQgN/7Zi4/r3uRsmdWZ0smE9lvsXrjr1j/UIYOqthVBpmUL3OkPRxg7YFq0RwdpPus7
 n5uA==
X-Gm-Message-State: AOJu0YyeyqcOvSKSG9nYsQgw864+2RUjSTEOXF/zSxurSRcDmtoX3WrH
 QJVgbNQGycfPGxGhws2ZB2Z8CP4blvoKww8IeOVIo3KREBFFGaIoSWdbBtyQrwB2XmsBGq4Dri4
 Z
X-Google-Smtp-Source: AGHT+IEeURw0HBNSVOYOlLloLalAETY3F0RqjJLHtFPDu1YUCJK8kNtlEFNyQTt5eV/XRhntZMRw5A==
X-Received: by 2002:a2e:ab0e:0:b0:2ee:4e67:85e0 with SMTP id
 38308e7fff4ca-2ee4e678700mr19660491fa.3.1719562773725; 
 Fri, 28 Jun 2024 01:19:33 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-72c69d3dfa7sm842910a12.11.2024.06.28.01.19.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 07/25] libtasn1: fix the potential buffer overrun
Date: Fri, 28 Jun 2024 16:18:50 +0800
Message-Id: <20240628081908.32502-8-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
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

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Ci0tLQogLi4uc24xLWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVu
LnBhdGNoIHwgMzUgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDM1IGluc2Vy
dGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNo
ZXMvMDAwNS1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaAoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA1LWxpYnRhc24x
LWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS1wYXRjaGVzLzAwMDUtbGlidGFzbjEtZml4LXRoZS1wb3RlbnRpYWwtYnVmZmVyLW92
ZXJydW4ucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi44Y2NhODZm
YWQKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAw
NS1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaApAQCAtMCww
ICsxLDM1IEBACitGcm9tIDM4Y2M1ZTMzY2Y4OWVkNWQzMTUyOTIzZmJlZGQ5ODY5YmY1NjZiYjUg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
K0RhdGU6IE1vbiwgOCBBcHIgMjAyNCAxNDo1NzoyMSArMDgwMAorU3ViamVjdDogW1BBVENIIDUv
Nl0gbGlidGFzbjE6IGZpeCB0aGUgcG90ZW50aWFsIGJ1ZmZlciBvdmVycnVuCisKK0luIF9hc24x
X3RhZ19kZXIoKSwgdGhlIGZpcnN0IHdoaWxlIGxvb3AgZm9yIHRoZSBsb25nIGZvcm0gbWF5IGVu
ZCB1cAord2l0aCBhICdrJyB2YWx1ZSB3aXRoICdBU04xX01BWF9UQUdfU0laRScgYW5kIGNhdXNl
IHRoZSBidWZmZXIgb3ZlcnJ1bgoraW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlzIGNvbW1p
dCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCithdm9pZCBwcm9kdWNpbmcgYSB0b28g
bGFyZ2UgJ2snLgorCitUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20gdGhl
IG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KKworbGlidGFzbjEgaXNzdWU6IGh0dHBzOi8vZ2l0bGFi
LmNvbS9nbnV0bHMvbGlidGFzbjEvLS9pc3N1ZXMvNDkKKworU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGli
L2NvZGluZy5jIHwgMiArLQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxl
dGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9j
b2RpbmcuYyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvY29kaW5nLmMKK2luZGV4
IDVkMDNiY2E5ZC4uMDQ1ODgyOWE1IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS1ncnViL2xpYi9jb2RpbmcuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9jb2RpbmcuYworQEAgLTE0Myw3ICsxNDMsNyBAQCBfYXNuMV90YWdfZGVyICh1bnNpZ25lZCBj
aGFyIGNsYXNzLCB1bnNpZ25lZCBpbnQgdGFnX3ZhbHVlLAorIAkgIHRlbXBbaysrXSA9IHRhZ192
YWx1ZSAmIDB4N0Y7CisgCSAgdGFnX3ZhbHVlID4+PSA3OworIAorLQkgIGlmIChrID4gQVNOMV9N
QVhfVEFHX1NJWkUgLSAxKQorKwkgIGlmIChrID49IEFTTjFfTUFYX1RBR19TSVpFIC0gMSkKKyAJ
ICAgIGJyZWFrOwkJLyogd2lsbCBub3QgZW5jb2RlIGxhcmdlciB0YWdzICovCisgCX0KKyAgICAg
ICAqYW5zX2xlbiA9IGsgKyAxOworLS0gCisyLjM1LjMKKwotLSAKMi4zNS4zCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
