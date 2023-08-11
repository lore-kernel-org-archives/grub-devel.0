Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 199B4C001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 22:23:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUaX5-0002Mz-7S; Fri, 11 Aug 2023 18:22:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qUaX2-0002Mp-PB
 for grub-devel@gnu.org; Fri, 11 Aug 2023 18:22:56 -0400
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qUaX0-0001IF-9F
 for grub-devel@gnu.org; Fri, 11 Aug 2023 18:22:55 -0400
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-6bd0c953fd9so2102124a34.3
 for <grub-devel@gnu.org>; Fri, 11 Aug 2023 15:22:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691792571;
 x=1692397371; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Hy/RqfyLBZACZ331q+m4UKtY22PqmnhFWg/5uITQlNk=;
 b=2emvSXMOcMhrLtpaRmeTLSXcIq1t2loMvkkq55R3NHrLSd1mnUmQSHns3QifAzn1+/
 KqlLowmXTGRgM0Jqc4cevkGnhEZ06ZstiDV9WDt3TZYoxfDBrNLfpqMNs6zzPFmeYrpO
 M1Nud8PEauH6MaVwZsWJHNv9w5iKCSnzfPSNa9QpUucTQI/wY8BaiiplZw2Z7xuFlNyY
 97PT+1TkSgRd/hg/o+fxl8XgsR04VPR6jWGUy9zkT98oPVZSSvxQmmF7KpRLCA1cUHU3
 YMHngOlZvqjQCv7/pCNjDdNVuC+8VjC78VcSyVjW5oAkhlUfLEp4xZpsXTdc/XhjZoqB
 tr3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691792571; x=1692397371;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Hy/RqfyLBZACZ331q+m4UKtY22PqmnhFWg/5uITQlNk=;
 b=OVb0wIO2sUZPKrwowszr5XuhBCxy308X/89V1WX154UmaV30cZe1Q9lKNcPHAqmeK6
 yoMpPZiF3gKOxxc959JFm0JjdyVcyhaR8IaKew1rIEwslfMQ4Lownpc4KwEFxS/gUPl6
 zeCHiB6RDmTdGy29WaSVlcboaL1ZZ0UJijeh/lYxjllLGy4kITHz0ME7za6q49BbHHZ3
 h2V1hwq0bcpb9nm9Uhj3JFHx7eRwIcqKUWqDPmd3lzRnMUr3JI+Gl/a1MlqPscsfUW26
 ENd530g+8nt2RapcQor7uGJu7ltzC14om3IrmWeFIp0nlPufHUASXK4vlgAxs0Tx6XUd
 InYA==
X-Gm-Message-State: AOJu0YzMFF7tTW0pS1qW+kCPLFWO4vQ8u+DYEmUifo/7Bba9kIPQygS5
 0R3/qI9faZ+jOSzbE2zR4XxMAYE0zF8Ho3nx6LM=
X-Google-Smtp-Source: AGHT+IENLPwfvlVbKtGOsOuED66ZdddiKNy6DuUR7s/qi1JPfdoNoaYGfjtkx4GD2qLam75yYK/S5A==
X-Received: by 2002:a05:6870:8549:b0:1be:f7d9:c0df with SMTP id
 w9-20020a056870854900b001bef7d9c0dfmr2830772oaj.10.1691792570963; 
 Fri, 11 Aug 2023 15:22:50 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 e4-20020a056870c34400b001bb7a3ab484sm2437906oak.16.2023.08.11.15.22.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Aug 2023 15:22:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [RFC PATCH] configure: Enable -fno-omit-frame-pointer for backtrace
 module
Date: Fri, 11 Aug 2023 17:22:25 -0500
Message-Id: <20230811222225.1647858-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=development@efficientek.com; helo=mail-ot1-x333.google.com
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

