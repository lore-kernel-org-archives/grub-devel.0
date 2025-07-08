Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3EFBC83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:00:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFLU-0005jy-Jy; Tue, 08 Jul 2025 16:55:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZEVg-0007wr-Ls
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:01:51 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZEVb-0003hR-VP
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:01:47 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-54d98aa5981so6360685e87.0
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 13:01:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752004901; x=1752609701; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=4jVD/JM6nbZmisupm8f4fM+fHMvhEGOWf/ObBNifT+M=;
 b=NeDsXQhxtM7qNTi+0/boKKD8mV3XuS58QZ1uikZGnN29Zgs6sjMImEqD0gL/Ye6wa0
 p+1vXgA0ANoJxapPtyxRtJhNaxLsn2sRUpHzP93XBf+BgxpActcK95mUny4cfDzpfwTn
 GhpSIaPtvEwxe4XX51QKlldvRYVnBTTwLVVC/G1sB16uRfAaTGUaXuZgdx54CoyvWSay
 sIR935HxnpYvzoaOKfICIkC2H96AOhsYZNTDl3ZZWgKVQANlMJ8u3KtHRw8sLv1b5R2+
 I4l38oftedlbPb2vuTXHMJfVdpEfE+4ly60gco8FApIhtQqY6e5bi/nnCTDf0OEGPYjn
 mKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752004901; x=1752609701;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=4jVD/JM6nbZmisupm8f4fM+fHMvhEGOWf/ObBNifT+M=;
 b=oXD6p38i0QOPaX/rAzppd4qbHF63+MbpkUsAkLJc2r796IWlGMv5tohnGYqPGmItR2
 qxWZMUi+G8Ut24nLc2SVgSdkWKhTBcOsZEXJaSfatFd3xMa2b6S6oQij22WtaeIGetS9
 EzrnSiyp3xwNdiACHgQ/L5TWJGW9TQwazCSgyPhfmcgAVm2PWCphOlIgFZ13U5GmxHnE
 28NoeeZOeBrk8eDU3aGXCAdhiPZJcJ3H0EvzYKN+QVbBHJWy2VEeKpLfX0ipSANSUGFO
 5KDWV5MxsMVIOKqkMBjngcUQ1aKrUb8VmeD332BCBUY4HHZotKdMJBnBWtS4F4M5Pmu4
 5p6w==
X-Gm-Message-State: AOJu0YzTItrScyflSO0ebeWQlPgCTz29vcNlU+fHn6i6adSU5YaIwQ25
 kJAVXE0p+kZu/By+TpjnKj5hCtrUAhXn4DWp6xd8G6JU31iJztU+6Kv9iQsJ9zewK75oitdmsca
 aiR9a
X-Gm-Gg: ASbGnctszSrGNXy3UNiP2WvmTBuuBw+puvuD04eTc+hys1o+hoL/Y+AWZkaSznuEMAf
 o+5/h9cWEs1Mcvauu5q3Dn/5yUEnxn9suBkyP4FOe8S9aHe95SQOcIFbbg4ziAi6Uj+YOs+zM5J
 uDU+J5n0TlVL3PNcHxV2FKrB6HpB3c10luyXD2Q8ZpWQ54/ljbKSNYvRCwZxOMmB+yn5SHsNw5e
 Wszk7h5FWLJBYGmw6nHuJXI5BFqmjFywrYtwh317qoSjOR/RaFrUyXukQzKodiCEHlk0ogpv6or
 8DMSSWbhpnkFQla0T2Lj4ZaWawoFReMbSZ7ioJprnrxG7kxEeyjVquXWr5NjPLDxA6kEzBH+s39
 x680mbi0r/DyrnIzi
X-Google-Smtp-Source: AGHT+IEq3saZcO09HgoyyxIHaVfskSjILxGrrYRDVAi3CQIYP4C3nEUrTAfBJdPmMmMnOZ78Y3/GpA==
X-Received: by 2002:a05:6000:420d:b0:3a3:7baf:f06a with SMTP id
 ffacd0b85a97d-3b497029578mr11854670f8f.37.1751963498984; 
 Tue, 08 Jul 2025 01:31:38 -0700 (PDT)
Received: from localhost (111-240-155-114.dynamic-ip.hinet.net.
 [111.240.155.114]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23c8a5051adsm99701665ad.40.2025.07.08.01.31.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 01:31:38 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/7] TPM2 PCR Capping
