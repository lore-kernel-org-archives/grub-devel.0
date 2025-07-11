Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 241A4C8303C
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 09:20:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua9vB-000697-WD; Fri, 11 Jul 2025 05:19:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua9up-00064w-B8
 for grub-devel@gnu.org; Fri, 11 Jul 2025 05:19:45 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua9ul-0003Hb-Aq
 for grub-devel@gnu.org; Fri, 11 Jul 2025 05:19:34 -0400
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4537edf2c3cso19673815e9.3
 for <grub-devel@gnu.org>; Fri, 11 Jul 2025 02:19:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752225568; x=1752830368; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+GoDyfTWirSjTFWD+elwy51cbvG50fsQ32QdS7QB6Po=;
 b=Cy0wakxk7NSorfDkfAJzDstO4Msdu1WHOa3hTp48mE3na1eWpGKcf2AVtSy9Kvz1ZR
 YG6c5IS3B3YpY9nDtRmMBlNmLMg6eiTmtNsNeSuq+A0e5Xo7LARVQJAGyD1JXvVb61MT
 bvPkM12hv0WBygp+0cl7fWqPHOuGnU0IotF2rqzQ372eWp8YljzX8qkRHp9mMzVc1bh2
 2cbSCSt0GVZiTMmhYEVeuywhPBGKZUL0zRP2z9dtWc/eXv3XJyYUKMXwzxoZoX+8MNYI
 Jj7VFUy2gB+9hXG2UfbQqwJWhksCgQjnmOJHplS6NO2sLyDqOFLBP2wDC0V9FHc+KnFA
 3cqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752225568; x=1752830368;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+GoDyfTWirSjTFWD+elwy51cbvG50fsQ32QdS7QB6Po=;
 b=FDChZc0CpVW5x1fLWadLXo/anwjBNX+ueKomX+/C0WgoDRFMwJ4SwIx3cI0kaKPJX/
 SLPUW0KutsFPHjqvOd4gTh9wSOxsZvHudXAkEHHwXu/EhbnQDCBDj5tNJbp3IzzM3EED
 SAMWomgjJzVF/dZrwQ839zrltXAOYcET7Iso3S13gvjHE6eYm60F9PYAedYBgQGUNbV2
 wvkgofP6mQuR1cdV2i1OW9PDnni6bYiQtg3w579ohh2jU5G+4wUBcSnmB5UzVzYZJjiv
 KRZrqHXt8uCmWwZBlc+ioP2I+CEIqiT2Ol6GV8IDgUb06XEbGbm/N78wRuPKtLYDYyyI
 pnkA==
X-Gm-Message-State: AOJu0YxFYR7Y+OCNhfKGfZPecKw38fa392G+WaS84woDxwJdSFDRIr5T
 mjazBq4MSNGS6yQL+nX0M0i2hcf/NVulFBcRkq2yqzvL7OuVUc7/EnxjuedReUHHPop2I/GOcVx
 F1ch5
X-Gm-Gg: ASbGncsJSpEOxJ4/Yp+oPh0SJ0sm23Fo5YUXbdpV6kP3Wm0SLIg74bD6qnXPv3+mhjf
 sO0NijXjEacmlzXmlXoCre+wbrLBnqBotcfSm0q6C7VBq3uwhizeSUn5UR5jOKOsWBNdP++gymS
 iTBhu8FHQQj67oeNZ4+rEArrzYHxIyZFOMXDA1AhbOZJ47Kdx3IJe8PMuqdYQZErcODM+hvYDSk
 cceKO0Q3cQuMgTMatG2eRKWb/Cy0YXdPeY3JR3YEOKiuZcKDf1MXrZ06JtUoJhJ/efTUHn4nKif
 ran+ZfTbQ385ZTDd3qiRXJrkg4mPJc7jWVo0tPcT7mm5No/m1P6cIpWsRx6OdtXOIpRXVsP8ytO
 vwwdyhb0WU5L0MhD7++cAJkFn7n+B11jLXazInfajl0Z+D79iJ3S2aQE5Ddl5rybqi+IL4zss8l
 Mm5PNsfrJQHJ9u2Jwb3ku0poRs
