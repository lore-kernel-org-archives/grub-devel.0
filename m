Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19889E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:03:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUNB-0006WE-8R; Sun, 08 Oct 2023 10:03:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUMy-0006LW-UV
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:03:00 -0400
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUMs-0002Dr-In
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:02:52 -0400
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-1c364fb8a4cso31922685ad.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:02:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773769; x=1697378569; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=GYivaU1+FOo2Sci4BwxwuwLs/ud7xp8ZNbZsl5pAkVU=;
 b=YqThkeQJg9hM6VtQRXW+cr6wKSOAK1Ggf7e8YKxijDaPcduN2NyT7wqDJEIaaoEXs7
 BJrOaVIjVQtu0DF1ko4WSnsXsbXg/EyGDdzmO3zYfBqzhMdO60sF+VNau+QQcY2goPIT
 MTFWqrCdjS9Myk8FQ4GZ+M4Rfe+1d8KlUxHKBaIJVhny2A1Tj0EtXjT0xycjaznVd7bt
 Kw4pywG0uilp1iVju3b6M7hcgKUAfLmh05YgiJZf2bnM3oaIInbUDQj6K4JyO/stKi5Q
 HK4SUGBgfeFylBj/RzPyrO37YYd0dDEK0JV5MUjOzWeWGz2DXAPSoHnrAE0/M5ELCFij
 MVDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773769; x=1697378569;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GYivaU1+FOo2Sci4BwxwuwLs/ud7xp8ZNbZsl5pAkVU=;
 b=SKDQekKu9s/wOqG6+GhsdAqBj3WJUigeaym7zuoRPBOz6zbV+7txwa3V59GwV5lcU5
 Zrz3M0FRElFqudVu88CCFoDYxQl1yTCTAHy4E75jS1vAQT87vGpJ1dmwV7FZqYI1vlcL
 xtn4rksUhrCXzvS7cIx4Ihn92TiF69zfKGzRadPK9O9xFHtnH16t4J3qO/hLIX8dpwfC
 9Wg2mfyv8zVpxdUBSTBTV7oExo6mcxm+MKNhPBic3CWHNZNtMcgiVK9AEHhozQGqa1Jz
 MM/wSXb/JEMvxE5EC+yMSBs/GGNrqMFWeqozZzP8azRLFriewsdqeA9ORgr1EERTEid7
 u7xA==
X-Gm-Message-State: AOJu0YyieonxfulW1OoMLVc4xIU/nMmFDQx2x+62klHZEJKffX5q0MMH
 qjz6XL7UDmtePVweWwP51wvSFJltAExMbHVKn2MpgHMvDrRdYQ==
X-Google-Smtp-Source: AGHT+IEbUoixk924DAMXb5bql77uRHJBFS/DfCCUmx/B5AOZtHXC0NJmosvoct7uXSrAl0nskih4XYikgTsGWaYfA34=
X-Received: by 2002:a17:90a:b015:b0:26b:c5b:bb44 with SMTP id
 x21-20020a17090ab01500b0026b0c5bbb44mr12162867pjq.13.1696773768697; Sun, 08
 Oct 2023 07:02:48 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:02:35 +0200
Message-ID: <CAEaD8JOcx5Q4WGRFkw5e5Zw==ATWFe6q5JHbCtmK1NVmsS4coA@mail.gmail.com>
Subject: [PATCH 11/13] Support prefixed nvlist symbol names as found on NetBSD
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000bf6f20060734ed39"
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x62a.google.com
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

--000000000000bf6f20060734ed39
Content-Type: multipart/alternative; boundary="000000000000bf6f1e060734ed37"

--000000000000bf6f1e060734ed37
Content-Type: text/plain; charset="UTF-8"



--000000000000bf6f1e060734ed37
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000bf6f1e060734ed37--

--000000000000bf6f20060734ed39
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0011-Support-prefixed-nvlist-symbol-names-as-found-on-Net.patch"
Content-Disposition: attachment; 
	filename="0011-Support-prefixed-nvlist-symbol-names-as-found-on-Net.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f98ce94bc40d5eb1>
X-Attachment-Id: 18b0f98ce94bc40d5eb1

