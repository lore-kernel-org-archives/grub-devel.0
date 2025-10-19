Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DB24CCD183
	for <grub-devel@archiver.kernel.org>; Sun, 19 Oct 2025 13:47:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vATkJ-00042i-PO; Sun, 19 Oct 2025 09:46:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vATkG-000404-De
 for grub-devel@gnu.org; Sun, 19 Oct 2025 09:46:49 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vATkE-0008TS-1q
 for grub-devel@gnu.org; Sun, 19 Oct 2025 09:46:48 -0400
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-87c1cc5a75bso41491356d6.3
 for <grub-devel@gnu.org>; Sun, 19 Oct 2025 06:46:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760881604; x=1761486404; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=dU8XuQm//icO+jSowy4uPPEueV0MHfXhKKGIlaceHB0=;
 b=fIgWnO20NU2ViB0xMhiq2EzqZ1E3Rd7R+9y1KgTWwUGynABvHDJ3z4oYugUwX5OQ7T
 7pP5zjmxubJEmE1SZQCEVaCBpTUWsnu4Xagqc2UpqCXApAdbJr6Byv6Y1OK5kYD0cUvj
 4WIIM3jcn9mLFwQNpVRfJDV9A5tbbU34VgiA2oEzfvfJhNf4GaYovsZFmvWaMomSpj/N
 Fy94KJ51J3rfaUKwHEGHzp0rtrBC59DrpSkEu5SoVV1bzZWTN5fzTJs4dGv99cB3nW+9
 xj8AIkcoq8RXbtaJ6QuvsbAApVRHQ8PRKY1J+3K/8chm3zEKTezj9nTa3JvPe9gW9MSs
 CVtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760881604; x=1761486404;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dU8XuQm//icO+jSowy4uPPEueV0MHfXhKKGIlaceHB0=;
 b=psjm8sLf/aFnpXv3u+JbWzfJk88jzXYTS+LnFmgkJ+3XGw02yFdgb/249c7FpM+TLc
 s6MLBznXMp22QMZaunI8u45uO0UFX06+DoJDncM4u03CzkoAp1qigtqEGg4j+hlVZTzx
 dJrmmlkR5J9ehJPsbw6mMe16B8JD1paUMGuI7u7Bpe4FdzZtn7qxBA3r69kVADBdNKlb
 7cgthTZfsiegMbbAEJC0R7cNYdztLTGIRCQKYANAyKhA3w0xZMpcnjhpLakc7XsvNgq6
 rQr9+v3s/yx2eai5T7uV83IoJc2+R5vO1QwbDCDIyxec90V4Ty5/BO0cNSeqWLsaPGEu
 hppg==
X-Gm-Message-State: AOJu0YwMx4ZvP5Hb0tUZxIUTp3X+mf9BBlZtM9LF6mtBpq4ufi+UYypm
 WeUwKUQPxyikm/6b9k1ChtnJuovsLnOmDTmBV49PSULTJfvEP0bI/VexQHvfxJp7
X-Gm-Gg: ASbGncuCEp08QJuWY1RAf+UmIjEGGfPlg4m1BsFy/Nm0a7zn1d7Lb3sXUHdMUxydg55
 Uidi+IXhgs6N/WmHTiMX7Ik+xYG0cxwVj+WlyvAUbUgptBrc9eev7dA14/vQqJZeKtURw9G4VM4
 5cQ0QLDTx4wtUOuQyUEv4cgF3lUYp+h/Yrm9DgBBMsVsrAXmTxGrvJ1CPTylE39zM5xgMR5qTha
 9hbHQukzqsUpL9u3ewK+HBxNUL2MhQ0huRDzXrZjy6yBtU7d/I8YFvRFPGEnHe+Jhn2Yaz4UtuM
 k6fS8kwyeJt9tBGwVn7KbgaX477213lyGJ3jL06LhpBBDI/9RVjhk8gptEKe3L9TpP18oCtp81+
 8b97VIKXLX/suZVzqPX8ttXTNMXWh2psxrSapLA6ICDo+IPs58esCFne/VE97U4DaIPwP09F0oR
 HsPI9lzdqx0MRkmMzjHD9T7tLajjRREMTorV+do4ohAuHGRTo9blNmcxaP+SrqKouHwYuRtrckQ
 2OoAEACYEb5GKw3LMtJ
