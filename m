Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59622C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:46:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0hb-0005KL-Qn; Fri, 14 Jun 2024 02:46:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hT-0005Fn-QR
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:16 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hR-0006jz-Gg
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:15 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2ec002caeb3so23526291fa.2
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347572; x=1718952372; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BJLZKESp8O3rm4xeNCV63DaZxdLDY1xKagNQInoSuxw=;
 b=bcUXyFKjSuoUnbU/SPQgJuM5vAqxaSYHSBqzA4P6H8oJlr9Rw5PNRCxOiKRRwulYTu
 YXQ876Qb6OnfN0f4XU5zc15qd+qhxzITmJPav9lUT0oBkg5W7+GQcrB93QLdgvhFIfl1
 Gdv/gnre1EWB3WYqfOy7ojZBPR6E/jzW6PggYXCG5rGS/X9Zm10IQxhQM9GGlDk0N5nd
 +40Vqx7eQ9YUWrSLJkNqWXFZg7Y02aWoRG/YtBihhExI617w2psX55Oic5dpHaL3Gp5a
 Kem9bfws6o1i0BQE7ZsGQDvhiaT1sejPlrCdAWsQQakk4o7BpcvhmlpCdYjw9IsEeD2/
 X16Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347572; x=1718952372;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BJLZKESp8O3rm4xeNCV63DaZxdLDY1xKagNQInoSuxw=;
 b=FNgFTYadFhaUozC9u/FdOHWM/OGhI7GiljnE37L9WhYVDxK+ZWat+2rWHLuaMmopgT
 gpu/996cM9gY6fnAjfm1H17qrTMIsZBudM9Tj/ljfe/9eZsTld5QfoWsMThyAa+T+Vcd
 YO/Hqn45vNtOL+KjP3fun9yLexQed03t6l3dxmkuxtn8xjUZ9xYgHtXNnPbZzPYrB1J/
 h31ccXya+6CeEflNgKr4M/lgeA8vz/cpDdG7lLCLuFhRXHreaHiYap04rAGBzy5aeJw5
 cqdAtl0Idf8IfXer55MDwNhkdfWb9JB3v/L3hTREoRdoXv2YFMuT6+OM6tdeTxbtv+c0
 4Erg==
X-Gm-Message-State: AOJu0YxdH09cFtBqxfTkrisOieZN6+OMmaaTmkQbCjSsfBHhb+fklFNH
 QeCGq/k/MmTuwlQe00ulAptvWjNmD0GwCkIAiHHa0zUzhUmp84uJ1DFeQDqXiIC8TxqAJyBff5+
 x
X-Google-Smtp-Source: AGHT+IHqBooXjqXbt0l/CqwpBibO0ED+qpeaIPpYgF5Ymeajj4+5w9j/ZOYHdIUO2KWCCksAN+pBAw==
X-Received: by 2002:a2e:2e16:0:b0:2eb:d4ea:3c81 with SMTP id
 38308e7fff4ca-2ec0e5c6ed6mr11532681fa.22.1718347571900; 
 Thu, 13 Jun 2024 23:46:11 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2c4a5f7f2a6sm3144723a91.0.2024.06.13.23.46.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:11 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 05/20] libtasn1: fix the potential buffer overrun
Date: Fri, 14 Jun 2024 14:45:38 +0800
Message-Id: <20240614064553.21614-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiAuLi5zbjEtZml4LXRoZS1wb3RlbnRpYWwtYnVmZmVyLW92
ZXJydW4ucGF0Y2ggfCAzNSArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMzUg
aW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGlidGFzbjEt
cGF0Y2hlcy8wMDAzLWxpYnRhc24xLWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBh
dGNoCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDMtbGli
dGFzbjEtZml4LXRoZS1wb3RlbnRpYWwtYnVmZmVyLW92ZXJydW4ucGF0Y2ggYi9ncnViLWNvcmUv
bGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMy1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZm
ZXItb3ZlcnJ1bi5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmU5
Nzg5ZjY3YQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hl
cy8wMDAzLWxpYnRhc24xLWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoCkBA
IC0wLDAgKzEsMzUgQEAKK0Zyb20gNjM2YzFjYmZlMWUyNDRiYTg4N2M2ZTFhMThmYWJiY2IzYmI4
YjFiOCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGluQHN1c2Uu
Y29tPgorRGF0ZTogTW9uLCA4IEFwciAyMDI0IDE0OjU3OjIxICswODAwCitTdWJqZWN0OiBbUEFU
Q0ggMy8zXSBsaWJ0YXNuMTogZml4IHRoZSBwb3RlbnRpYWwgYnVmZmVyIG92ZXJydW4KKworSW4g
X2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9ybSBt
YXkgZW5kIHVwCit3aXRoIGEgJ2snIHZhbHVlIHdpdGggJ0FTTjFfTUFYX1RBR19TSVpFJyBhbmQg
Y2F1c2UgdGhlIGJ1ZmZlciBvdmVycnVuCitpbiB0aGUgc2Vjb25kIHdoaWxlIGxvb3AuIFRoaXMg
Y29tbWl0IHR3ZWFrcyB0aGUgY29uZGl0aW9uYWwgY2hlY2sgdG8KK2F2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCisKK1RoaXMgaXMgYSBxdWljayBmaXggYW5kIG1heSBkaWZmZXIgZnJv
bSB0aGUgb2ZmaWNpYWwgdXBzdHJlYW0gZml4LgorCitsaWJ0YXNuMSBpc3N1ZTogaHR0cHM6Ly9n
aXRsYWIuY29tL2dudXRscy9saWJ0YXNuMS8tL2lzc3Vlcy80OQorCitTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1
Yi9saWIvY29kaW5nLmMgfCAyICstCisgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIv
bGliL2NvZGluZy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9jb2RpbmcuYwor
aW5kZXggNWQwM2JjYTlkLi4wNDU4ODI5YTUgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xp
YnRhc24xLWdydWIvbGliL2NvZGluZy5jCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdy
dWIvbGliL2NvZGluZy5jCitAQCAtMTQzLDcgKzE0Myw3IEBAIF9hc24xX3RhZ19kZXIgKHVuc2ln
bmVkIGNoYXIgY2xhc3MsIHVuc2lnbmVkIGludCB0YWdfdmFsdWUsCisgCSAgdGVtcFtrKytdID0g
dGFnX3ZhbHVlICYgMHg3RjsKKyAJICB0YWdfdmFsdWUgPj49IDc7CisgCistCSAgaWYgKGsgPiBB
U04xX01BWF9UQUdfU0laRSAtIDEpCisrCSAgaWYgKGsgPj0gQVNOMV9NQVhfVEFHX1NJWkUgLSAx
KQorIAkgICAgYnJlYWs7CQkvKiB3aWxsIG5vdCBlbmNvZGUgbGFyZ2VyIHRhZ3MgKi8KKyAJfQor
ICAgICAgICphbnNfbGVuID0gayArIDE7CistLSAKKzIuMzUuMworCi0tIAoyLjM1LjMKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
