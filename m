Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05494C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:13:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgWc-0001Pw-8d; Thu, 30 May 2024 10:13:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWa-0001PU-NX
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:00 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWY-0001zg-0G
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:00 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5775F3F42A
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078374;
 bh=EqVd7KFNpBTqOnSa8HmNSjzKLiWChXCZjqKKgcdK1N8=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=JS8vkMwvSHXKDLNJKLJugVweJ3oqszTFjaP2IaMWtuvwgLc8Oo0yWVgtTEhFtLov3
 5/0l9q2wEFFii5AhWgbOEm47CYPGqG3V/T30tSuU7+yFX2UikKB0d8eh87IgdL6oBg
 +pt25giH1T4/ONzFtqBtKPrVesDDgdqm+dyiSQdyjpRNirGQdRhAPACH5x392ndwWN
 80LKTur8ZvhNYOxK0J9FNXqOIWh3HDY9P3sF4ZXZxIMHv719xnry7MT0j1INGzwis9
 gf+eLtBvskDl7f/3tUZr5pKX0hqp9oq8hPSyTMKjXAT6rw8ulraZNXGHUMHoRxoIYv
 TJzPeguuoFEZg==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-420fe1575bbso7708775e9.2
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:12:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078374; x=1717683174;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EqVd7KFNpBTqOnSa8HmNSjzKLiWChXCZjqKKgcdK1N8=;
 b=L5f/Bv47422a/igWYR7mDxNtZK9uRf6uKMzFRFb2H2NjftTWl2glRlB2ptSvN9/Sb5
 7f0eQkrffd1Dse72n94wcwKmhlf+BgVb4XSUHX0qBqShyMtW+aPFvNcThKkxVyK+pA2j
 TeiOTodNsTaK42IQxeaJK5m6CSwlZco/FabOHM99mHArZu8VVDOwfBa5/PhENtMnKHW2
 ovnuWz5ri2n2oUgWiV58GEtPHDim1D4sTp23MWwsE507R2+bVETPHTqUJOLrLeJY7YlL
 pHGYjP9l9iemwC+GfZbJWlbDnOulYjcFdV5cz+mMkRi13nV1h9b10bJvLzbrl7dKY9fv
 i4aw==
X-Gm-Message-State: AOJu0YzBXiq8Q9jJwYh2l8SnCh7Vw4BiSPhOjwr25AIcQJIRsDO1eG55
 1gXgAcEpVD9NaYNYzb3nWrFDZjcZcNaZImg4n+MfyFuSfXVXgCnVMSSujMexTeVo/s8t1eM3hCS
 oPQMMvLNwdJWbkeIr4Ph6hkTITUr/M7vjKE0nxZKBx6H2NHqga7/bEb8LHs4FFjqdpFQm6INHns
 Y=
X-Received: by 2002:a05:600c:3503:b0:41c:8754:8796 with SMTP id
 5b1f17b1804b1-421279278b8mr24231385e9.30.1717078373921; 
 Thu, 30 May 2024 07:12:53 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEpIVJLTloTzRex3K69KMnDVg82YrLfNBw4lG6BG9MqKxP2DygO9wJEK8hZKP2pLWH+Mo8Ovg==
X-Received: by 2002:a05:600c:3503:b0:41c:8754:8796 with SMTP id
 5b1f17b1804b1-421279278b8mr24231255e9.30.1717078373563; 
 Thu, 30 May 2024 07:12:53 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.12.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:12:53 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Thu, 30 May 2024 15:12:31 +0100
