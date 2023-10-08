Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84B74E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:23:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUgX-0002r9-E8; Sun, 08 Oct 2023 10:23:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUgV-0002qH-63
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:23:07 -0400
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUgR-0006FC-4J
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:23:06 -0400
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-57ba5f05395so2312251eaf.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:23:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696774981; x=1697379781; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=+qumOoqxBdItNeZwWOXrDFIlq0W2jKYrIuOpMi6ISSQ=;
 b=WgBgOJTrq0oiv1KrGeWRQLAYN2se89i72gr8OHiRWrWqkCv4Hc5Rl7d08QVtmfpMX0
 a/NdIPGlmS5R6L1x2E2n45QZAmQWviaOIdXc+vW6FxWLQAGgAi46EPgVbh6JqJRfMTWQ
 QLH/tKvoHXHOO2PQYONUxLbBfAvIcLZm37XAjzRbpYHeyjQyu1qubTQkKcNrC7nAOEKd
 o1zUAOkWpaCC+jdWfrF7+mNloueX5v15iHtgax80iAaluMGxZxgE9GF2kwGcovfAxVdJ
 LEoNfKrMTZiX10Y0ixMG68x1imy/4GTL+Slydol/1zLnMrvyUTT/izJRiajgx3fQwYP7
 2Pgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696774981; x=1697379781;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+qumOoqxBdItNeZwWOXrDFIlq0W2jKYrIuOpMi6ISSQ=;
 b=ttP7yo/Wp6kHbhy79NLiDQAtGOYOrTxSSjjIKLBAdWo7L/SaetjHF6XhXR9xXv8KH9
 lSNklhHI45hCcvHpCg95icnrnT319hmj8PMef9+oyR/1Fvru5aE6Qqtcza00+1vLhYr1
 9IvrAbBA/xK7BswOQ3Zqu2aYDgCHZA+ct2mF88CH6wOJtO8PuP69vTSPbSjEQOXDf9Et
 7IB+GG1q8jQPy44HyAMsmoJbBuCLMUFONNx5HZ/Rgi3EXy7+W3/70/la9xPd/wPD1whr
 5r45kxWoViO7GeY2lePDmPjsWNC4l08MvZzkgIIYcPUmroRylMgjcdschF437frt5a6y
 FGzQ==
X-Gm-Message-State: AOJu0Ywadb64FeCep0lUA6wDn+pnPyr2ZXE8OT59SG8hzJqQ6yHCJwtM
 9or+rxP7oI4sFirGJ54pURL5A5buCYyadd16X6lKvr0vrW0r5A==
X-Google-Smtp-Source: AGHT+IFEeZ8l+PCKQ+LaeVX5UUAVBSMyp7S3858UZ7cHWCrQuarbUJpsMTPpEZ2ifXKHQ03XJdDOBVjM8ZGzq05oxXo=
X-Received: by 2002:a05:6358:4298:b0:143:8af4:229e with SMTP id
 s24-20020a056358429800b001438af4229emr15329162rwc.9.1696774981354; Sun, 08
 Oct 2023 07:23:01 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:22:49 +0200
Message-ID: <CAEaD8JMmOuVBABuxp86DBJtXzhYUL4BHAWGk0-ZXTNwD2qEWtw@mail.gmail.com>
Subject: [PATCH 1/1] types: Fix typo
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000007fa9806073536d6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2c;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc2c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000007fa9806073536d6
Content-Type: multipart/alternative; boundary="00000000000007fa9606073536d4"

--00000000000007fa9606073536d4
Content-Type: text/plain; charset="UTF-8"



--00000000000007fa9606073536d4
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--00000000000007fa9606073536d4--

--00000000000007fa9806073536d6
Content-Type: text/x-diff; charset="US-ASCII"; name="0001-types-Fix-typo.patch"
Content-Disposition: attachment; filename="0001-types-Fix-typo.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0fab35a0e198e0161>
X-Attachment-Id: 18b0fab35a0e198e0161

RnJvbSA4ZDA4M2JjMTJmNzEyOTYxNmM5Y2Y3M2M4YTFlOTdkMDU4MTAzMjJkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxOTowMiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MS8xXSB0eXBlczogRml4IHR5cG8KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28g
PHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi90eXBlcy5oIHwgMiArLQogMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL3R5cGVzLmggYi9pbmNsdWRlL2dydWIvdHlwZXMuaAppbmRleCBjZTdmYTg5
OGYuLjRkZWIzYmI2NCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3R5cGVzLmgKKysrIGIvaW5j
bHVkZS9ncnViL3R5cGVzLmgKQEAgLTM0OSw3ICszNDksNyBAQCBzdGF0aWMgaW5saW5lIHZvaWQg
Z3J1Yl9zZXRfdW5hbGlnbmVkNjQgKHZvaWQgKnB0ciwgZ3J1Yl91aW50NjRfdCB2YWwpCiAvKgog
ICogVGhlIGdydWJfYWJzb2x1dGVfcG9pbnRlcigpIG1hY3JvIGJvcnJvd3MgdGhlIGlkZWEgZnJv
bSBMaW51eCBrZXJuZWwgb2YgdXNpbmcKICAqIFJFTE9DX0hJREUoKSBtYWNybyB0byBzdG9wIEdD
QyBmcm9tIGNoZWNraW5nIHRoZSByZXN1bHQgb2YgcG9pbnRlciBhcml0aG1ldGljCi0gKiBhbmQg
YWxzbyBpdCdzIGNvbnZlcnNpb24gdG8gYmUgaW5zaWRlIHRoZSBzeW1ib2wncyBib3VuZGFyeSBb
MV0uIFRoZSBjaGVjaworICogYW5kIGFsc28gaXRzIGNvbnZlcnNpb24gdG8gYmUgaW5zaWRlIHRo
ZSBzeW1ib2wncyBib3VuZGFyeSBbMV0uIFRoZSBjaGVjawogICogaXMgc29tZXRpbWVzIGZhbHNl
IHBvc2l0aXZlLCBlc3BlY2lhbGx5IGl0IGlzIGNvbnRyb3ZlcnNpYWwgdG8gZW1pdCB0aGUgYXJy
YXkKICAqIGJvdW5kcyBbLVdhcnJheS1ib3VuZHNdIHdhcm5pbmcgb24gYWxsIGhhcmR3aXJlZCBs
aXRlcmFsIHBvaW50ZXJzIHNpbmNlIEdDQwogICogMTEvMTIgWzJdLiBVbmxlc3MgYSBnb29kIHNv
bHV0aW9uIGNhbiBiZSBzZXR0bGVkLCBmb3IgdGhlIHRpbWUgYmVpbmcgd2UKLS0gCjIuNDIuMAoK
--00000000000007fa9806073536d6
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000007fa9806073536d6--

