Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08E6DE95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:59:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUJ9-0004Ha-G5; Sun, 08 Oct 2023 09:59:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUJ6-0004Gx-LE
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:58:57 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUJ4-0001S2-2H
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:58:55 -0400
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-1c8a1541232so7463395ad.0
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:58:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773532; x=1697378332; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=fHimJg5yQcdCT1LHA2piVsUtVHvH58f4yAtMFUHIj2s=;
 b=CwZa0BCDImTyBX0Zw8F+vxtsO3H11iTR/uOacKluTufCUoDtoKQFQUWI0xpg1OZtIq
 vLyePtvspyaAKn5pcOSM4XJuBE8MancFntEecjfteUpxRwWmbMAl8pazjTD13HR625Z5
 +lKgOgh9fZokhhVVtFBfbhdJAHNoYO520fkaFrrj2cJ+PnMzFx6QNfuOxqDVYGGIesy3
 NWQdDnd6NS7FtjkfDxiLx/FI8acII3iQBHFXhGeVgrC/sGfWJqUe6tPhW1izpiyfHp0M
 i++k732zVltNOITKbq0knudFSkJvP3ElF/Kdre7EOMSf+HTHFAj/3dshrcomqhBEoW25
 jJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773532; x=1697378332;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=fHimJg5yQcdCT1LHA2piVsUtVHvH58f4yAtMFUHIj2s=;
 b=RO69Ym0kOivAH+Zbf57mXt23qJ1u0C97JRuIoP7d/j+clirk0BSuUAnTQkIR/fZ4A/
 oQP2Emv7G2+HKDHYcHL0BM+OvVvfipIcgfKCm/Uod7HygmVjibSL+BRMpG0J/EIubmQB
 o4pHEUDFgO1Zc3iw1xNGm1FdgeKvJiBKXKkU7vv9J9pBXPtCWYuAji2zyOEr7TL2aHRJ
 uQgIVS+YdNnDvDr0qKUiSacF+xxraP65fkIiQaBte/kLgCT5TBv09dV1WQszuzxeXZNJ
 ovIK+rJaq14ZgilZrEgUhNca6AgFJUJbAKqtuvO+4NUU+nEcIlLUG1rh2iX38DaMlDTE
 FieQ==
X-Gm-Message-State: AOJu0YwClzV0A0kHBgUmQo04cgFV5mJ6QIw+TbSjsfFz6ymQ+A8bCZP2
 Ji1BdpHSfUWAFOy9Nyp1ZJainVJ+CDYlS1wLgf956QNARfAmUw==
X-Google-Smtp-Source: AGHT+IFUn/W2HK7vMHq+5Syp+GoOILV22VgcXC7De9MiGUASFcK872ZseEslrQSyNOwo2t/lbd3xybYSwtVqkyfgnvQ=
X-Received: by 2002:a17:90a:6a8e:b0:26d:416a:d9d2 with SMTP id
 u14-20020a17090a6a8e00b0026d416ad9d2mr11867514pjj.45.1696773531935; Sun, 08
 Oct 2023 06:58:51 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:58:38 +0200
Message-ID: <CAEaD8JOzeSXZfZJMW=vKLCtNQZ8syRwahPc3f3ui2gFzd7ifRQ@mail.gmail.com>
Subject: [PATCH 05/13] bsd/hostdisk: Fix NetBSD compilation
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a336cd060734df38"
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x62c.google.com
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

--000000000000a336cd060734df38
Content-Type: multipart/alternative; boundary="000000000000a336ca060734df36"

--000000000000a336ca060734df36
Content-Type: text/plain; charset="UTF-8"



--000000000000a336ca060734df36
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000a336ca060734df36--

--000000000000a336cd060734df38
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0005-bsd-hostdisk-Fix-NetBSD-compilation.patch"
Content-Disposition: attachment; 
	filename="0005-bsd-hostdisk-Fix-NetBSD-compilation.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f952e9715c792441>
X-Attachment-Id: 18b0f952e9715c792441