RnJvbSAxODZjYjQ3ZTcxYWU5ZDE0Njk5YzU0ZjkzYjYxY2U1ZDc0OWU4ZmE4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMDowMToyNSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTEvMTNdIFN1cHBvcnQgcHJlZml4ZWQgbnZsaXN0IHN5bWJvbCBuYW1lcyBhcyBmb3VuZCBvbiBO
ZXRCU0QKCi0tLQogY29uZmlndXJlLmFjICAgICAgICAgICAgICAgICAgIHwgMTUgKysrKysrKysr
KysrKy0tCiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgfCAgOCArKysrLS0tLQogaW5j
bHVkZS9ncnViL3V0aWwvbGlibnZwYWlyLmggIHwgMTIgKysrKysrKysrLS0tCiAzIGZpbGVzIGNo
YW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvY29u
ZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDI5MDJmOTUzMy4uOWZhMDkzMWIzIDEwMDY0
NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xOTgzLDggKzE5ODMs
MTkgQEAgZmkKIAogaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9IHggOyB0aGVuCiAgIEFDX0NI
RUNLX0xJQihbbnZwYWlyXSwgW252bGlzdF9sb29rdXBfc3RyaW5nXSwKLSAgICAgICAgICAgICAg
IFtdLAotICAgICAgICAgICAgICAgW2xpYnpmc19leGN1c2U9Im5lZWQgbnZwYWlyIGxpYnJhcnki
XSkKKyAgICAgICAgICAgICAgIFtoYXZlX25vcm1hbF9udnBhaXI9eWVzXSwKKyAgICAgICAgICAg
ICAgIFtoYXZlX25vcm1hbF9udnBhaXI9bm9dKQorICBpZiB0ZXN0IHgiJGhhdmVfbm9ybWFsX252
cGFpciIgPSB4bm8gOyB0aGVuCisgICAgQUNfQ0hFQ0tfTElCKFtudnBhaXJdLCBbb3BlbnNvbGFy
aXNfbnZsaXN0X2xvb2t1cF9zdHJpbmddLAorICAgICAgICAgICAgICAgICBbaGF2ZV9wcmVmaXhl
ZF9udnBhaXI9eWVzXSwKKyAgICAgICAgICAgICAgICAgW2hhdmVfcHJlZml4ZWRfbnZwYWlyPW5v
XSkKKyAgICBpZiB0ZXN0IHgiJGhhdmVfcHJlZml4ZWRfbnZwYWlyIiA9IHh5ZXMgOyB0aGVuCisg
ICAgICBBQ19ERUZJTkUoW0dSVUJfVVRJTF9OVlBBSVJfSVNfUFJFRklYRURdLCBbMV0sCisgICAg
ICAgICAgICBbRGVmaW5lIHRvIDEgaWYgbGlibnZwYWlyIHN5bWJvbHMgYXJlIHByZWZpeGVkIHdp
dGggb3BlbnNvbGFyaXNfLl0pCisgICAgZWxzZQorICAgICAgbGliemZzX2V4Y3VzZT0ibmVlZCBu
dnBhaXIgbGlicmFyeSIKKyAgICBmaQorICBmaQogZmkKIAogaWYgdGVzdCB4IiRlbmFibGVfbGli
emZzIiA9IHh5ZXMgJiYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiAhPSB4IDsgdGhlbgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jIGIvZ3J1Yi1jb3JlL29zZGVwL3Vu
aXgvZ2V0cm9vdC5jCmluZGV4IDcxY2RmMmU4Ni4uZWUxMWIwMmZiIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0
cm9vdC5jCkBAIC0xNzQsMjAgKzE3NCwyMCBAQCBncnViX3V0aWxfZmluZF9yb290X2RldmljZXNf
ZnJvbV9wb29sbmFtZSAoY2hhciAqcG9vbG5hbWUpCiAgIHpwb29sID0genBvb2xfb3BlbiAobGli
emZzLCBwb29sbmFtZSk7CiAgIGNvbmZpZyA9IHpwb29sX2dldF9jb25maWcgKHpwb29sLCBOVUxM
KTsKIAotICBpZiAobnZsaXN0X2xvb2t1cF9udmxpc3QgKGNvbmZpZywgInZkZXZfdHJlZSIsICZ2
ZGV2X3RyZWUpICE9IDApCisgIGlmIChOVkxJU1QobG9va3VwX252bGlzdCkgKGNvbmZpZywgInZk
ZXZfdHJlZSIsICZ2ZGV2X3RyZWUpICE9IDApCiAgICAgZXJyb3IgKDEsIGVycm5vLCAibnZsaXN0
X2xvb2t1cF9udmxpc3QgKFwidmRldl90cmVlXCIpIik7CiAKLSAgaWYgKG52bGlzdF9sb29rdXBf
bnZsaXN0X2FycmF5ICh2ZGV2X3RyZWUsICJjaGlsZHJlbiIsICZjaGlsZHJlbiwgJm52bGlzdF9j
b3VudCkgIT0gMCkKKyAgaWYgKE5WTElTVChsb29rdXBfbnZsaXN0X2FycmF5KSAodmRldl90cmVl
LCAiY2hpbGRyZW4iLCAmY2hpbGRyZW4sICZudmxpc3RfY291bnQpICE9IDApCiAgICAgZXJyb3Ig
KDEsIGVycm5vLCAibnZsaXN0X2xvb2t1cF9udmxpc3RfYXJyYXkgKFwiY2hpbGRyZW5cIikiKTsK
ICAgYXNzZXJ0IChudmxpc3RfY291bnQgPiAwKTsKIAotICB3aGlsZSAobnZsaXN0X2xvb2t1cF9u
dmxpc3RfYXJyYXkgKGNoaWxkcmVuWzBdLCAiY2hpbGRyZW4iLAorICB3aGlsZSAoTlZMSVNUKGxv
b2t1cF9udmxpc3RfYXJyYXkpIChjaGlsZHJlblswXSwgImNoaWxkcmVuIiwKIAkJCQkgICAgICZj
aGlsZHJlbiwgJm52bGlzdF9jb3VudCkgPT0gMCkKICAgICBhc3NlcnQgKG52bGlzdF9jb3VudCA+
IDApOwogCiAgIGZvciAoaSA9IDA7IGkgPCBudmxpc3RfY291bnQ7IGkrKykKICAgICB7Ci0gICAg
ICBpZiAobnZsaXN0X2xvb2t1cF9zdHJpbmcgKGNoaWxkcmVuW2ldLCAicGF0aCIsICZkZXZpY2Up
ICE9IDApCisgICAgICBpZiAoTlZMSVNUKGxvb2t1cF9zdHJpbmcpIChjaGlsZHJlbltpXSwgInBh
dGgiLCAmZGV2aWNlKSAhPSAwKQogCWVycm9yICgxLCBlcnJubywgIm52bGlzdF9sb29rdXBfc3Ry
aW5nIChcInBhdGhcIikiKTsKIAogICAgICAgc3RydWN0IHN0YXQgc3Q7CmRpZmYgLS1naXQgYS9p
bmNsdWRlL2dydWIvdXRpbC9saWJudnBhaXIuaCBiL2luY2x1ZGUvZ3J1Yi91dGlsL2xpYm52cGFp
ci5oCmluZGV4IDU3M2M3ZWE4MS4uYTNhY2ZmYjg4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
dXRpbC9saWJudnBhaXIuaAorKysgYi9pbmNsdWRlL2dydWIvdXRpbC9saWJudnBhaXIuaApAQCAt
MjksOSArMjksMTUgQEAKIAogdHlwZWRlZiB2b2lkIG52bGlzdF90OwogCi1pbnQgbnZsaXN0X2xv
b2t1cF9zdHJpbmcgKG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwgY2hhciAqKik7Ci1pbnQgbnZs
aXN0X2xvb2t1cF9udmxpc3QgKG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwgbnZsaXN0X3QgKiop
OwotaW50IG52bGlzdF9sb29rdXBfbnZsaXN0X2FycmF5IChudmxpc3RfdCAqLCBjb25zdCBjaGFy
ICosIG52bGlzdF90ICoqKiwgdW5zaWduZWQgaW50ICopOworI2lmZGVmIEdSVUJfVVRJTF9OVlBB
SVJfSVNfUFJFRklYRUQKKyNkZWZpbmUgTlZMSVNUKHgpIG9wZW5zb2xhcmlzX252bGlzdF8gIyMg
eAorI2Vsc2UKKyNkZWZpbmUgTlZMSVNUKHgpIG52bGlzdF8gIyMgeAorI2VuZGlmCisKK2ludCBO
VkxJU1QobG9va3VwX3N0cmluZykgKG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwgY2hhciAqKik7
CitpbnQgTlZMSVNUKGxvb2t1cF9udmxpc3QpIChudmxpc3RfdCAqLCBjb25zdCBjaGFyICosIG52
bGlzdF90ICoqKTsKK2ludCBOVkxJU1QobG9va3VwX252bGlzdF9hcnJheSkgKG52bGlzdF90ICos
IGNvbnN0IGNoYXIgKiwgbnZsaXN0X3QgKioqLCB1bnNpZ25lZCBpbnQgKik7CiAKICNlbmRpZiAv
KiAhIEhBVkVfTElCTlZQQUlSX0ggKi8KIAotLSAKMi40Mi4wCgo=
--000000000000bf6f20060734ed39
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000bf6f20060734ed39--