X-Google-Smtp-Source: AGHT+IF8kRRceiUnIUeqoSOobgCdUuzC5eiNb+PzdFiaBafYLZksRd8tRQeciVn3GKgeAoHZeVoH3Q==
X-Received: by 2002:a05:6000:2181:b0:3a5:52cc:5e29 with SMTP id
 ffacd0b85a97d-3b5f18565a3mr2145064f8f.7.1752225567851; 
 Fri, 11 Jul 2025 02:19:27 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9c0d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9c0d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-74eb9f90d66sm4549980b3a.173.2025.07.11.02.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Jul 2025 02:19:27 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] tcp: Fix TCP port number reused on reboot
Date: Fri, 11 Jul 2025 17:19:25 +0800
Message-ID: <20250711091925.586046-1-mchang@suse.com>
X-Mailer: git-send-email 2.50.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=mchang@suse.com; helo=mail-wm1-x329.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Enno Gotthold <egotthold@suse.com>,
 Michal Suchanek <msuchanek@suse.de>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQidzIFRDUCBzdGFjayBhc3NpZ25zIHNvdXJjZSBwb3J0cyBmb3Igb3V0Z29pbmcgY29ubmVj
dGlvbnMgc3RhcnRpbmcKYXQgMjE1NTAgYW5kIGluY3JlbWVudHMgc2VxdWVudGlhbGx5IGJ5IDEg
KGUuZy4sIDIxNTUwLCAyMTU1MSwgLi4uKS4KV2hpbGUgdGhpcyBnZW5lcmFsbHkgd29ya3MsIGl0
IGNhbiBsZWFkIHRvIGZhaWx1cmVzIGlmIHRoZSBzeXN0ZW0KcmVib290cyByYXBpZGx5IGFuZCBy
ZXVzZXMgdGhlIHNhbWUgc291cmNlIHBvcnQgdG9vIHNvb24uCgpUaGlzIGlzc3VlIHdhcyBvYnNl
cnZlZCBvbiBwb3dlcnBjLWllZWUxMjc1IHBsYXRmb3JtcyB1c2luZyBDQVMgKENsaWVudApBcmNo
aXRlY3R1cmUgU3VwcG9ydCkgcmVib290LiBJbiBzdWNoIGNhc2VzLCBsb2FkaW5nIHRoZSBpbml0
cmQgb3ZlcgpIVFRQIG1heSBmYWlsIHdpdGggY29ubmVjdGlvbiB0aW1lb3V0cy4gUGFja2V0IGNh
cHR1cmVzIHNob3cgdGhlIGZhaWxlZApjb25uZWN0aW9ucyBhcmUgZmxhZ2dlZCBhcyAiVENQIFBv
cnQgTnVtYmVyIFJldXNlZCIgYnkgV2lyZXNoYXJrLgoKVGhlIHJvb3QgY2F1c2UgaXMgdGhhdCBH
UlVCIHJldXNlcyB0aGUgc2FtZSBwb3J0IHNob3J0bHkgYWZ0ZXIgcmVib290LAp3aGlsZSB0aGUg
c2VydmVyIG1heSBzdGlsbCBiZSB0cmFja2luZyB0aGUgcHJldmlvdXMgY29ubmVjdGlvbiBpbgpU
SU1FX1dBSVQuIFRoaXMgY2FuIHJlc3VsdCBpbiB0aGUgc2VydmVyIHJlamVjdGluZyB0aGUgY29u
bmVjdGlvbgphdHRlbXB0IG9yIHJlc3BvbmRpbmcgd2l0aCBhIHN0YWxlIEFDSyBvciBSU1QsIGxl
YWRpbmcgdG8gaGFuZHNoYWtlCmZhaWx1cmUuCgpUaGlzIHBhdGNoIGZpeGVzIHRoZSBpc3N1ZSBi
eSBpbnRyb2R1Y2luZyBhIHRpbWUgYmFzZWQgc291cmNlIHBvcnQKc2VsZWN0aW9uIHN0cmF0ZWd5
LiBJbnN0ZWFkIG9mIGFsd2F5cyBzdGFydGluZyBmcm9tIHBvcnQgMjE1NTAsIEdSVUIgbm93CmNv
bXB1dGVzIGFuIGluaXRpYWwgYmFzZSBwb3J0IGJhc2VkIG9uIHRoZSBjdXJyZW50IFJUQyB0aW1l
LCBkaXZpZGVkCmludG8gNSBtaW51dGUgd2luZG93cy4gVGhlIHB1cnBvc2Ugb2YgdGhpcyB0aW1l
IGJhc2VkIHN0cmF0ZWd5IGlzIHRvCmVuc3VyZSB0aGF0IEdSVUIgYXZvaWRzIHJldXNpbmcgdGhl
IHNhbWUgc291cmNlIHBvcnQgd2l0aGluIGEgNSBtaW51dGUKd2luZG93LCB0aGVyZWJ5IHByZXZl
bnRpbmcgY29sbGlzaW9ucyB3aXRoIHN0YWxlIHNlcnZlciBzaWRlIGNvbm5lY3Rpb24KdHJhY2tp
bmcgdGhhdCBjb3VsZCBpbnRlcmZlcmUgd2l0aCBhIG5ldyBUQ1AgaGFuZHNoYWtlLgoKQSBzdGVw
IHNpemUgb2YgOCBlbnN1cmVzIHRoYXQgdGhlIHNhbWUgcG9ydCB3aWxsIG5vdCBiZSByZXVzZWQg
YWNyb3NzCnJlYm9vdHMgdW5sZXNzIEdSVUIgb3BlbnMgbW9yZSB0aGFuIDggVENQIGNvbm5lY3Rp
b25zIHBlciBzZWNvbmQgb24KYXZlcmFnZSwgc29tZXRoaW5nIHRoYXQgaXMgaGlnaGx5IHVubGlr
ZWx5LiBJbiB0eXBpY2FsIHVzYWdlLCBhIEdSVUIKYm9vdCBjeWNsZSBsYXN0cyBhYm91dCAxNSBz
ZWNvbmRzIGFuZCBtYXkgb3BlbiBmZXdlciB0aGFuIDEwMApjb25uZWN0aW9ucyB0b3RhbCwgd2Vs
bCBiZWxvdyB0aGUgcmV1c2UgdGhyZXNob2xkLiBUaGlzIG1ha2VzIHRoZQphcHByb2FjaCByb2J1
c3QgYWdhaW5zdCBzaG9ydCByZWJvb3QgaW50ZXJ2YWxzIHdoaWxlIGtlZXBpbmcgdGhlIGxvZ2lj
CnNpbXBsZSBhbmQgZGV0ZXJtaW5pc3RpYy4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcg
PG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFr
YXJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbmV0L3RjcC5jIHwgMzkgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMzggaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvdGNwLmMg
Yi9ncnViLWNvcmUvbmV0L3RjcC5jCmluZGV4IDkzZGVlMGNhYS4uZDBjYzYwMmRjIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbmV0L3RjcC5jCisrKyBiL2dydWItY29yZS9uZXQvdGNwLmMKQEAgLTIy
LDYgKzIyLDcgQEAKICNpbmNsdWRlIDxncnViL25ldC9uZXRidWZmLmg+CiAjaW5jbHVkZSA8Z3J1
Yi90aW1lLmg+CiAjaW5jbHVkZSA8Z3J1Yi9wcmlvcml0eV9xdWV1ZS5oPgorI2luY2x1ZGUgPGdy
dWIvZGF0ZXRpbWUuaD4KIAogI2RlZmluZSBUQ1BfU1lOX1JFVFJBTlNNSVNTSU9OX1RJTUVPVVQg
R1JVQl9ORVRfSU5URVJWQUwKICNkZWZpbmUgVENQX1NZTl9SRVRSQU5TTUlTU0lPTl9DT1VOVCBH
UlVCX05FVF9UUklFUwpAQCAtNTUyLDYgKzU1MywzNiBAQCBncnViX25ldF90Y3BfYWNjZXB0IChn
cnViX25ldF90Y3Bfc29ja2V0X3Qgc29jaywKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAK
Ky8qCisgKiBEZXJpdmUgYSB0aW1lLWJhc2VkIHNvdXJjZSBwb3J0IHRvIGF2b2lkIHJldXNpbmcg
dGhlIHNhbWUgcG9ydCBhY3Jvc3MKKyAqIHJlYm9vdHMuIFRoaXMgaGVscHMgcHJldmVudCBmYWls
dXJlcyBjYXVzZWQgYnkgc2VydmVyIHNpZGUgVENQIHN0YXRlIChlLmcuCisgKiBUSU1FX1dBSVQp
IGZyb20gaW50ZXJmZXJpbmcgd2l0aCBuZXcgY29ubmVjdGlvbnMgdXNpbmcgdGhlIHNhbWUgc29j
a2V0LgorICoKKyAqIFRoZSBiYXNlIHBvcnQgc3RhcnRzIGF0IDIxNTUwIGFuZCBpbmNyZW1lbnRz
IGV2ZXJ5IHNlY29uZCBieSA4IGFjcm9zcyBhIDUKKyAqIG1pbnV0ZSB3aW5kb3cgKDMwMCBzZWNv
bmRzKSwgZ2l2aW5nIDI0MDAgcG9zc2libGUgZGlzdGluY3QgYmFzZSBwb3J0cyBwZXIKKyAqIHdp
bmRvdy4gSW4gdHlwaWNhbCBHUlVCIHVzYWdlLCB0aGUgbnVtYmVyIG9mIGNvbm5lY3Rpb25zIHBl
ciBib290IGlzIHNtYWxsLAorICogc28gcmV1c2UgaXMgZWZmZWN0aXZlbHkgYXZvaWRlZC4KKyAq
Lworc3RhdGljIGdydWJfdWludDE2X3QKK2dldF9pbml0aWFsX2Jhc2VfcG9ydCAodm9pZCkKK3sK
KyAgZ3J1Yl9lcnJfdCBlcnI7CisgIHN0cnVjdCBncnViX2RhdGV0aW1lIGRhdGU7CisgIGdydWJf
aW50NjRfdCB0ID0gMDsKKyAgZ3J1Yl91aW50NjRfdCByID0gMDsKKworICBlcnIgPSBncnViX2dl
dF9kYXRldGltZSAoJmRhdGUpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUgfHwgIWdydWJf
ZGF0ZXRpbWUydW5peHRpbWUgKCZkYXRlLCAmdCkpCisgICAgeworICAgICAgZ3J1Yl9lcnJubyA9
IEdSVUJfRVJSX05PTkU7CisgICAgICByZXR1cm4gMjE1NTA7CisgICAgfQorCisgIGdydWJfZGl2
bW9kNjQgKHQsIDMwMCwgJnIpOworCisgIHJldHVybiAyMTU1MCArIChyIDw8IDMpOworfQorCiBn
cnViX25ldF90Y3Bfc29ja2V0X3QKIGdydWJfbmV0X3RjcF9vcGVuIChjaGFyICpzZXJ2ZXIsCiAJ
CSAgIGdydWJfdWludDE2X3Qgb3V0X3BvcnQsCkBAIC01NjksMTMgKzYwMCwxOSBAQCBncnViX25l
dF90Y3Bfb3BlbiAoY2hhciAqc2VydmVyLAogICBzdHJ1Y3QgZ3J1Yl9uZXRfbmV0d29ya19sZXZl
bF9pbnRlcmZhY2UgKmluZjsKICAgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9hZGRyZXNzX3QgZ2F0
ZXdheTsKICAgZ3J1Yl9uZXRfdGNwX3NvY2tldF90IHNvY2tldDsKLSAgc3RhdGljIGdydWJfdWlu
dDE2X3QgaW5fcG9ydCA9IDIxNTUwOworICBzdGF0aWMgZ3J1Yl91aW50MTZfdCBpbl9wb3J0Owog
ICBzdHJ1Y3QgZ3J1Yl9uZXRfYnVmZiAqbmI7CiAgIHN0cnVjdCB0Y3BoZHIgKnRjcGg7CiAgIGlu
dCBpOwogICBncnViX3VpbnQ4X3QgKm5iZDsKICAgZ3J1Yl9uZXRfbGlua19sZXZlbF9hZGRyZXNz
X3QgbGxfdGFyZ2V0X2FkZHI7CiAKKyAgaWYgKCFpbl9wb3J0KQorICAgIHsKKyAgICAgIGluX3Bv
cnQgPSBnZXRfaW5pdGlhbF9iYXNlX3BvcnQgKCk7CisgICAgICBncnViX2RwcmludGYgKCJuZXQi
LCAiYmFzZSBwb3J0OiAlZFxuIiwgaW5fcG9ydCk7CisgICAgfQorCiAgIGVyciA9IGdydWJfbmV0
X3Jlc29sdmVfYWRkcmVzcyAoc2VydmVyLCAmYWRkcik7CiAgIGlmIChlcnIpCiAgICAgcmV0dXJu
IE5VTEw7Ci0tIAoyLjUwLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
