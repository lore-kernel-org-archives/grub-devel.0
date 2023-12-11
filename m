Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D1359C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:43:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWG4-0005ch-F9; Sun, 10 Dec 2023 21:43:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWG1-0005bf-LT
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:42:58 -0500
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWG0-0006lo-0e
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:42:57 -0500
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-1f03d9ad89fso2778969fac.1
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262574; x=1702867374; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CHm45cUBz7MLcSUi9L+0lfTFjFfQNDPc91kFNaQA1LY=;
 b=cxTQug3WkWairXA66bAXLU9/JBOfL+LB6VhUP7oOSaSff+6c+peWIoVDfLxWp/5MdH
 rJsoH1EBmdL+J0LEji5H5UKNgajhHLHIDDxdp2JeoEbgXx6wVHyqqjaYCL1Ml3CVmAoS
 QGyv/TnRQrKkOL7nEJaZm0E6AzDtDka2XrKdhczo9XwLFrph1a3LI1TyIBD06JxoP6a9
 Qd0nvSQzrZG+rBJqPz0m4TQWLqVvnZD7Ml+XudkGTWyO60inG0p4i5t/Dl1Ku2nUl8Hb
 cQURusmGuBw4Rqtk4mWxIzdFLQXmv0TGQr6ZGFAHI1ajjGTEbK3CFW8nbUHwbfla81ts
 QH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262574; x=1702867374;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CHm45cUBz7MLcSUi9L+0lfTFjFfQNDPc91kFNaQA1LY=;
 b=Mms3D5HlkE/YQfRnF4h5xD0nDosvtPWQ2KlNcLiubQnTLOrkGDzV3RJmuWQXkeIb3f
 U+EEXnu0RWQ0CILb5E23RAc1gvg0EPD/ulB97O7bgrd/PbZvT+D3RjU+koY88w4sWZUN
 fQTuMPEhzu4ARi5c+P5VErETtPPft9dMXEeraIaUEUfM9dikSwTPeUIrN/lSq/Y+iyKT
 kksCucwT253u81wFat3hW3NucXMAJ4PsEmEUgW2jHyWeQYaWEOMc44xGDfcYGw3MyG33
 InnHBXRVy4uabt+bTdFHUzrD5J4eGp4wUmELwQhREusZuN7aJ1iWErxdChhIxPPT/bkt
 XhKw==
X-Gm-Message-State: AOJu0Yx7lp7M96xxggEFE4TNE/1klIkehECiQHmOTQjk/MjBXOmcpXv4
 fS/oer7SJMYYma5IJxd5wgsf243aTkSa8BDT5Tz0LpUW9WWJaEOL
X-Google-Smtp-Source: AGHT+IHS+vnVmUVBiFfJRmIG7O4+LyjDLbCBkoyIgriSHjtR1lYlqaB3kYymemGhYlYy4SnB1QB7v2DSfQLrd2dxEhE=
X-Received: by 2002:a05:6358:78a:b0:170:ddbe:d051 with SMTP id
 n10-20020a056358078a00b00170ddbed051mr103042rwj.59.1702262573598; Sun, 10 Dec
 2023 18:42:53 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:42:41 +0100
Message-ID: <CAEaD8JMqbyHxqcT3nk4_6K9Dq-6vnaU42NS1eJLscgPdpGHnbg@mail.gmail.com>
Subject: [PATCH 09/14] Rename HAVE_LIBZFS to USE_LIBZFS
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000044f59060c32e4ff"
Received-SPF: pass client-ip=2001:4860:4864:20::32;
 envelope-from=phcoder@gmail.com; helo=mail-oa1-x32.google.com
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

--000000000000044f59060c32e4ff
Content-Type: text/plain; charset="UTF-8"

HAVE_LIBZFS is defined by libzfs test and hence conflicts with manual definition
On NetBSD it ends up detecting zfs but not detecting nvpair and creates
confusion
Split them

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000044f59060c32e4ff
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0009-Rename-HAVE_LIBZFS-to-USE_LIBZFS.patch"
Content-Disposition: attachment; 
	filename="0009-Rename-HAVE_LIBZFS-to-USE_LIBZFS.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b6cto0>
X-Attachment-Id: f_lq0b6cto0