VGhlIGJhY2t0cmFjZSBtb2R1bGUgaXMgd3JpdHRlbiBhc3N1bWluZyB0aGF0IHRoZSBmcmFtZSBw
b2ludGVyIGlzIGluICVlYnAuCkJ5IGRlZmF1bHQsIC1PcyBvcHRpbWl6YXRpb24gbGV2ZWwgaXMg
dXNlZCwgd2hpY2ggZW5hYmxlcyB0aGUgZ2NjIG9wdGlvbgotZm9taXQtZnJhbWUtcG9pbnRlci4g
VGhpcyBicmVhayB0aGUgYmFja3RyYWNlIGZ1bmN0aW9uYWxpdHkuIEVuYWJsaW5nCnRoaXMgbWF5
IGNhdXNlIGFuIHVubm90aWNlYWJsZSBwZXJmb3JtYW5jZSBjb3N0IGFuZCB2aXJ0dWFsbHkgbm8g
c2l6ZQppbmNyZWFzZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+Ci0tLQpUaGUgYmFja3RyYWNlIGNvbW1hbmQgb24geDg2XzY0IGFu
ZCBwcm9iYWJseSBpMzg2IGlzIGJyb2tlbiBkdWUgdG8gdGhlCmFib3ZlIHJhdGlvbmFsZS4gSSd2
ZSBub3QgdmVyaWZpZWQsIGJ1dCBwcmVzdW1hYmx5IHRoZSBiYWNrdHJhY2UgdGhhdCB1c2VkCnRv
IGJlIHByaW50ZWQgZm9yIGFuIHVuaGFuZGxlZCBDUFUgZXhjZXB0aW9uIGlzIGFsc28gYnJva2Vu
LiBEbyBhbnkgZGlzdHJvcwpoYW5kbGUgdGhpcz8KCkNvbnNpZGVyaW5nIHRoYXQgKHRvIG15IGtu
b3dsZWRnZSkgbm8gb25lIGhhcyBjb21wbGFpbmVkIGFib3V0IHRoaXMgaW4gdGhlCm92ZXIgMTMg
eWVhcnMgdGhhdCAtT3MgaGFzIGJlZW4gdXNlZCwgaGFzIHRoaXMgY29kZSBhY3R1YWxseSBiZWVu
IHVzZWZ1bD8KSXMgaXQgd29ydGggZGlzYWJsaW5nIC1mb21pdC1mcmFtZS1wb2ludGVyPyBUaG91
Z2gsIEkgZG9uJ3Qgc2VlIG11Y2ggZG93bnNpZGUKcmlnaHQgbm93IGluIGRpc2FibGluZyBpdC4g
QWx0ZXJuYXRpdmVseSwgd2UgY291bGQgZGlzYWJsZS9yZW1vdmUgdGhlCmJhY2t0cmFjZSBjb2Rl
LiBJIHRoaW5rIGl0IHdvdWxkIGJlIG5pY2UgdG8ga2VlcCBpdCBhbmQgaGF2ZSBpdCB3b3JraW5n
LgoKTm93YWRheXMsIHByZXN1bWFibHkgUUVNVSBtYWtlcyB0aGUgR0RCIHN0dWIgcmFyZWx5IHVz
ZWQgYXMgSSBpbWFnaW5lIG1vc3QKYXJlIGRldmVsb3BpbmcgaW4gYSB2aXJ1YWwgbWFjaGluZS4g
QWxzbywgdGhlIEdEQiBzdHViIGRvZXMgbm90IHdvcmsgaW4gVUVGSQpzbyBpZiBhbnlvbmUgaXMg
dXNpbmcgaXQgb24gcmVhbCBoYXJkd2FyZSwgdGhleSBhcmUgZG9pbmcgc28gb24gcHJldHR5IG9s
ZAptYWNoaW5lcy4gVGhlIGxhY2sgb2YgYSBHREIgc3R1YiBkb2VzIG5vdCBzZWVtIHRvIGJlIGEg
cGFpbiBwb2ludCBiZWNhdXNlCm5vIG9uZSBoYXMgZ290IGl0IHdvcmtpbmcgb24gVUVGSS4KClRo
aXMgcGF0Y2ggZ2V0cyB0aGUgYmFja3RyYWNlIGNvbW1hbmQgd29ya2luZyBvbiB4ODZfNjQtZWZp
IGluIFFFTVUgZm9yIG1lLgpIb3dldmVyLCBpdCBoYW5ncyB3aGVuIHJ1biBvbiBteSBsYXB0b3Au
IE5vdCBzdXJlIHdoYXQncyBnb2luZyBvbiB0aGVyZS4KCkFsc28sIEkndmUgbm90aWNlZCB0aGF0
IHJlY2VudHMgYnVpbGRzIGhhdmUgY2F1c2VkIGEgYmlnIHNsb3cgZG93biBpbiB0aGUKYWxyZWFk
eSBzbG93IExVS1MgdW5sb2NrIGNvZGUgb24gcmVhbCBoYXJkd2FyZSwgYnV0IG5vdCBub3RpY2Vh
YmxlIGluIFFFTVUuCkl0IHNlZW1zIHRvIG9jY3VyIHdpdGggYW5kIHdpdGhvdXQgdGhpcyBwYXRj
aC4gSSBtZW50aW9uIHRoaXMgaWYgb3RoZXJzCndvdWxkIGJlIGludGVyZXN0ZWQgaW4gdGVzdGlu
ZyB0aGlzLgoKR2xlbm4KLS0tCiBjb25maWd1cmUuYWMgfCAxMyArKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBi
L2NvbmZpZ3VyZS5hYwppbmRleCAyNzhlNWE4MWY4MDUuLjU0NWNmNjljMjcyYSAxMDA2NDQKLS0t
IGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTAyMCw2ICsxMDIwLDE5IEBA
IGlmIHRlc3QgeCIkdGFyZ2V0X2NwdSIgPSB4c3BhcmM2NCA7IHRoZW4KICAgVEFSR0VUX0xERkxB
R1M9IiRUQVJHRVRfTERGTEFHUyAkZ3J1Yl9jdl90YXJnZXRfY2NfbW5vX3JlbGF4IgogZmkKIAor
IyBUaGUgYmFja3RyYWNlIG1vZHVsZSByZWxpZXMgb24gZnJhbWUgcG9pbnRlcnMgYW5kIHRoZSBk
ZWZhdWx0IG9wdGltaXphdGlvbgorIyBsZXZlbCwgLU9zLCBvbWl0cyB0aGVtLiBNYWtlIHN1cmUg
dGhleSBhcmUgZW5hYmxlZC4KK0FDX0NBQ0hFX0NIRUNLKFt3aGV0aGVyIC1mbm8tb21pdC1mcmFt
ZS1wb2ludGVyIHdvcmtzXSwgW2dydWJfY3ZfY2NfZm5vX29taXRfZnJhbWVfcG9pbnRlcl0sIFsK
KyAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtZm5vLW9taXQtZnJhbWUtcG9pbnRlciIKKyAgQUNf
Q09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11dKV0sCisgICAgICBbZ3J1
Yl9jdl9jY19mbm9fb21pdF9mcmFtZV9wb2ludGVyPXllc10sCisgICAgICBbZ3J1Yl9jdl9jY19m
bm9fb21pdF9mcmFtZV9wb2ludGVyPW5vXSkKK10pCisKK2lmIHRlc3QgIngkZ3J1Yl9jdl9jY19m
bm9fb21pdF9mcmFtZV9wb2ludGVyIiA9IHh5ZXM7IHRoZW4KKyAgVEFSR0VUX0NGTEFHUz0iJFRB
UkdFVF9DRkxBR1MgLWZuby1vbWl0LWZyYW1lLXBvaW50ZXIiCitmaQorCiAjIEJ5IGRlZmF1bHQs
IEdDQyA0LjQgZ2VuZXJhdGVzIC5laF9mcmFtZSBzZWN0aW9ucyBjb250YWluaW5nIHVud2luZAog
IyBpbmZvcm1hdGlvbiBpbiBzb21lIGNhc2VzIHdoZXJlIGl0IHByZXZpb3VzbHkgZGlkIG5vdC4g
R1JVQiBkb2Vzbid0IG5lZWQKICMgdGhlc2UgYW5kIHRoZXkganVzdCB1c2UgdXAgdml0YWwgc3Bh
Y2UuIFJlc3RvcmUgdGhlIG9sZCBjb21waWxlcgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
