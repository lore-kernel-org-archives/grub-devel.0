Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21452C27C7B
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:47:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0hh-0005Of-EM; Fri, 14 Jun 2024 02:46:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hf-0005Mf-Ab
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:27 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0ha-0006nj-Rr
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:26 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2eabd22d3f4so19690701fa.1
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347581; x=1718952381; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YwSAkjg3NFUFqWxXh60MjLwVfcRURsn67WwY/kyRKgs=;
 b=GsD6qmxxMZwNgP9VydeT0CEaoQr9j/hiUwj8OdOZD7WIbrTiTgAdvzKkKzQKtNbzqA
 VVl83emIOhOqS0uVKudkKHujsjyB58Wlioh4mrwpu8ahbLhNkjqee6StYf80rm4HBiQ8
 cpWeXQUEbZYOaexoH6eehDaV9kdgIPZK1qNxLNVRCPNrGvr5OEo39CuwcO2wDGEr5ynT
 51GnIOp47L61SR4vI8VPwKYfxb2N8hqeSMe/m72T3N3XRkfBOrrmC+HR8UkqIyU4AS88
 mCSWJ4WqFGnVoJKPVonGJc+1xwG+/RWA6Ts8/KCWh1j/GeMkTj+nztPKPF4ByuOlmsTO
 SBbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347581; x=1718952381;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=YwSAkjg3NFUFqWxXh60MjLwVfcRURsn67WwY/kyRKgs=;
 b=IYLPERO8/wtGgB4hR2P3PdWtVIOWqXtuO+MZI18waID2wJTF7rlK96PnP8oAH1pcZW
 +xPgI6uXLkgZVNg/EOD8pv+j1be9xQBBSLaTN6V5U3xOYMsV7pu7ceokkTxAWZOqSPpZ
 haCgipDXLzlsRPrDACPlRjwyTVuMwpmrtHTrRl+EyBQKsmlZa7vkAWBUHBD9FYlxIzHb
 8xAUK4dnrC4/Wsih2ZlGd1lSd2G20Q64X+KJH0bbHUYEffjcLfBiHiGZibTQZg5ihfjA
 CuteVbMl5sYz/uJM50S/6PFte0lsNkW3ArFWMkdjXO2YXz9TBCKmLzHSC2mcXUh5eTd9
 XNpQ==
X-Gm-Message-State: AOJu0YyhvgpvyC9w3DC8i2jGRj1DBOokrueeDNutfLsA/GIK8vOXc/g8
 YX1q8O+uRfbYugQS0I7zYJ/4WmHWAaOVh6UXGLsKMtKfhG1sdqVnBt4A+gbQ0Uukqsh6bxHzHTi
 A
X-Google-Smtp-Source: AGHT+IH4kOkxm1h9Zuiyr5Wpf+fxempqScPu/9xiXrj6Y3FF++yeDp/IKFDxwgJ/d4i3QyjyPoGOWA==
X-Received: by 2002:a2e:9187:0:b0:2eb:d620:88d9 with SMTP id
 38308e7fff4ca-2ec0e5d15f3mr10699911fa.30.1718347581036; 
 Thu, 13 Jun 2024 23:46:21 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2c4c45cafa1sm3003905a91.16.2024.06.13.23.46.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:20 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 08/20] libtasn1: Add the documentation
