Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B0BECCFA13
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:21:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvyq-0006ED-GI; Sat, 08 Nov 2025 22:20:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvye-0005rL-SZ
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:31 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyc-0002Ni-C9
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:27 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-64149f78c0dso2238761a12.3
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762658424;
 x=1763263224; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wSWURThG89Lxt1fnod35rv/WmT1nL+7FSQ5GP4KeWKM=;
 b=CqsU+CSyeoc1MGFnleq52+BkSL/RT86bE4DVgGycaP4wpYXT9Po1GgqPkeoeiqWTjJ
 sPkqvaatXwvtRGhdCeFmF0+JOIqfsAM6nLcboKIZ5Y7hN/m3qjMIfREwOyD0IwAcrUuQ
 a1CuQzxTZO1pKoomoLnh9fc31izIrQsX75cPvDhooq+5D4tUHnascZIfL+KCkXTCbmbD
 xYZuRY8zyAfXlSooy1cdm7i09qR/QpIxUMGsWZVN58S40rekGFTb3nc83RpywLZAeeJm
 fzbd7VgV3pD6eitd6ug83fJeo8Vn/KrTAlItrexMjZuehjftmKK8jLKBYdqM1avOAGOn
 d+xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762658424; x=1763263224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=wSWURThG89Lxt1fnod35rv/WmT1nL+7FSQ5GP4KeWKM=;
 b=Nt5Jbxm2Q1kRysTPdfX8dZcEkbTHXbdnlqgDdiEUT1wYk54SaJqqC0CoqwHEGTukIE
 F/FTY5lb2a3ZJiuneBUOGRMrj7anobSXx1TJjbJUTaGyVDeDEjX1B/aNP52orLeAfg6K
 Soev1FBDWl2j+lgy/C8WVYGwbfbCTjAT0Uxn07vqGldKB118GpI8X+ek94FLmn+DBU8/
 DkLQ9C9fGSNRQVh5Ryu/UoNMU9JbOR3s/3XX6NK/S72o+6C+d67hzmiPb5EOPCpua3IN
 ffxHCqHNEJF//86mH3j1d53IAgDRJI3SpXX9XDBmSlCzt0F4KvLsfKrNrFrmU4XWQC8R
 3ZzQ==
X-Gm-Message-State: AOJu0YzgdqnP2SLEDaH6eR1doQDvPT3kuaOPEiLjlUsVhZb2yKaItC+x
 BrC8iGAglczLolfofpxky98TsgElxXqDOTXLPIj2lhry98C+gK0l2WYGuv4Zfir5Q19miwxysH8
 9gSc=
X-Gm-Gg: ASbGncsaJhkW+4fC8t5RCNHuYbZ4vDlvnGtrjDU0eOOPO+x1pYKwH2iJ4M7xkqQj+Lf
 PZT+cv4Dv8Bz3KYtc5wtdYU3zd+/ziDsA96VhvfB1qP5rYaP2Ro5V3cIEqWl+r9sgq4AUY7QcLB
 iL8uY+DLaLl08UQDdK/fS+v2+54WQFoKeOqLfEGCzB10QAdMfCQaIdZLdPCNsFMkGh5YpXW9d98
 ym6BCi+aXouEpNYs5QihT/zcAEnV4EgC979fjGHg5+hJqPpIGcqkBUdtzUgOgJznZhVCTIoFYv2
 7RtJAL4GPIdEbtfDf0GX8bsWoOn5UXgaGQmPjeD0cxo/p2HfEaXORhSVCjN1LHVfYuWF7L7xRru
 EAK9HgjKqFvYWd7BSPxsYW4HrEE8oRNOT1u1gyILHtQmvFG3H6wbQYQHhMW0OE5f+iNgoZjXtXU
 fpOTJjKg+B8ZEEV/Sw1MTvaZZN/aQGV592/vk=