X-Google-Smtp-Source: AGHT+IFrxIcvAYzfCuAcY9ftJldnZUqBPJbFyyq3Aip6Kmo+v1UyrjYNEsGeLF01OEAOcKFA7Lv//Q==
X-Received: by 2002:ad4:5ecb:0:b0:766:3902:b9ca with SMTP id
 6a1803df08f44-87c20578850mr165104176d6.25.1760881603989; 
 Sun, 19 Oct 2025 06:46:43 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4e8ab0c3f92sm35384701cf.22.2025.10.19.06.46.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 19 Oct 2025 06:46:42 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH] docs: Document lsmemregions and memtools commands.
Date: Sun, 19 Oct 2025 08:46:20 -0500
Message-ID: <20251019134620.47849-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIGRvY3VtZW50YXRpb24gb2YgdGhlIG5ldyBsc21lbXJlZ2lvbnMgY29tbWFuZCBhcyB3ZWxs
IGFzCmRvY3VtZW50aW5nIHRoZSBleGlzdGluZyBtZW10b29scyBtb2R1bGUgY29tbWFuZHMuCgpT
aWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBk
b2NzL2dydWIudGV4aSB8IDQwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAyNWU2MDJhNTYu
Ljk1MTNiNWNjZCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRl
eGkKQEAgLTUyODEsNyArNTI4MSw4IEBAIGVuZm9yY2VkIChAcHhyZWZ7TG9ja2Rvd259KS4KIEBu
b2RlIG1lbXRvb2xzX21vZHVsZQogQHNlY3Rpb24gbWVtdG9vbHMKIFRoaXMgbW9kdWxlIHByb3Zp
ZGVzIHN1cHBvcnQgZm9yIEdSVUIgZGV2ZWxvcG1lbnQgLyBkZWJ1Z2dpbmcgY29tbWFuZHMKLUBj
b21tYW5ke2xzbWVtfSwgQGNvbW1hbmR7bHNmcmVlbWVtfSwgYW5kIEBjb21tYW5ke3N0cmVzc19i
aWdfYWxsb2NzfS4KK0Bjb21tYW5ke2xzbWVtfSwgQGNvbW1hbmR7bHNmcmVlbWVtfSwgQGNvbW1h
bmR7bHNtZW1yZWdpb25zfSwgYW5kCitAY29tbWFuZHtzdHJlc3NfYmlnX2FsbG9jc30uCiAKIEBu
b2RlIG1pbmljbWRfbW9kdWxlCiBAc2VjdGlvbiBtaW5pY21kCkBAIC02NjI2LDcgKzY2MjcsMTAg
QEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBjb21tYW5kIEBjb21tYW5k
e2hlbHB9CiAqIGxvb3BiYWNrOjogICAgICAgICAgICAgICAgICAgIE1ha2UgYSBkZXZpY2UgZnJv
bSBhIGZpbGVzeXN0ZW0gaW1hZ2UKICogbHM6OiAgICAgICAgICAgICAgICAgICAgICAgICAgTGlz
dCBkZXZpY2VzIG9yIGZpbGVzCiAqIGxzZm9udHM6OiAgICAgICAgICAgICAgICAgICAgIExpc3Qg
bG9hZGVkIGZvbnRzCisqIGxzZnJlZW1lbTo6ICAgICAgICAgICAgICAgICAgIExpc3QgZnJlZSBt
ZW1vcnkgYmxvY2tzCisqIGxzbWVtcmVnaW9uczo6ICAgICAgICAgICAgICAgIExpc3QgbWVtb3J5
IHJlZ2lvbnMKICogbHNtb2Q6OiAgICAgICAgICAgICAgICAgICAgICAgU2hvdyBsb2FkZWQgbW9k
dWxlcworKiBsc21lbTo6ICAgICAgICAgICAgICAgICAgICAgICBMaXN0IGZyZWUgYW5kIGFsbG9j
YXRlZCBtZW1vcnkgYmxvY2tzCiAqIG1kNXN1bTo6ICAgICAgICAgICAgICAgICAgICAgIENvbXB1
dGUgb3IgY2hlY2sgTUQ1IGhhc2gKICogbW9kdWxlOjogICAgICAgICAgICAgICAgICAgICAgTG9h
ZCBtb2R1bGUgZm9yIG11bHRpYm9vdCBrZXJuZWwKICogbXVsdGlib290OjogICAgICAgICAgICAg
ICAgICAgTG9hZCBtdWx0aWJvb3QgY29tcGxpYW50IGtlcm5lbApAQCAtNjY1NCw2ICs2NjU4LDcg
QEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBjb21tYW5kIEBjb21tYW5k
e2hlbHB9CiAqIHNsZWVwOjogICAgICAgICAgICAgICAgICAgICAgIFdhaXQgZm9yIGEgc3BlY2lm
aWVkIG51bWJlciBvZiBzZWNvbmRzCiAqIHNtYmlvczo6ICAgICAgICAgICAgICAgICAgICAgIFJl
dHJpZXZlIFNNQklPUyBpbmZvcm1hdGlvbgogKiBzb3VyY2U6OiAgICAgICAgICAgICAgICAgICAg
ICBSZWFkIGEgY29uZmlndXJhdGlvbiBmaWxlIGluIHNhbWUgY29udGV4dAorKiBzdHJlc3NfYmln
X2FsbG9jczo6ICAgICAgICAgICBTdHJlc3MgdGVzdCBsYXJnZSBtZW1vcnkgYWxsb2NhdGlvbnMK
ICogdGVzdDo6ICAgICAgICAgICAgICAgICAgICAgICAgQ2hlY2sgZmlsZSB0eXBlcyBhbmQgY29t
cGFyZSB2YWx1ZXMKICogdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQ6OiAgICAgSW5pdGlhbGl6ZSB0
aGUgVFBNMiBrZXkgcHJvdGVjdG9yCiAqIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhcjo6ICAgIENs
ZWFyIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IKQEAgLTc3MzgsNiArNzc0MywzMSBAQCBMaXN0IGxv
YWRlZCBmb250cy4KIEBlbmQgZGVmZm4KIAogCitAbm9kZSBsc21lbQorQHN1YnNlY3Rpb24gbHNt
ZW0KKworQGRlZmZuIENvbW1hbmQgbHNtZW0KK0xpc3QgZnJlZSBhbmQgYWxsb2NhdGVkIG1lbW9y
eSBibG9ja3MuCitAZW5kIGRlZmZuCisKKworQG5vZGUgbHNmcmVlbWVtCitAc3Vic2VjdGlvbiBs
c2ZyZWVtZW0KKworQGRlZmZuIENvbW1hbmQgbHNmcmVlbWVtCitMaXN0IGZyZWUgbWVtb3J5IGJs
b2Nrcy4KK0BlbmQgZGVmZm4KKworCitAbm9kZSBsc21lbXJlZ2lvbnMKK0BzdWJzZWN0aW9uIGxz
bWVtcmVnaW9ucworCitAZGVmZm4gQ29tbWFuZCBsc21lbXJlZ2lvbnMKK1ByaW50cyBtZW1vcnkg
cmVnaW9uIGdlbmVyYWwgaW5mb3JtYXRpb24gaW5jbHVkaW5nIHNpemUsIG51bWJlciBvZgorYmxv
Y2tzLCBhbmQgdG90YWwgZnJlZSAvIHRvdGFsIGFsbG9jYXRlZCBtZW1vcnkgcGVyIHJlZ2lvbi4K
K0BlbmQgZGVmZm4KKworCiBAbm9kZSBsc21vZAogQHN1YnNlY3Rpb24gbHNtb2QKIApAQCAtODM4
Niw2ICs4NDE2LDE0IEBAIHdpbGwgbm90IGJlIHNob3duIGltbWVkaWF0ZWx5LgogQGVuZCBkZWZm
bgogCiAKK0Bub2RlIHN0cmVzc19iaWdfYWxsb2NzCitAc3Vic2VjdGlvbiBzdHJlc3NfYmlnX2Fs
bG9jcworCitAZGVmZm4gQ29tbWFuZCBzdHJlc3NfYmlnX2FsbG9jcworU3RyZXNzIHRlc3QgbGFy
Z2UgbWVtb3J5IGFsbG9jYXRpb25zLgorQGVuZCBkZWZmbgorCisKIEBub2RlIHRlc3QKIEBzdWJz
ZWN0aW9uIHRlc3QKIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