Date: Fri, 14 Jun 2024 14:45:41 +0800
Message-Id: <20240614064553.21614-9-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22a;
 envelope-from=glin@suse.com; helo=mail-lj1-x22a.google.com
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhpIGFuZCBhZGQgdGhlIHVwZ3Jh
ZGUgc3RlcHMuCkFsc28gYWRkIHRoZSBwYXRjaGVzIHRvIG1ha2UgbGlidGFzbjEgY29tcGF0aWJs
ZSB3aXRoIGdydWIgY29kZS4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PgpSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogZG9jcy9ncnViLWRldi50ZXhpIHwgMzMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrCiAxIGZpbGUgY2hhbmdlZCwgMzMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RvY3Mv
Z3J1Yi1kZXYudGV4aSBiL2RvY3MvZ3J1Yi1kZXYudGV4aQppbmRleCAxMjc2YzU5MzAuLjYyODU2
ZjBmMSAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLWRldi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi1kZXYu
dGV4aQpAQCAtNTA2LDYgKzUwNiw3IEBAIHRvIHVwZGF0ZSBpdC4KICogR251bGliOjoKICoganNt
bjo6CiAqIG1pbmlsem86OgorKiBsaWJ0YXNuMTo6CiBAZW5kIG1lbnUKIAogQG5vZGUgR251bGli
CkBAIC01OTYsNiArNTk3LDM4IEBAIGNwIG1pbmlsem8tMi4xMC8qLltoY10gZ3J1Yi1jb3JlL2xp
Yi9taW5pbHpvCiBybSAtciBtaW5pbHpvLTIuMTAqCiBAZW5kIGV4YW1wbGUKIAorQG5vZGUgbGli
dGFzbjEKK0BzZWN0aW9uIGxpYnRhc24xCisKK2xpYnRhc24xIGlzIGEgbGlicmFyeSBwcm92aWRp
bmcgQWJzdHJhY3QgU3ludGF4IE5vdGF0aW9uIE9uZSAoQVNOLjEsIGFzCitzcGVjaWZpZWQgYnkg
dGhlIFguNjgwIElUVS1UIHJlY29tbWVuZGF0aW9uKSBwYXJzaW5nIGFuZCBzdHJ1Y3R1cmVzIG1h
bmFnZW1lbnQsCithbmQgRGlzdGluZ3Vpc2hlZCBFbmNvZGluZyBSdWxlcyAoREVSLCBhcyBwZXIg
WC42OTApIGVuY29kaW5nIGFuZCBkZWNvZGluZworZnVuY3Rpb25zLgorCitUbyB1cGdyYWRlIHRv
IGEgbmV3IHZlcnNpb24gb2YgdGhlIGxpYnRhc24xIGxpYnJhcnksIGRvd25sb2FkIHRoZSByZWxl
YXNlCit0YXJiYWxsIGFuZCBjb3B5IHRoZSBmaWxlcyBpbnRvIHRoZSB0YXJnZXQgZGlyZWN0b3J5
OgorCitAZXhhbXBsZQorY3VybCAtTCAtTyBodHRwczovL2Z0cC5nbnUub3JnL2dudS9saWJ0YXNu
MS9saWJ0YXNuMS00LjE5LjAudGFyLmd6Cit0YXIgeGYgbGlidGFzbjEtNC4xOS4wLnRhci5negor
cm0gLXJmIGdydWItY29yZS9saWIvbGlidGFzbjEvCitta2RpciAtcCBncnViLWNvcmUvbGliL2xp
YnRhc24xL2xpYi8KK2NwIGxpYnRhc24xLTQuMTkuMC9AbGJyYWNlY2hhcnt9UkVBRE1FLm1kLENP
UFlJTkdAcmJyYWNlY2hhcnt9IGdydWItY29yZS9saWIvbGlidGFzbjEvCitjcCBsaWJ0YXNuMS00
LjE5LjAvbGliL0BsYnJhY2VjaGFye31jb2RpbmcuYyxkZWNvZGluZy5jLGVsZW1lbnQuYyxlbGVt
ZW50LmgsZXJyb3JzLmMsZ3N0ci5jLGdzdHIuaCxpbnQuaCxwYXJzZXJfYXV4LmMscGFyc2VyX2F1
eC5oLHN0cnVjdHVyZS5jLHN0cnVjdHVyZS5oQHJicmFjZWNoYXJ7fSBncnViLWNvcmUvbGliL2xp
YnRhc24xL2xpYi8KK2NwIGxpYnRhc24xLTQuMTkuMC9saWIvaW5jbHVkZXMvbGlidGFzbjEuaCBn
cnViLWNvcmUvbGliL2xpYnRhc24xLworcm0gLXJmIGxpYnRhc24xLTQuMTkuMCoKK0BlbmQgZXhh
bXBsZQorCitBZnRlciB1cGdyYWRpbmcgdGhlIGxpYnJhcnksIGl0IG1heSBiZSBuZWNlc3Nhcnkg
dG8gYXBwbHkgdGhlIHBhdGNoZXMgaW4KK0BmaWxle2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0
Y2hlcy99IHRvIGFkanVzdCB0aGUgY29kZSB0byBiZSBjb21wYXRpYmxlIHdpdGgKK2dydWIuIFRo
ZXNlIHBhdGNoZXMgd2VyZSBuZWVkZWQgdG8gdXNlIHRoZSBjdXJyZW50IHZlcnNpb24gb2YgbGli
dGFzbjEuIFRoZQorZXhpc3RpbmcgcGF0Y2hlcyBtYXkgbm90IGFwcGx5IGNsZWFubHksIGFwcGx5
IGF0IGFsbCwgb3IgZXZlbiBiZSBuZWVkZWQgZm9yIGEKK25ld2VyIHZlcnNpb24gb2YgdGhlIGxp
YnJhcnksIGFuZCBvdGhlciBwYXRjaGVzIG1heWJlIG5lZWRlZCBkdWUgdG8gY2hhbmdlcyBpbgor
dGhlIG5ld2VyIHZlcnNpb24uIElmIGV4aXN0aW5nIHBhdGNoZXMgbmVlZCB0byBiZSByZWZyZXNo
ZWQgdG8gYXBwbHkgY2xlYW5seSwKK3BsZWFzZSBpbmNsdWRlIHVwZGF0ZWQgcGF0Y2hlcyBhcyBw
YXJ0IG9mIHRoZSBhIHBhdGNoIHNldCBzZW50IHRvIHRoZSBsaXN0LgorSWYgbmV3IHBhdGNoZXMg
YXJlIG5lZWRlZCBvciBleGlzdGluZyBwYXRjaGVzIGFyZSBub3QgbmVlZGVkLCBhbHNvIHBsZWFz
ZSBzZW5kCithZGRpdGlvbnMgb3IgcmVtb3ZhbHMgYXMgcGFydCBvZiBhbnkgcGF0Y2ggc2V0IHVw
Z3JhZGluZyBsaWJ0YXNuMS4KKwogQG5vZGUgRGVidWdnaW5nCiBAY2hhcHRlciBEZWJ1Z2dpbmcK
IAotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
