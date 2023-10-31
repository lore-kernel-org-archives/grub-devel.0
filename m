Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAE2FC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:22:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuJk-0005qz-1x; Tue, 31 Oct 2023 15:22:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuJf-0005qf-HP
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:22:20 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuJe-0001wS-1h
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:22:19 -0400
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-6c0f14d6875so2506388b3a.1
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:22:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698780136; x=1699384936; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=yCs3ZJQisCGsYljE3r9K0jQL/CBTz+47mY5VD6/icII=;
 b=BwWGget0EzN96D/040nHAce5GCdRyKkVML8eijmeuToVJ4zmUhAwNnLi9V1xsJDLGe
 KOmtoOPFHDxTtBfpmwSVBFsrBFGdafEOfpHKAVtqORulR0nIfjgT6A6MlnbwLxMf368N
 TgItGhd1qrqNZDsiE6Ji0J9IOok9Dz4toCZ+o5alBnfOBf8742B4gpIuXZXwab1R9UXO
 /AEtaupp8l/Om4WWfnrMgVNzvVU6EKioyLEsVEzoQOzjq+EVxDwYNY7m9NHIKunuiL7a
 18Mbc8aT1miGcgJGAZBCZQ6hR8cQ4EyK0BpMTddPmoqhWr90c1YEFCqKEhVC2gyp+0Vd
 52/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698780136; x=1699384936;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yCs3ZJQisCGsYljE3r9K0jQL/CBTz+47mY5VD6/icII=;
 b=G/fSrxJwN95h+KzLj+WVjWUVUeDH82gRRcuGbctpo6NOmeNCHVmbS0rO6bYDN3mNW/
 soyH8BBZYnAz04l6awcoiHjFUlysaJuNyghg0WPBD3WidJn0ZfosB8vnUrupWVrNQFNW
 qj6+DtdbvRN6oFGMEUtscSnSCxa5GEFLSc8WxLsAEPcTAW+S2hW7grCdtTBv7WjKuiH+
 kl5wkhxxbBhRqRqXixs2DUBA9mn226DGlXrrC+JRq2B+rpVfF5tDWT0VolJaYECJoxBF
 +Nbvv3RdPFPhSTpx5S1+ABJgY+iR6+N4Zl1U7jAR8T2KrKGkbzCLcf1ZlhzVrV5BN+LZ
 Rs9g==
X-Gm-Message-State: AOJu0YxrIHrMOlPxL5IpbnXTr7ybY1QI+ImRlur5csc8PNFxfJFIIFWI
 R6wXh0GnkeC1ZfQgDMf1EBvRAABMxtlnvhKkWm+LUFUh/mPzGrMW
X-Google-Smtp-Source: AGHT+IHLmw47Zsn7PaiTelqXlRr1dBiN0VLywpvu+tU+PJwcWU6YSIwsO4usGDbYOwQMHTfSggMiVo/4gu4foO0sqoo=
X-Received: by 2002:a05:6a21:71c7:b0:181:261f:f346 with SMTP id
 ay7-20020a056a2171c700b00181261ff346mr1509182pzc.26.1698780136249; Tue, 31
 Oct 2023 12:22:16 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:22:04 +0100
Message-ID: <CAEaD8JN_xeKJ=1-c+jO6x-qy+V9HJ=FeBymo3ORH28QrixpUgg@mail.gmail.com>
Subject: [PATCH] types: Fix typo
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000092b6fe0609081200"
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000092b6fe0609081200
Content-Type: text/plain; charset="UTF-8"

Just a small grammar mistake.

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000092b6fe0609081200
Content-Type: text/x-patch; charset="US-ASCII"; name="0001-types-Fix-typo.patch"
Content-Disposition: attachment; filename="0001-types-Fix-typo.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_loeptkbn0>
X-Attachment-Id: f_loeptkbn0

RnJvbSBlNTk3ZTQ3NGI0YWMwNDIzZDQyOTAyNzA4ZDUzNjY3MGRiYTQ0YTFjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxOTowMiArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IHR5cGVzOiBGaXggdHlwbwoKSnVzdCBhIHNtYWxsIGdyYW1tYXIgbWlzdGFrZS4KClNpZ25lZC1v
ZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1
ZGUvZ3J1Yi90eXBlcy5oIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3R5cGVzLmggYi9pbmNsdWRl
L2dydWIvdHlwZXMuaAppbmRleCAwZDk2MDA2ZmUuLjQ1NTM2YTY2MSAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL3R5cGVzLmgKKysrIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKQEAgLTM0OSw3ICsz
NDksNyBAQCBzdGF0aWMgaW5saW5lIHZvaWQgZ3J1Yl9zZXRfdW5hbGlnbmVkNjQgKHZvaWQgKnB0
ciwgZ3J1Yl91aW50NjRfdCB2YWwpCiAvKgogICogVGhlIGdydWJfYWJzb2x1dGVfcG9pbnRlcigp
IG1hY3JvIGJvcnJvd3MgdGhlIGlkZWEgZnJvbSBMaW51eCBrZXJuZWwgb2YgdXNpbmcKICAqIFJF
TE9DX0hJREUoKSBtYWNybyB0byBzdG9wIEdDQyBmcm9tIGNoZWNraW5nIHRoZSByZXN1bHQgb2Yg
cG9pbnRlciBhcml0aG1ldGljCi0gKiBhbmQgYWxzbyBpdCdzIGNvbnZlcnNpb24gdG8gYmUgaW5z
aWRlIHRoZSBzeW1ib2wncyBib3VuZGFyeSBbMV0uIFRoZSBjaGVjaworICogYW5kIGFsc28gaXRz
IGNvbnZlcnNpb24gdG8gYmUgaW5zaWRlIHRoZSBzeW1ib2wncyBib3VuZGFyeSBbMV0uIFRoZSBj
aGVjawogICogaXMgc29tZXRpbWVzIGZhbHNlIHBvc2l0aXZlLCBlc3BlY2lhbGx5IGl0IGlzIGNv
bnRyb3ZlcnNpYWwgdG8gZW1pdCB0aGUgYXJyYXkKICAqIGJvdW5kcyBbLVdhcnJheS1ib3VuZHNd
IHdhcm5pbmcgb24gYWxsIGhhcmR3aXJlZCBsaXRlcmFsIHBvaW50ZXJzIHNpbmNlIEdDQwogICog
MTEvMTIgWzJdLiBVbmxlc3MgYSBnb29kIHNvbHV0aW9uIGNhbiBiZSBzZXR0bGVkLCBmb3IgdGhl
IHRpbWUgYmVpbmcgd2UKLS0gCjIuMzkuMgoK
--00000000000092b6fe0609081200
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000092b6fe0609081200--

