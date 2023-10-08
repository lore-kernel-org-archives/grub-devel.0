Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B545E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:40:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUxO-000731-DJ; Sun, 08 Oct 2023 10:40:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUxL-00072f-RJ
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:40:32 -0400
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUxK-0001Kl-Eg
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:40:31 -0400
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-3ae2f8bf865so2587305b6e.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:40:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696776028; x=1697380828; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=i5yqYpM/57dly7Y7zjvBUdHUGNKHk5ZYr0AoFVbnoHQ=;
 b=VS4G2MbFd2zV+6hvC9xDjh1JOhM30eCXe5PfARp0T3QJQoE2RovIqbFWueBEK1BIwZ
 TW09KPA2G1ISEMPp4dAyUsKT58Yv3Hs1sceBDT1+Ml2DWcXW4hBcPPFfHHu8FYvEvPEH
 YbZXkum8gY/HbeoV4D1Zmv4qGEQAIUmLzjhE41kVDEQsYh/ybEcLOlHM9L+jFYQoQ5uv
 XdiTtqmOzzL2q4Sck1CWTHpyTFcTPWtpxPrxFUMhjt/CV46Y7lTsiegaLPxmjNk7bYX2
 aXkA/yhIoLYA+7KFG99vhx2kveha5DteQ8sP0vAGObL+fhbEiVc2DfEfJZO28gq2sjZz
 FlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696776028; x=1697380828;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=i5yqYpM/57dly7Y7zjvBUdHUGNKHk5ZYr0AoFVbnoHQ=;
 b=f4spTFYmbFyUoKDRH1IUARyxng/FwJ73lBEz+EhM1ToCcoxug0w4xQWP2ZZ3oqaO1K
 bgDNiMKEZqcmomfpwe8NkVXcfJW0YASlj19MBf0KiD6B1jfv8CBwyCiTpsfaZZ4D3dK1
 /JdYUuIaDvwV9sd2wneYwwqVj0QPazcN8sI7VV6YRSV0k7lkTCxJ5RlCqvr/SzRSvF/R
 tk2yoktOzY5u6kAHjY/1OgAUg7rOGyr3MzjCzTB3F2gPDMy5po4xkpdI6No+yJ9FOr/Q
 AXQ9FBp+EPb0q8rOlVLckZuzwc91xHSFDooX+cR/+IGsjLDYWtwcWPEyJbp7Pnqp7UYQ
 aW0g==
X-Gm-Message-State: AOJu0YwR0D/sDbWQfVPL2pvUml+LP+94Q1Err0d/6JywrcK4bI8m4MqP
 la2tM3gjDLZRNso/Ecbfpvt7aro+b88sAorUnxVZQfcVBIjONw==
X-Google-Smtp-Source: AGHT+IFjFe+ZGEs8zmks6+inyKKpPM5G5X65cWfp/0B03j03bKX0ARNlXmlwm4PQOAGu66TY/bWIwL2YFPGBwemRWxk=
X-Received: by 2002:a05:6358:63a1:b0:14c:d9d1:7ac4 with SMTP id
 k33-20020a05635863a100b0014cd9d17ac4mr12451274rwh.6.1696776027918; Sun, 08
 Oct 2023 07:40:27 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:40:15 +0200
Message-ID: <CAEaD8JMG2k+hmBFdebYFbBqUE2Nb3AtSwEK_WMRxrn-ZSXpLEg@mail.gmail.com>
Subject: [PATCH 1/2] smbios: Export grub_smbios_get_eps3 function
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000692ba2060735747e"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-oi1-x22b.google.com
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

--000000000000692ba2060735747e
Content-Type: multipart/alternative; boundary="000000000000692ba0060735747c"

--000000000000692ba0060735747c
Content-Type: text/plain; charset="UTF-8"



--000000000000692ba0060735747c
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000692ba0060735747c--

--000000000000692ba2060735747e
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-smbios-Export-grub_smbios_get_eps3-function.patch"
Content-Disposition: attachment; 
	filename="0001-smbios-Export-grub_smbios_get_eps3-function.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0fbb464e1456bafb1>
X-Attachment-Id: 18b0fbb464e1456bafb1

RnJvbSA0ZjhiZGIwNjBhMjkxNTU4N2FjMTUwOTNmNDkyZjBkOTc4NGU1NmY0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCA4IEp1bCAyMDIzIDA4OjI4OjUxICswMjAwClN1YmplY3Q6IFtQQVRDSCAx
LzJdIHNtYmlvczogRXhwb3J0IGdydWJfc21iaW9zX2dldF9lcHMzIGZ1bmN0aW9uCgpTaWduZWQt
b2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvc21iaW9zLmMgfCAyICstCiBpbmNsdWRlL2dydWIvc21iaW9zLmggICAg
ICAgfCAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NtYmlvcy5jIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL3NtYmlvcy5jCmluZGV4IDFhOTA4NmRkZC4uOGQ5YjJlNTQ4IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvY29tbWFuZHMvc21iaW9zLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3NtYmlv
cy5jCkBAIC01MSw3ICs1MSw3IEBAIGdydWJfc21iaW9zX2dldF9lcHMgKHZvaWQpCiB9CiAKIC8q
IExvY2F0ZSB0aGUgU01CSU9TMyBlbnRyeSBwb2ludCBzdHJ1Y3R1cmUgZGVwZW5kaW5nIG9uIHRo
ZSBoYXJkd2FyZS4gKi8KLXN0YXRpYyBzdHJ1Y3QgZ3J1Yl9zbWJpb3NfZXBzMyAqCitzdHJ1Y3Qg
Z3J1Yl9zbWJpb3NfZXBzMyAqCiBncnViX3NtYmlvc19nZXRfZXBzMyAodm9pZCkKIHsKICAgc3Rh
dGljIHN0cnVjdCBncnViX3NtYmlvc19lcHMzICplcHMgPSBOVUxMOwpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL3NtYmlvcy5oIGIvaW5jbHVkZS9ncnViL3NtYmlvcy5oCmluZGV4IDE1ZWMyNjBi
My4uMGRmYTdjMzQ4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvc21iaW9zLmgKKysrIGIvaW5j
bHVkZS9ncnViL3NtYmlvcy5oCkBAIC02NSw1ICs2NSw2IEBAIGV4dGVybiBzdHJ1Y3QgZ3J1Yl9z
bWJpb3NfZXBzICpncnViX21hY2hpbmVfc21iaW9zX2dldF9lcHMgKHZvaWQpOwogZXh0ZXJuIHN0
cnVjdCBncnViX3NtYmlvc19lcHMzICpncnViX21hY2hpbmVfc21iaW9zX2dldF9lcHMzICh2b2lk
KTsKIAogZXh0ZXJuIHN0cnVjdCBncnViX3NtYmlvc19lcHMgKkVYUE9SVF9GVU5DIChncnViX3Nt
Ymlvc19nZXRfZXBzKSAodm9pZCk7CitleHRlcm4gc3RydWN0IGdydWJfc21iaW9zX2VwczMgKmdy
dWJfc21iaW9zX2dldF9lcHMzICh2b2lkKTsKIAogI2VuZGlmIC8qICEgR1JVQl9TTUJJT1NfSEVB
REVSICovCi0tIAoyLjQyLjAKCg==
--000000000000692ba2060735747e
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000692ba2060735747e--

