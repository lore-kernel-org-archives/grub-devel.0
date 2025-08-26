Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F8F2CA0FF0
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 21:55:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ur1cm-0001Ti-Vb; Tue, 26 Aug 2025 17:54:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1ck-0001TJ-RZ
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:39 -0400
Received: from mail-io1-xd34.google.com ([2607:f8b0:4864:20::d34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1ci-0004w1-IF
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:38 -0400
Received: by mail-io1-xd34.google.com with SMTP id
 ca18e2360f4ac-886dd6e5c2dso225198539f.3
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 14:54:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756245274; x=1756850074; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=zq9gWh8BifmjWIB7whQFF6iT+kEwno2lsWBJKmfcSYA=;
 b=aRL1QCz9kCTs8pzlwR0HuU86Br0aCV4ZeTtS026I9pUeLviQZmtuggjEYfH9IVJzq+
 FAX+XHCn39kI6Fw+gJnpXwbtnIVtzwpf1FV9gAOcZIJFD1HZo4f3QGousfiM/gJ4SzRC
 emuN0SwYOP1lqwp81bmOA+PT3twt7s9Qt8afNgYKryjLc71X3EgYWsM3057CHHMdXgju
 z0xYVOrr2TIWLT0R0cwenUNKhsMxroo6UHzyp2lJ+/aAH+XMrikc2tuGZ1bmArArHOxR
 jkgvUzhD0rQ5gNtOL6sthJekik5CjpuluHEFhdlOUKyjx5wxVbE6+kwgZjY+/joExyaR
 zf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756245274; x=1756850074;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=zq9gWh8BifmjWIB7whQFF6iT+kEwno2lsWBJKmfcSYA=;
 b=PiGvEFWAqUPAz075fGy5IprSmC9b+H1CeBEc0OwJgOL8/xNsIjd/z17ZSmXwEeZhFS
 AU0nX5H2G+vtP+tZ7XXIqqBA08sgVrRAHnWFEDxgKE1Um6ZjJa/fJxQ7MMaZN6PLMtn/
 2aeOT//JrvkpvicLke0bdOmh1ghdum27krFnah6zi/Tc+3UBU+lZcs96rY/oNb2eeuOW
 mMI16XAM5qLc+43TMTaSMLO5S9jLzsT4h4VxVxqPwMxGIqEymfCRGF0Bb2zqhG2PdtSN
 8Os6hYVGYM5C299cHvLLZDVSaeKB5tpb8qhVv23MsqfOw1WXCq/dpnTevXuxHbMc9Mav
 vPKg==
X-Gm-Message-State: AOJu0YwJRTJHKrn66KnY8BdQQbQq5t4L7NS5rQ/qLu9oKgSWC74MGUPZ
 cSKv33x+/In+VJblqiTORWaIUYyPNfMNcGL90wW2JGMo7xLPFNucq2lBiVCYQw+a
X-Gm-Gg: ASbGnctONA20q+odCFI8UHm+TiA4v1k6JvA5tHZ2ztSIv1SBdCv1soSMSFKeVkEDuzL
 GVfcisKvlMdqf+GYfZeTGUayms5nt2NeCg/RJtgzg+MNusLMdgBJaJ0V4M0t4mYmUhR1dGOtUWD
 FspyQy7Pvdj1RULjBZBsCokH2RrMix2eP6qTSb6zR+5ZaWmDz/dtEkQW4l4YlTjgIzhkEjZBULG
 YbxCuT5lq5xBBNUwj+8MmwxJ9l3lXo1YxTC9zAqAAs8h1iGHDnDp/UdYyZQ3VpY4JetUyNstVt+
 I6k6fyXX7SeLXU97wVD1sOiQZk5ioiCr+d/jyHFM3npEBpAP1dd1Rm3PTCu9lepXFawDEQoYZvV
 NWr2XKgXNLjdG7+4eUjm5U7vNIuc9AXI4ZO/VhxWgFi2Gf5ka4cRewvL3g9280Ti6tHjPchF2Cc
 qJBYi7UMU0yw==
X-Google-Smtp-Source: AGHT+IEpOzxj2wlfq56hqOjmGk4M8b2WB28QgWS4F3heUle8KVqkPGHWKsG2nEAYT5KcUEMGsz8ArQ==
X-Received: by 2002:a05:6602:65ca:b0:881:8d1f:1a7c with SMTP id
 ca18e2360f4ac-886bd201f3emr2354991639f.12.1756245274039; 
 Tue, 26 Aug 2025 14:54:34 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886d8779b31sm501878239f.6.2025.08.26.14.54.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Aug 2025 14:54:32 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 0/3] Fix Several Test Failures
Date: Tue, 26 Aug 2025 16:54:25 -0500
Message-Id: <20250826215430.12865-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d34;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd34.google.com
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBza2lw
cGluZyAvIGVycm9yaW5nIHRoZSB0ZXN0IGlmIHpzdGQgaXMKbm90IHN1cHBvcnRlZCB0byBhdm9p
ZCBtYXNraW5nIG90aGVyIHBvc3NpYmxlIChmdXR1cmUpIHpmcyB0ZXN0IGZhaWx1cmVzLgoyLiBD
b3JyZWN0IHRlc3QgZmFpbHVyZSBpbiBlcm9mc190ZXN0IGluIG5ld2VyIExpbnV4IGRpc3Ryb3Mg
Y2F1c2VkCmJ5IGEgY2hhbmdlIGluIG1rZnMuZXJvZnMgdG8gbGltaXQgdGhlIG1heGltdW0gZmls
ZSBzeXN0ZW0gbGFiZWwKbGVuZ3RoIHRvIDE1IGNoYXJhY3RlcnMuIFJlZHVjZSB0aGUgbGFiZWwg
dXNlZCBmb3IgdGVzdGluZyB0byB3b3JrCndpdGhpbiB0aGlzIGxpbWl0LgozLiBDb3JyZWN0IHRl
c3QgZmFpbHVyZSBpbiBleHQyMzRfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApi
eSBhIGNoYW5nZSBpbiBlMmZzcHJvZ3MgdGhhdCByZW1vdmVkIHRoZSBhYmlsaXR5IHRvIHNldCAi
dmVyc2lvbiAwIgpleHQyIGZpbGUgc3lzdGVtcyB1c2luZyB0aGUgIi1yIiBmbGFnLiBJbnN0ZWFk
IGEgbmV3IGZsYWcgaXMgYWRkZWQKdG8gc3VwcG9ydCB0aGlzLiBVcGRhdGUgdGhlIHRlc3QgdG8g
c3VwcG9ydCB0aGUgb2xkIG1ldGhvZCBpbiBvbGRlcgpkaXN0cm9zIGFuZCB0aGUgbmV3IG1ldGhv
ZCBpbiBuZXdlciBkaXN0cm9zLgoKQ2hhbmdlcyBzaW5jZSB2MjoKLSBDaGFuZ2UgcmV0dXJuIGNv
ZGUgZnJvbSA3NyB0byA5OSBpbiB6c3RkIHRlc3QKCkNoYW5nZXMgc2luY2UgdjE6Ci0gUmVtb3Zl
IHVucmVsYXRlZCBjaGFuZ2VzIHRvIC5naXRpZ25vcmUKCkFuZHJldyBIYW1pbHRvbiAoMyk6CiAg
dGVzdHM6IFNwbGl0IFpGUyBaU1REIFRlc3QgSW50byBOZXcgRmlsZQogIHRlc3RzOiBBdm9pZCBU
ZXN0IEZhaWx1cmUgaW4gZXJvZnMgZm9yIGxhYmVsIGxlbmd0aAogIHRlc3RzOiBTdXBwb3J0IENo
YW5nZWQgbWtmcy5leHQyIEJlaGF2aW9yIGZvciAtciBGbGFnCgogLmdpdGlnbm9yZSAgICAgICAg
ICAgICAgICAgICB8ICAxICsKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgNiArKysr
KysKIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAxMyArKysrKysrKysrLS0tCiB0ZXN0
cy96ZnNfdGVzdC5pbiAgICAgICAgICAgIHwgIDEgLQogdGVzdHMvemZzX3pzdGRfdGVzdC5pbiAg
ICAgICB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogNSBmaWxlcyBjaGFuZ2Vk
LCA0NyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRl
c3RzL3pmc196c3RkX3Rlc3QuaW4KCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
