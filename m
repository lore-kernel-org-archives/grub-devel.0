Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24421C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:44:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWHe-0006hH-H3; Sun, 10 Dec 2023 21:44:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWHc-0006gq-Ks
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:44:36 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWHb-00074f-9F
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:44:36 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-6ce72faf1e8so2282533b3a.0
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262673; x=1702867473; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=l7uN0j6Jfok83L1ztYTG111sVR1EL83+uPp3MatX6LU=;
 b=nXbm3JRPN46qdZWKF4gUZQnTQFDAy5a+lT+0lfyIcyK5JhvNRdd3DT2k0EP0QcKsRt
 tFf+sz9J1gCFck6XswoPQx7tv7JJQyVLBEVIaVdSFcHY6B5nd6qeL83T7+TUySEhOGoC
 P1j5Fme/HiSvv0JZmy3kZM44CkUQ4L5zaoKWZM+UIzbFdeKztXmEuoflrMyK0vYPvFe2
 0F3/w4n+1WdMlZC7LwkAENeDPTatFUYIkz+VnaMgDrEIy8+m6XUOOmOI9+Fmf6TanM3t
 i8fsfpXqUgpGBFUhA0DpvaIk6T4A6NHy3cY/0uQRgaAAMwAmXKMRfxYmwKbOjEHTX7qu
 Bqkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262673; x=1702867473;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=l7uN0j6Jfok83L1ztYTG111sVR1EL83+uPp3MatX6LU=;
 b=X2RHhjlGWtoVQVcgd0f9VE6y1Q+Hqa1ZBOvJ7g3bOhFZKc2H8gtEeJb3VsACc/1BWX
 d56szgeL9awV4wPhYneMxpxIBV36dRFJ/MiX2QBjZroTHlWcf6s79drRfTKH4/khQFKN
 Fgdlfe7/mFWQTa1fK1cita9xl9pydJEu4xhFzBp+FIcWz5MFqpEAoQeDmBRvNZmLlAwJ
 v4nzuSYseq2+s7CuoDZMOlbrtAQoUhF0jW/NeBHvD7ayQbcpFzHiHxdtC7jTdh6ETCwP
 TfEJOb56J2coLWdY6P+pdj4iOlNk3R7O7vPnQFc12qa7T/QJ4ZGki4GNDB7AtJCEpGNV
 9k7g==
X-Gm-Message-State: AOJu0YwszcIS0qAhiEHZr17TNB2Nr4S8NkmHWp5YpgQF9AN7JvuaGqUy
 vXhIc7zGKua1DPcbwV69Yqbl9S+0AgPiiVeP9/9ephEKoaaG8Q==
X-Google-Smtp-Source: AGHT+IGzD9Bclk9ZdwLbjdJopOiRvNdlOToU1FrFEXBC6kTUC7CxWz18Z8qGjCOpa027JLtqWN43iBbPufI2t+LYSKQ=
X-Received: by 2002:a05:6a21:18c:b0:190:6bc:adf0 with SMTP id
 le12-20020a056a21018c00b0019006bcadf0mr1786819pzb.50.1702262673576; Sun, 10
 Dec 2023 18:44:33 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:44:21 +0100
Message-ID: <CAEaD8JNRMeOgRV2cB41qJQydxQETCR7ZcMBO52F77mJH5qzZqw@mail.gmail.com>
Subject: [PATCH 12/14] Support prefixed nvlist symbol names as found on NetBSD
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000f9317e060c32e91d"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x42e.google.com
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

--000000000000f9317e060c32e91d
Content-Type: text/plain; charset="UTF-8"

NetBSD uses slightly different function names for the same functions.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000f9317e060c32e91d
Content-Type: application/x-patch; 
	name="0012-Support-prefixed-nvlist-symbol-names-as-found-on-Net.patch"
Content-Disposition: attachment; 
	filename="0012-Support-prefixed-nvlist-symbol-names-as-found-on-Net.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b8c3r0>
X-Attachment-Id: f_lq0b8c3r0