RnJvbSBiNThlN2UwMGRmM2E3OTdhMmJiZjlmY2VjZmEzYTE2OTFhZGY2ZDEwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMTo0ODoyMCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDUvMTNdIGJzZC9ob3N0ZGlzazogRml4IE5ldEJTRCBjb21waWxhdGlvbgoKLS0tCiBncnViLWNv
cmUvb3NkZXAvYnNkL2hvc3RkaXNrLmMgfCA4ICsrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2Rl
cC9ic2QvaG9zdGRpc2suYyBiL2dydWItY29yZS9vc2RlcC9ic2QvaG9zdGRpc2suYwppbmRleCA4
OTExMDk0NjIuLjFhN2VhOTdiNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2JzZC9ob3N0
ZGlzay5jCisrKyBiL2dydWItY29yZS9vc2RlcC9ic2QvaG9zdGRpc2suYwpAQCAtNTYsNiArNTYs
MTAgQEAKICMgZW5kaWYKIAogI2lmIGRlZmluZWQoX19OZXRCU0RfXykKKyMgaWZuZGVmIFJBV19G
TE9QUFlfTUFKT1IKKyMgIGRlZmluZSBSQVdfRkxPUFBZX01BSk9SCTkKKyMgZW5kaWYgLyogISBS
QVdfRkxPUFBZX01BSk9SICovCisKIC8qIEFkanVzdCBkZXZpY2UgZHJpdmVyIHBhcmFtZXRlcnMu
ICBUaGlzIGZ1bmN0aW9uIHNob3VsZCBiZSBjYWxsZWQganVzdAogICAgYWZ0ZXIgc3VjY2Vzc2Z1
bGx5IG9wZW5pbmcgdGhlIGRldmljZS4gIEZvciBub3csIGl0IHNpbXBseSBwcmV2ZW50cyB0aGUK
ICAgIGZsb3BweSBkcml2ZXIgZnJvbSByZXRyeWluZyBvcGVyYXRpb25zIG9uIGZhaWx1cmUsIGFz
IG90aGVyd2lzZSB0aGUKQEAgLTkyLDcgKzk2LDcgQEAgZ3J1Yl91dGlsX2ZkX29wZW4gKGNvbnN0
IGNoYXIgKm9zX2RldiwgaW50IGZsYWdzKQogCiAgIHJldCA9IG9wZW4gKG9zX2RldiwgZmxhZ3Ms
IFNfSVJPVEggfCBTX0lSR1JQIHwgU19JUlVTUiB8IFNfSVdVU1IpOwogICBpZiAocmV0ID49IDAp
Ci0gICAgY29uZmlndXJlX2RldmljZV9kcml2ZXIgKGZkKTsKKyAgICBjb25maWd1cmVfZGV2aWNl
X2RyaXZlciAocmV0KTsKICAgcmV0dXJuIHJldDsKIH0KIApAQCAtMTA1LDcgKzEwOSw3IEBAIGdy
dWJfdXRpbF9nZXRfZmRfc2l6ZV9vcyAoZ3J1Yl91dGlsX2ZkX3QgZmQsIGNvbnN0IGNoYXIgKm5h
bWUsIHVuc2lnbmVkICpsb2dfc2VjCiAgIHVuc2lnbmVkIHNlY3Rvcl9zaXplLCBsb2dfc2VjdG9y
X3NpemU7CiAKICNpZiBkZWZpbmVkKF9fTmV0QlNEX18pCi0gIGdydWJfaG9zdGRpc2tfY29uZmln
dXJlX2RldmljZV9kcml2ZXIgKGZkKTsKKyAgY29uZmlndXJlX2RldmljZV9kcml2ZXIgKGZkKTsK
ICNlbmRpZgogCiAgIGlmIChpb2N0bCAoZmQsIERJT0NHRElORk8sICZsYWJlbCkgPT0gLTEpCi0t
IAoyLjQyLjAKCg==
--000000000000a336cd060734df38
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a336cd060734df38--