Date: Tue,  8 Jul 2025 16:31:28 +0800
Message-ID: <20250708083135.14809-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=glin@suse.com; helo=mail-lf1-x135.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rm9yIHVzZXJzIHdobyByZXF1aXJlIGEgc2VhbGVkIGtleSB0byBiZSB1bnNlYWxhYmxlIG9ubHkg
b25jZSBwZXIgYm9vdApwcm9jZXNzLCBhIHN0cmFpZ2h0Zm9yd2FyZCB0ZWNobmlxdWUgaW52b2x2
ZXMgImNhcHBpbmciIHRoZSBrZXkgYnkKZXh0ZW5kaW5nIHRoZSBhc3NvY2lhdGVkIFBDUnMuIFRo
aXMgcGF0Y2ggc2V0IGludHJvZHVjZXMgUENSIGNhcHBpbmcKc3VwcG9ydCBmb3IgdGhlIFRQTTIg
a2V5IHByb3RlY3RvciwgYWxsb3dpbmcgdXNlcnMgdG8gc2VsZWN0IHNwZWNpZmljClBDUnMgdG8g
ZXh0ZW5kIGltbWVkaWF0ZWx5IGFmdGVyIHRoZSBrZXkgaXMgdW5zZWFsZWQuCgpHYXJ5IExpbiAo
Nyk6CiAgdHNzMjogQWRkIFRQTTJfUENSX0V2ZW50IGNvbW1hbmQKICB0c3MyOiBJbnRyb2R1Y2Ug
Z3J1Yl90Y2cyX2NhcF9wY3IoKQogIHRzczI6IEltcGxlbWVudCBncnViX3RjZzJfY2FwX3Bjcigp
IGZvciBFRkkKICB0c3MyOiBJbXBsZW1lbnQgZ3J1Yl90Y2cyX2NhcF9wY3IoKSBmb3IgaWVlZTEy
NzUKICB0c3MyOiBJbXBsZW1lbnQgZ3J1Yl90Y2cyX2NhcF9wY3IoKSBmb3IgRU1VCiAgdHBtMl9r
ZXlfcHJvdGVjdG9yOiBTdXBwb3J0IFBDUiBjYXBwaW5nCiAgdGVzdHMvdHBtMl9rZXlfcHJvdGVj
dG9yX3Rlc3Q6IEFkZCBhIHRlc3QgZm9yIFBDUiBDYXBwaW5nCgogZG9jcy9ncnViLnRleGkgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgMjAgKysrKystCiBncnViLWNvcmUvY29tbWFu
ZHMvaWVlZTEyNzUvaWJtdnRwbS5jICAgICAgICAgfCA1MiArLS0tLS0tLS0tLS0tLS0KIC4uLi9j
b21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMgICAgICB8IDU2ICsrKysrKysrKysr
KysrKy0KIGdydWItY29yZS9saWIvZWZpL3RjZzIuYyAgICAgICAgICAgICAgICAgICAgICB8IDQx
ICsrKysrKysrKysrKwogZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICAgICAg
ICAgIHwgNjYgKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaCAg
ICAgICAgICAgICAgICAgICAgIHwgIDUgKysKIGdydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5j
ICAgICAgICAgICAgICAgICB8IDE5ICsrKysrKwogZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmMgICAgICAgICAgICAgICAgIHwgNTEgKysrKysrKysrKysrKysKIGdydWItY29yZS9saWIvdHNz
Mi90cG0yX2NtZC5oICAgICAgICAgICAgICAgICB8ICA3ICsrCiBncnViLWNvcmUvbGliL3RzczIv
dHNzMl9tdS5jICAgICAgICAgICAgICAgICAgfCAxOCArKysrKwogZ3J1Yi1jb3JlL2xpYi90c3My
L3RzczJfbXUuaCAgICAgICAgICAgICAgICAgIHwgIDQgKysKIGdydWItY29yZS9saWIvdHNzMi90
c3MyX3N0cnVjdHMuaCAgICAgICAgICAgICB8ICA3ICsrCiBncnViLWNvcmUvbGliL3RzczIvdHNz
Ml90eXBlcy5oICAgICAgICAgICAgICAgfCAgMSArCiBncnViLWNvcmUvbm9ybWFsL21haW4uYyAg
ICAgICAgICAgICAgICAgICAgICAgfCAgMiArLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5o
ICAgICAgICAgICAgICAgICAgIHwgIDUgKysKIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0
LmluICAgICAgICAgICAgICB8IDY1ICsrKysrKysrKysrKysrKysrKwogMTYgZmlsZXMgY2hhbmdl
ZCwgMzY1IGluc2VydGlvbnMoKyksIDU0IGRlbGV0aW9ucygtKQoKLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