RnJvbSBlYzQ0MzNmNjIyNzNjMTZkYjJiMjVhMTlhNjA0OTJhODM4YWE1MTc4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMDowMToyNSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTIvMTRdIFN1cHBvcnQgcHJlZml4ZWQgbnZsaXN0IHN5bWJvbCBuYW1lcyBhcyBmb3VuZCBvbiBO
ZXRCU0QKCk5ldEJTRCB1c2VzIHNsaWdodGx5IGRpZmZlcmVudCBmdW5jdGlvbiBuYW1lcyBmb3Ig
dGhlIHNhbWUgZnVuY3Rpb25zLgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8
cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZmlndXJlLmFjICAgICAgICAgICAgICAgICAgIHwg
MTUgKysrKysrKysrKysrKy0tCiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgfCAgOCAr
KysrLS0tLQogaW5jbHVkZS9ncnViL3V0aWwvbGlibnZwYWlyLmggIHwgMTIgKysrKysrKysrLS0t
CiAzIGZpbGVzIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDFmZmZlOTk2ZC4uYTM1
ZGJkY2YyIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0x
OTk3LDggKzE5OTcsMTkgQEAgZmkKIAogaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9IHggOyB0
aGVuCiAgIEFDX0NIRUNLX0xJQihbbnZwYWlyXSwgW252bGlzdF9sb29rdXBfc3RyaW5nXSwKLSAg
ICAgICAgICAgICAgIFtdLAotICAgICAgICAgICAgICAgW2xpYnpmc19leGN1c2U9Im5lZWQgbnZw
YWlyIGxpYnJhcnkiXSkKKyAgICAgICAgICAgICAgIFtoYXZlX25vcm1hbF9udnBhaXI9eWVzXSwK
KyAgICAgICAgICAgICAgIFtoYXZlX25vcm1hbF9udnBhaXI9bm9dKQorICBpZiB0ZXN0IHgiJGhh
dmVfbm9ybWFsX252cGFpciIgPSB4bm8gOyB0aGVuCisgICAgQUNfQ0hFQ0tfTElCKFtudnBhaXJd
LCBbb3BlbnNvbGFyaXNfbnZsaXN0X2xvb2t1cF9zdHJpbmddLAorICAgICAgICAgICAgICAgICBb
aGF2ZV9wcmVmaXhlZF9udnBhaXI9eWVzXSwKKyAgICAgICAgICAgICAgICAgW2hhdmVfcHJlZml4
ZWRfbnZwYWlyPW5vXSkKKyAgICBpZiB0ZXN0IHgiJGhhdmVfcHJlZml4ZWRfbnZwYWlyIiA9IHh5
ZXMgOyB0aGVuCisgICAgICBBQ19ERUZJTkUoW0dSVUJfVVRJTF9OVlBBSVJfSVNfUFJFRklYRURd
LCBbMV0sCisgICAgICAgICAgICBbRGVmaW5lIHRvIDEgaWYgbGlibnZwYWlyIHN5bWJvbHMgYXJl
IHByZWZpeGVkIHdpdGggb3BlbnNvbGFyaXNfLl0pCisgICAgZWxzZQorICAgICAgbGliemZzX2V4
Y3VzZT0ibmVlZCBudnBhaXIgbGlicmFyeSIKKyAgICBmaQorICBmaQogZmkKIAogaWYgdGVzdCB4
IiRlbmFibGVfbGliemZzIiA9IHh5ZXMgJiYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiAhPSB4IDsg
dGhlbgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jIGIvZ3J1Yi1j
b3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jCmluZGV4IDcxY2RmMmU4Ni4uZWUxMWIwMmZiIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMKKysrIGIvZ3J1Yi1jb3JlL29z
ZGVwL3VuaXgvZ2V0cm9vdC5jCkBAIC0xNzQsMjAgKzE3NCwyMCBAQCBncnViX3V0aWxfZmluZF9y
b290X2RldmljZXNfZnJvbV9wb29sbmFtZSAoY2hhciAqcG9vbG5hbWUpCiAgIHpwb29sID0genBv
b2xfb3BlbiAobGliemZzLCBwb29sbmFtZSk7CiAgIGNvbmZpZyA9IHpwb29sX2dldF9jb25maWcg
KHpwb29sLCBOVUxMKTsKIAotICBpZiAobnZsaXN0X2xvb2t1cF9udmxpc3QgKGNvbmZpZywgInZk
ZXZfdHJlZSIsICZ2ZGV2X3RyZWUpICE9IDApCisgIGlmIChOVkxJU1QobG9va3VwX252bGlzdCkg
KGNvbmZpZywgInZkZXZfdHJlZSIsICZ2ZGV2X3RyZWUpICE9IDApCiAgICAgZXJyb3IgKDEsIGVy
cm5vLCAibnZsaXN0X2xvb2t1cF9udmxpc3QgKFwidmRldl90cmVlXCIpIik7CiAKLSAgaWYgKG52
bGlzdF9sb29rdXBfbnZsaXN0X2FycmF5ICh2ZGV2X3RyZWUsICJjaGlsZHJlbiIsICZjaGlsZHJl
biwgJm52bGlzdF9jb3VudCkgIT0gMCkKKyAgaWYgKE5WTElTVChsb29rdXBfbnZsaXN0X2FycmF5
KSAodmRldl90cmVlLCAiY2hpbGRyZW4iLCAmY2hpbGRyZW4sICZudmxpc3RfY291bnQpICE9IDAp
CiAgICAgZXJyb3IgKDEsIGVycm5vLCAibnZsaXN0X2xvb2t1cF9udmxpc3RfYXJyYXkgKFwiY2hp
bGRyZW5cIikiKTsKICAgYXNzZXJ0IChudmxpc3RfY291bnQgPiAwKTsKIAotICB3aGlsZSAobnZs
aXN0X2xvb2t1cF9udmxpc3RfYXJyYXkgKGNoaWxkcmVuWzBdLCAiY2hpbGRyZW4iLAorICB3aGls
ZSAoTlZMSVNUKGxvb2t1cF9udmxpc3RfYXJyYXkpIChjaGlsZHJlblswXSwgImNoaWxkcmVuIiwK
IAkJCQkgICAgICZjaGlsZHJlbiwgJm52bGlzdF9jb3VudCkgPT0gMCkKICAgICBhc3NlcnQgKG52
bGlzdF9jb3VudCA+IDApOwogCiAgIGZvciAoaSA9IDA7IGkgPCBudmxpc3RfY291bnQ7IGkrKykK
ICAgICB7Ci0gICAgICBpZiAobnZsaXN0X2xvb2t1cF9zdHJpbmcgKGNoaWxkcmVuW2ldLCAicGF0
aCIsICZkZXZpY2UpICE9IDApCisgICAgICBpZiAoTlZMSVNUKGxvb2t1cF9zdHJpbmcpIChjaGls
ZHJlbltpXSwgInBhdGgiLCAmZGV2aWNlKSAhPSAwKQogCWVycm9yICgxLCBlcnJubywgIm52bGlz
dF9sb29rdXBfc3RyaW5nIChcInBhdGhcIikiKTsKIAogICAgICAgc3RydWN0IHN0YXQgc3Q7CmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXRpbC9saWJudnBhaXIuaCBiL2luY2x1ZGUvZ3J1Yi91
dGlsL2xpYm52cGFpci5oCmluZGV4IDU3M2M3ZWE4MS4uYTNhY2ZmYjg4IDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvdXRpbC9saWJudnBhaXIuaAorKysgYi9pbmNsdWRlL2dydWIvdXRpbC9saWJu
dnBhaXIuaApAQCAtMjksOSArMjksMTUgQEAKIAogdHlwZWRlZiB2b2lkIG52bGlzdF90OwogCi1p
bnQgbnZsaXN0X2xvb2t1cF9zdHJpbmcgKG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwgY2hhciAq
Kik7Ci1pbnQgbnZsaXN0X2xvb2t1cF9udmxpc3QgKG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwg
bnZsaXN0X3QgKiopOwotaW50IG52bGlzdF9sb29rdXBfbnZsaXN0X2FycmF5IChudmxpc3RfdCAq
LCBjb25zdCBjaGFyICosIG52bGlzdF90ICoqKiwgdW5zaWduZWQgaW50ICopOworI2lmZGVmIEdS
VUJfVVRJTF9OVlBBSVJfSVNfUFJFRklYRUQKKyNkZWZpbmUgTlZMSVNUKHgpIG9wZW5zb2xhcmlz
X252bGlzdF8gIyMgeAorI2Vsc2UKKyNkZWZpbmUgTlZMSVNUKHgpIG52bGlzdF8gIyMgeAorI2Vu
ZGlmCisKK2ludCBOVkxJU1QobG9va3VwX3N0cmluZykgKG52bGlzdF90ICosIGNvbnN0IGNoYXIg
KiwgY2hhciAqKik7CitpbnQgTlZMSVNUKGxvb2t1cF9udmxpc3QpIChudmxpc3RfdCAqLCBjb25z
dCBjaGFyICosIG52bGlzdF90ICoqKTsKK2ludCBOVkxJU1QobG9va3VwX252bGlzdF9hcnJheSkg
KG52bGlzdF90ICosIGNvbnN0IGNoYXIgKiwgbnZsaXN0X3QgKioqLCB1bnNpZ25lZCBpbnQgKik7
CiAKICNlbmRpZiAvKiAhIEhBVkVfTElCTlZQQUlSX0ggKi8KIAotLSAKMi4zOS4yCgo=
--000000000000f9317e060c32e91d
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000f9317e060c32e91d--

