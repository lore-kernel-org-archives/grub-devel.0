Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39CE4C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:36:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuX9-0002Ab-KB; Tue, 31 Oct 2023 15:36:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuX8-0002AK-KL
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:36:14 -0400
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuX7-0004QH-45
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:36:14 -0400
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-1cc1e1e74beso42662795ad.1
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:36:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698780971; x=1699385771; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=crIfzuLqZSD7ywaJW7UidC/yePiEqz50hqEKiMoI+e0=;
 b=V/fxmMmORosfi8uYf4nCxSf5jH1gZylLU5/HQ48d8M1WLXgccZ9RPYtBXKWINl4nj/
 po/fnPvGuz/J/3QopWrHaZ4I9yt94lWQMbIOkK4hT7HXczBypS8zEiOE/WUjaWmDNs7a
 +dPrhVPZQayoXkFFWxZ2A5LLTb01iFY9zvxAEIPzqc3HXg+uaWdBVL6GKskp3rUHOcym
 zIB+RDmbgd982m1WwtBMfOR5Peigt6mXBTVxy1zZc3rjfstTsB3MfmROjgMad+BFUgeX
 jwLhO+6M2rWlz4+3kJAXGHbFTGK8nkA19zrYMXL6KFX0TwDxOsnpK44c4pM7kDsZOe9X
 eOHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698780971; x=1699385771;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=crIfzuLqZSD7ywaJW7UidC/yePiEqz50hqEKiMoI+e0=;
 b=nFssZFrfVwg96vWu3xn0yXignvIRHXlbnuysS73BuApyuUXA6LfcvmcL96t7qDCyMm
 CtfJE1lRIfQ4H70pwlmszscu2CB69RQp9EuXJV7LPnBaPIDx05ndhxSF1pftT5yogrz1
 t9niINb/F2IhGbn3JFG1KeiZygatwpDmoimgGTulJDDh18J7BRn8/huJlPAX2gqECBp0
 e4s26JWkdb+7tgdqBrOtp+ZCTQqnTED9B+gwxIeTfhhX5dDUawIhndy9c7aEbRAlOt5s
 1qRA5+gMONB4F2CMZJq7oQgGwD7pc/gi7fkw9FTYBNBPfj+zc+JiUbjon5S8MlnKld4J
 uVhA==
X-Gm-Message-State: AOJu0YzhSLZkZ8UDmmfAIOXKukvBfLMXHX1gvzSVN36+YrTqerbQwn93
 91h7s4eEPGxff+qVc9IlvoU0LmkL/GctBBMAgsao2Q00wKkDsgkE
X-Google-Smtp-Source: AGHT+IEnY6qYjmczLVzF0SgOuCzYLLyv1AwuvnjHmUkYtgeQbczV/9kezXPemtMDNe5d2XfYBBkGNtIGcW8d90JyM6g=
X-Received: by 2002:a17:90a:2f47:b0:280:3f33:64d8 with SMTP id
 s65-20020a17090a2f4700b002803f3364d8mr7400405pjd.21.1698780971133; Tue, 31
 Oct 2023 12:36:11 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:35:58 +0100
Message-ID: <CAEaD8JPmmk+bu4mxTFGyOC0w-nas28RgBM=_5BYAqABUm0A15A@mail.gmail.com>
Subject: [PATCH 4/4] gpt: Add compile time asserts for guid and gpt_partentry
 sizes
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000005609c5060908443f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x630.google.com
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

--0000000000005609c5060908443f
Content-Type: text/plain; charset="UTF-8"

With new alignment specification it's easy to screw up. Fortunately if it
happens the size will be bigger than intended. Compile time assert will catch
this.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000005609c5060908443f
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0004-gpt-Add-compile-time-asserts-for-guid-and-gpt_parten.patch"
Content-Disposition: attachment; 
	filename="0004-gpt-Add-compile-time-asserts-for-guid-and-gpt_parten.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_loeqbjcj0>
X-Attachment-Id: f_loeqbjcj0

RnJvbSA2YTRlNThhOWZlOTg5ZGJlMGY2YjNlZjk4NjVjYWIwNWE1NWFjMTlhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxODo1MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NC80XSBncHQ6IEFkZCBjb21waWxlIHRpbWUgYXNzZXJ0cyBmb3IgZ3VpZCBhbmQgZ3B0X3BhcnRl
bnRyeQogc2l6ZXMKCldpdGggbmV3IGFsaWdubWVudCBzcGVjaWZpY2F0aW9uIGl0J3MgZWFzeSB0
byBzY3JldyB1cC4gRm9ydHVuYXRlbHkgaWYgaXQKaGFwcGVucyB0aGUgc2l6ZSB3aWxsIGJlIGJp
Z2dlciB0aGFuIGludGVuZGVkLiBDb21waWxlIHRpbWUgYXNzZXJ0IHdpbGwgY2F0Y2gKdGhpcy4K
ClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgot
LS0KIGdydWItY29yZS9wYXJ0bWFwL2dwdC5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvcGFydG1hcC9ncHQuYyBiL2dydWIt
Y29yZS9wYXJ0bWFwL2dwdC5jCmluZGV4IDg3N2NlZWZjMy4uNDI2ZjYxNmFlIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvcGFydG1hcC9ncHQuYworKysgYi9ncnViLWNvcmUvcGFydG1hcC9ncHQuYwpA
QCAtMjI5LDYgKzIyOSw5IEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9wYXJ0aXRpb25fbWFwIGdydWJf
Z3B0X3BhcnRpdGlvbl9tYXAgPQogCiBHUlVCX01PRF9JTklUKHBhcnRfZ3B0KQogeworICBDT01Q
SUxFX1RJTUVfQVNTRVJUKHNpemVvZihncnViX2d1aWRfdCkgPT0gMTYpOworICBDT01QSUxFX1RJ
TUVfQVNTRVJUKHNpemVvZihncnViX3BhY2tlZF9ndWlkX3QpID09IDE2KTsKKyAgQ09NUElMRV9U
SU1FX0FTU0VSVChzaXplb2Yoc3RydWN0IGdydWJfZ3B0X3BhcnRlbnRyeSkgPT0gMTI4KTsKICAg
Z3J1Yl9wYXJ0aXRpb25fbWFwX3JlZ2lzdGVyICgmZ3J1Yl9ncHRfcGFydGl0aW9uX21hcCk7CiB9
CiAKLS0gCjIuMzkuMgoK
--0000000000005609c5060908443f
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000005609c5060908443f--