Message-Id: <20240530141241.369886-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.085,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5IHRoZSBwYXRjaHNldCBjb25zaXN0cyBvZjoKLSBSZXdvcmtlZCBGZWRvcmEgTlgg
cGF0Y2hlcyB0byBtYWtlIEdSVUIgaXRzZWxmIHdvcmsgdW5kZXIgTlguCi0gSnVsaWFuIEFuZHJl
cyBLbG9kZSdzIGxvYWRlciBmcmFtZXdvcmsgcGF0Y2ggKHVzZWQgaW4gRGViaWFuIGFuZCBVYnVu
dHUgZm9yIHRoZSBkb3duc3RyZWFtIGxvYWRlcikuCi0gSW1wbGVtZW50ZWQgc2hpbSBsb2FkZXIg
cHJvdG9jb2wgc3VwcG9ydCB1c2luZyB0aGUgYWJvdmUgbG9hZGVyIGZyYW1ld29yay4KLSBBZGRl
ZCBwYXRjaCB0byBkaXNhbGxvdyB1c2luZyB0aGUgbGVnYWN5IExpbnV4IGxvYWRlciB3aGVuIE5Y
IGlzIHJlcXVpcmVkLgoKRnV0dXJlIHdvcms6Ci0gSW1wbGVtZW50IE5YIGluIG5vbi1MaW51eCBs
b2FkZXJzIHdoZXJlIGFwcGxpY2FibGUuCiAgKE5vdGUgdGhhdCB0aGlzIGlzIG5vbi1jcnRpdGlj
YWwgZm9yIHNlY3VyaXR5LCBhcyBub24tVUVGSS9MaW51eCBsb2FkZXJzIGFyZSBkaXNhYmxlZAog
ICBieSBTQiBsb2NrZG93biwgYnV0IHdvdWxkIGJlIG5pY2UgdG8gYXZvaWQgY3Jhc2hlcyBmb3Ig
dW5zdXNwZWN0aW5nIHVzZXJzIG9uIGZ1dHVyZQogICBoYXJkd2FyZSkuCgpKdWxpYW4gQW5kcmVz
IEtsb2RlICgxKToKICBlZmk6IFByb3ZpZGUgd3JhcHBlcnMgZm9yIGxvYWRfaW1hZ2UsIHN0YXJ0
X2ltYWdlLCB1bmxvYWRfaW1hZ2UKCk1hdGUgS3VrcmkgKDYpOgogIG1vZHVsZXM6IGxvYWQgbW9k
dWxlIHNlY3Rpb25zIGF0IHBhZ2UtYWxpZ25lZCBhZGRyZXNzZXMKICBueDogYWRkIG1lbW9yeSBh
dHRyaWJ1dGUgZ2V0L3NldCBBUEkKICBueDogc2V0IHBhZ2UgcGVybWlzc2lvbnMgZm9yIGxvYWRl
ZCBtb2R1bGVzLgogIG54OiBzZXQgdGhlIG54IGNvbXBhdGlibGUgZmxhZyBpbiBFRkkgZ3J1YiBp
bWFnZXMKICBlZmk6IFVzZSBzaGltJ3MgbG9hZGVyIHByb3RvY29sIGZvciBFRkkgaW1hZ2UgdmVy
aWZpY2F0aW9uIGFuZCBsb2FkaW5nCiAgZWZpOiBEaXNhbGxvdyBmYWxsYmFjayB0byBsZWdhY3kg
TGludXggbG9hZGVyIHdoZW4gc2hpbSBzYXlzIE5YIGlzCiAgICByZXF1aXJlZC4KClBldGVyIEpv
bmVzICgzKToKICBtb2R1bGVzOiBtYWtlIC5tb2R1bGVfbGljZW5zZSByZWFkLW9ubHkKICBtb2R1
bGVzOiBzdHJpcCAubGx2bV9hZGRyc2lnIHNlY3Rpb25zIGFuZCBzaW1pbGFyLgogIG1vZHVsZXM6
IERvbid0IGFsbG9jYXRlIHNwYWNlIGZvciBub24tYWxsb2NhYmxlIHNlY3Rpb25zLgoKIGRvY3Mv
Z3J1Yi1kZXYudGV4aSAgICAgICAgICAgICAgICAgfCAgIDYgKy0KIGdydWItY29yZS9nZW5tb2Qu
c2guaW4gICAgICAgICAgICAgfCAgIDUgKy0KIGdydWItY29yZS9rZXJuL2FybS9kbC5jICAgICAg
ICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9hcm02NC9kbC5jICAgICAgICAgIHwgIDEz
ICsrKwogZ3J1Yi1jb3JlL2tlcm4vZGwuYyAgICAgICAgICAgICAgICB8IDE2MCArKysrKysrKysr
KysrKysrKysrKysrKy0tLS0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8
ICA1NyArKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyAgICAgICAgICAgIHwgMTI3
ICsrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvc2IuYyAgICAgICAg
ICAgIHwgIDM5ICsrKy0tLS0KIGdydWItY29yZS9rZXJuL2VtdS9mdWxsLmMgICAgICAgICAgfCAg
MTMgKysrCiBncnViLWNvcmUva2Vybi9pMzg2L2RsLmMgICAgICAgICAgIHwgIDEzICsrKwogZ3J1
Yi1jb3JlL2tlcm4vaWE2NC9kbC5jICAgICAgICAgICB8ICAgOSArKwogZ3J1Yi1jb3JlL2tlcm4v
bWlwcy9kbC5jICAgICAgICAgICB8ICAgOCArKwogZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9kbC5j
ICAgICAgICB8ICAgOSArKwogZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvZGwuYyAgICAgICAgICB8ICAx
MyArKysKIGdydWItY29yZS9rZXJuL3NwYXJjNjQvZGwuYyAgICAgICAgfCAgIDkgKysKIGdydWIt
Y29yZS9rZXJuL3g4Nl82NC9kbC5jICAgICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUvbG9hZGVy
L2VmaS9jaGFpbmxvYWRlci5jIHwgIDEzICstLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXgu
YyAgICAgICB8ICA2OSArKysrKysrKy0tLS0tCiBpbmNsdWRlL2dydWIvZGwuaCAgICAgICAgICAg
ICAgICAgIHwgIDQ4ICsrKysrKysrLQogaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAgICAgICAg
ICB8ICAzMCArKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAgICAgICAgfCAgNDIg
KysrKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oICAgICAgICAgICAgfCAgIDIgKwogaW5j
bHVkZS9ncnViL2VmaS9zYi5oICAgICAgICAgICAgICB8ICAgMyAtCiBpbmNsdWRlL2dydWIvbW0u
aCAgICAgICAgICAgICAgICAgIHwgIDMzICsrKysrKwogdXRpbC9ta2ltYWdlLmMgICAgICAgICAg
ICAgICAgICAgICB8ICAgMSArCiAyNSBmaWxlcyBjaGFuZ2VkLCA2NTAgaW5zZXJ0aW9ucygrKSwg
OTggZGVsZXRpb25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