RnJvbSA1MjkxNzI1ZDZmNjRiNTkwZWU5MGQ1MWQxMTg3N2NjNTJkNTJlNzMzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMzoyNDozMCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDkvMTRdIFJlbmFtZSBIQVZFX0xJQlpGUyB0byBVU0VfTElCWkZTCgpIQVZFX0xJQlpGUyBpcyBk
ZWZpbmVkIGJ5IGxpYnpmcyB0ZXN0IGFuZCBoZW5jZSBjb25mbGljdHMgd2l0aCBtYW51YWwgZGVm
aW5pdGlvbgpPbiBOZXRCU0QgaXQgZW5kcyB1cCBkZXRlY3RpbmcgemZzIGJ1dCBub3QgZGV0ZWN0
aW5nIG52cGFpciBhbmQgY3JlYXRlcwpjb25mdXNpb24KU3BsaXQgdGhlbQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZmlndXJl
LmFjICAgICAgICAgICAgICAgICAgIHwgNiArKy0tLS0KIGdydWItY29yZS9vc2RlcC91bml4L2dl
dHJvb3QuYyB8IDQgKystLQogdXRpbC9nZXRyb290LmMgICAgICAgICAgICAgICAgIHwgNiArKyst
LS0KIDMgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBjMTk3NzljMTQuLjVl
NmU3ZDM3NyAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAt
MjAwOCwxMSArMjAwOCw5IEBAIGZpCiBpZiB0ZXN0IHgiJGxpYnpmc19leGN1c2UiID0geCA7IHRo
ZW4KICAgIyBXZSBuZWVkIGJvdGggbGliemZzIGFuZCBsaWJudnBhaXIgZm9yIGEgc3VjY2Vzc2Z1
bCBidWlsZC4KICAgTElCWkZTPSItbHpmcyIKLSAgQUNfREVGSU5FKFtIQVZFX0xJQlpGU10sIFsx
XSwKLSAgICAgICAgICAgIFtEZWZpbmUgdG8gMSBpZiB5b3UgaGF2ZSB0aGUgWkZTIGxpYnJhcnku
XSkKICAgTElCTlZQQUlSPSItbG52cGFpciIKLSAgQUNfREVGSU5FKFtIQVZFX0xJQk5WUEFJUl0s
IFsxXSwKLSAgICAgICAgICAgIFtEZWZpbmUgdG8gMSBpZiB5b3UgaGF2ZSB0aGUgTlZQQUlSIGxp
YnJhcnkuXSkKKyAgQUNfREVGSU5FKFtVU0VfTElCWkZTXSwgWzFdLAorICAgICAgICAgICAgW0Rl
ZmluZSB0byAxIGlmIFpGUyBsaWJyYXJ5IHNob3VsZCBiZSB1c2VkLl0pCiBmaQogCiBBQ19TVUJT
VChbTElCWkZTXSkKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyBi
L2dydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYwppbmRleCBjZGU4MjFlYjkuLjcxY2RmMmU4
NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jCisrKyBiL2dydWIt
Y29yZS9vc2RlcC91bml4L2dldHJvb3QuYwpAQCAtNTMsNyArNTMsNyBAQAogCiAjaW5jbHVkZSA8
Z3J1Yi9vc2RlcC9tYWpvci5oPgogCi0jaWYgZGVmaW5lZChIQVZFX0xJQlpGUykgJiYgZGVmaW5l
ZChIQVZFX0xJQk5WUEFJUikKKyNpZmRlZiBVU0VfTElCWkZTCiAjIGluY2x1ZGUgPGdydWIvdXRp
bC9saWJ6ZnMuaD4KICMgaW5jbHVkZSA8Z3J1Yi91dGlsL2xpYm52cGFpci5oPgogI2VuZGlmCkBA
IC0xNTgsNyArMTU4LDcgQEAgZ3J1Yl91dGlsX2ZpbmRfcm9vdF9kZXZpY2VzX2Zyb21fcG9vbG5h
bWUgKGNoYXIgKnBvb2xuYW1lKQogICBzaXplX3QgbmRldmljZXMgPSAwOwogICBzaXplX3QgZGV2
aWNlc19hbGxvY2F0ZWQgPSAwOwogCi0jaWYgZGVmaW5lZChIQVZFX0xJQlpGUykgJiYgZGVmaW5l
ZChIQVZFX0xJQk5WUEFJUikKKyNpZmRlZiBVU0VfTElCWkZTCiAgIHpwb29sX2hhbmRsZV90ICp6
cG9vbDsKICAgbGliemZzX2hhbmRsZV90ICpsaWJ6ZnM7CiAgIG52bGlzdF90ICpjb25maWcsICp2
ZGV2X3RyZWU7CmRpZmYgLS1naXQgYS91dGlsL2dldHJvb3QuYyBiL3V0aWwvZ2V0cm9vdC5jCmlu
ZGV4IDA4NjU4MTk5OC4uNzVhN2Q1ZjIxIDEwMDY0NAotLS0gYS91dGlsL2dldHJvb3QuYworKysg
Yi91dGlsL2dldHJvb3QuYwpAQCAtNDcsNyArNDcsNyBAQAogCiAjaW5jbHVkZSA8c3lzL3R5cGVz
Lmg+CiAKLSNpZiBkZWZpbmVkKEhBVkVfTElCWkZTKSAmJiBkZWZpbmVkKEhBVkVfTElCTlZQQUlS
KQorI2lmZGVmIFVTRV9MSUJaRlMKICMgaW5jbHVkZSA8Z3J1Yi91dGlsL2xpYnpmcy5oPgogIyBp
bmNsdWRlIDxncnViL3V0aWwvbGlibnZwYWlyLmg+CiAjZW5kaWYKQEAgLTQ1Niw3ICs0NTYsNyBA
QCBncnViX3V0aWxfYmlvc2Rpc2tfaXNfcHJlc2VudCAoY29uc3QgY2hhciAqb3NfZGV2KQogICBy
ZXR1cm4gcmV0OwogfQogCi0jaWZkZWYgSEFWRV9MSUJaRlMKKyNpZmRlZiBVU0VfTElCWkZTCiBz
dGF0aWMgbGliemZzX2hhbmRsZV90ICpfX2xpYnpmc19oYW5kbGU7CiAKIHN0YXRpYyB2b2lkCkBA
IC00NzgsNSArNDc4LDUgQEAgZ3J1Yl9nZXRfbGliemZzX2hhbmRsZSAodm9pZCkKIAogICByZXR1
cm4gX19saWJ6ZnNfaGFuZGxlOwogfQotI2VuZGlmIC8qIEhBVkVfTElCWkZTICovCisjZW5kaWYg
LyogVVNFX0xJQlpGUyAqLwogCi0tIAoyLjM5LjIKCg==
--000000000000044f59060c32e4ff
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000044f59060c32e4ff--