X-Google-Smtp-Source: AGHT+IEpdAU4ye0UwggES8wMHuUVN/fDD59y775+RbsectL8Nr5IhA1dFfAmENsKhJoWAJlWYTzwnw==
X-Received: by 2002:a17:907:86a6:b0:b3e:c7d5:4cbb with SMTP id
 a640c23a62f3a-b72e05626bemr309606966b.35.1762658424529; 
 Sat, 08 Nov 2025 19:20:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbcea8csm688092366b.8.2025.11.08.19.20.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:20:24 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] tests/erofs_test: Only test and set labels if supported
 by erofs-utils
Date: Sat,  8 Nov 2025 21:20:07 -0600
Message-Id: <528a6de20462bcb72240821fe61a7eee1fb949c1.1762657969.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762657969.git.development@efficientek.com>
References: <cover.1762657969.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

U3VwcG9ydCBmb3Igc2V0dGluZyB0aGUgbGFiZWwgb2YgYW4gZXJvZnMgdm9sdW1lIHdhcyBhZGRl
ZCBpbiB2ZXJzaW9uIDEuNgpvZiBlcm9mcy11dGlscy4gSG93ZXZlciwgY3VycmVudCBEZWJpYW4g
MTIgaGFzIHZlcnNpb24gMS41LiBUaGlzIGNhdXNlcwp0aGUgZXJvZnMgZmlsZXN5c3RlbSB0ZXN0
cyB0byBmYWlsIHdoZW4gdHJ5aW5nIHRvIGNyZWF0ZSBhIHZvbHVtZSB3aXRoIGEKbGFiZWwuIENo
ZWNrIHZlcnNpb24gb2YgbWtmcy5lcm9mcyBhbmQgaWYgaXRzIDEuNiBvciBhYm92ZSBzZXQgdGhl
IGxhYmVsLApvdGhlcndpc2UgZG8gbm90IGFuZCBkaXNhYmxlIHRoZSBsYWJlbCBjaGVjay4KClNp
Z25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+
Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDE4ICsrKysrKysrKysrKy0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1m
cy10ZXN0ZXIuaW4KaW5kZXggZjgzYWY2NTJmNmNjLi4zN2Y1NGZhYmU4ZjEgMTAwNjQ0Ci0tLSBh
L3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgpAQCAtNTk1LDYgKzU5NSwxMiBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIk
TUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJeCJjcGlvXyIqIHwgeCJ0
YXJmcyIgfCB4InNxdWFzaDRfIiogfCB4Im1pbml4IiB8IHgibWluaXgyIiBcCiAJCSAgICB8IHgi
bWluaXgzIiB8IHhyZWlzZXJmc19vbGQpCiAJCSAgICBOT0ZTTEFCRUw9eTs7CisJCXgiZXJvZnNf
IiopCisJCSAgICBWRVI9JChta2ZzLmVyb2ZzIDI+L2Rldi9udWxsIHwgaGVhZCAtbjEgfCAocmVh
ZCBfIFY7IGVjaG8gJFYpKQorCQkgICAgaWYgWyAiJChlY2hvIC1lICIke1ZFUn1cbjEuNiIgfCBz
b3J0IC1WIHwgaGVhZCAtbjEpIiAhPSAiMS42IiBdOyB0aGVuCisJCQlOT0ZTTEFCRUw9eQorCQkJ
dW5zZXQgRlNMQUJFTAorCQkgICAgZmk7OwogCSAgICBlc2FjCiAKIAkgICAgUERJUkNPTVBOVU09
MjEwCkBAIC0xMTIxLDE2ICsxMTI3LDE2IEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRN
SU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgZWNobyBta3NxdWFz
aGZzICIkTUFTVEVSIiAiJHtGU0lNQUdFUH0wLmltZyIgLWFsd2F5cy11c2UtZnJhZ21lbnRzIC1j
b21wICIke2ZzL3NxdWFzaDRfL30iIC1iICRCTEtTSVpFCiAJCSAgICBta3NxdWFzaGZzICIkTUFT
VEVSIiAiJHtGU0lNQUdFUH0wLmltZyIgLWFsd2F5cy11c2UtZnJhZ21lbnRzIC1jb21wICIke2Zz
L3NxdWFzaDRfL30iIC1iICRCTEtTSVpFIDs7CiAJCXgiZXJvZnNfY29tcGFjdCIpCi0JCQllY2hv
IG1rZnMuZXJvZnMgLUVmb3JjZS1pbm9kZS1jb21wYWN0IC1MICIkRlNMQUJFTCIgIiR7RlNJTUFH
RVB9MC5pbWciICIkTU5UUE9JTlRSVyIKLQkJCW1rZnMuZXJvZnMgLUVmb3JjZS1pbm9kZS1jb21w
YWN0IC1MICIkRlNMQUJFTCIgIiR7RlNJTUFHRVB9MC5pbWciICIkTU5UUE9JTlRSVyIKKwkJCWVj
aG8gbWtmcy5lcm9mcyAtRWZvcmNlLWlub2RlLWNvbXBhY3QgJHtGU0xBQkVMOistTCAiJEZTTEFC
RUwifSAiJHtGU0lNQUdFUH0wLmltZyIgIiRNTlRQT0lOVFJXIgorCQkJbWtmcy5lcm9mcyAtRWZv
cmNlLWlub2RlLWNvbXBhY3QgJHtGU0xBQkVMKy1MICIkRlNMQUJFTCJ9ICIke0ZTSU1BR0VQfTAu
aW1nIiAiJE1OVFBPSU5UUlciCiAJCQk7OwogCQl4ImVyb2ZzX2V4dGVuZGVkIikKLQkJCWVjaG8g
bWtmcy5lcm9mcyAtRWZvcmNlLWlub2RlLWV4dGVuZGVkIC1MICIkRlNMQUJFTCIgIiR7RlNJTUFH
RVB9MC5pbWciICIkTU5UUE9JTlRSVyIKLQkJCW1rZnMuZXJvZnMgLUVmb3JjZS1pbm9kZS1leHRl
bmRlZCAtTCAiJEZTTEFCRUwiICIke0ZTSU1BR0VQfTAuaW1nIiAiJE1OVFBPSU5UUlciCisJCQll
Y2hvIG1rZnMuZXJvZnMgLUVmb3JjZS1pbm9kZS1leHRlbmRlZCAke0ZTTEFCRUwrLUwgIiRGU0xB
QkVMIn0gIiR7RlNJTUFHRVB9MC5pbWciICIkTU5UUE9JTlRSVyIKKwkJCW1rZnMuZXJvZnMgLUVm
b3JjZS1pbm9kZS1leHRlbmRlZCAke0ZTTEFCRUwrLUwgIiRGU0xBQkVMIn0gIiR7RlNJTUFHRVB9
MC5pbWciICIkTU5UUE9JTlRSVyIKIAkJCTs7CiAJCXgiZXJvZnNfY2h1bmsiKQotCQkJZWNobyBt
a2ZzLmVyb2ZzIC0tY2h1bmtzaXplPTEwNDg1NzYgLUwgIiRGU0xBQkVMIiAiJHtGU0lNQUdFUH0w
LmltZyIgIiRNTlRQT0lOVFJXIgotCQkJbWtmcy5lcm9mcyAtLWNodW5rc2l6ZT0xMDQ4NTc2IC1M
ICIkRlNMQUJFTCIgIiR7RlNJTUFHRVB9MC5pbWciICIkTU5UUE9JTlRSVyIKKwkJCWVjaG8gbWtm
cy5lcm9mcyAtLWNodW5rc2l6ZT0xMDQ4NTc2ICR7RlNMQUJFTCstTCAiJEZTTEFCRUwifSAiJHtG
U0lNQUdFUH0wLmltZyIgIiRNTlRQT0lOVFJXIgorCQkJbWtmcy5lcm9mcyAtLWNodW5rc2l6ZT0x
MDQ4NTc2ICR7RlNMQUJFTCstTCAiJEZTTEFCRUwifSAiJHtGU0lNQUdFUH0wLmltZyIgIiRNTlRQ
T0lOVFJXIgogCQkJOzsKIAkJeCJiZnMiKQogCQkgICAgc2xlZXAgMQotLSAKMi4zNC4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
