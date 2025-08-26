Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22956C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 00:29:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqhYO-0007rP-FF; Mon, 25 Aug 2025 20:28:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYM-0007qV-99
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:46 -0400
Received: from mail-io1-xd32.google.com ([2607:f8b0:4864:20::d32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYE-0002h5-2t
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:45 -0400
Received: by mail-io1-xd32.google.com with SMTP id
 ca18e2360f4ac-88432daa973so120331539f.1
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 17:28:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756168115; x=1756772915; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=gGzMnasQy2mkZHVqEpGWQ8oq4zpQ2Y1vs7WVAa/f9Ds=;
 b=RY1D8Ga/aodPZOzQgTC98UTJFeJENU5ez3iCJfnwQKA11F5bi7mM+uldXOs6kCWf3Y
 XQE+Vjoug3cztmHug9VuhE3UPVzDEBPmUz7OnpdUdDyB0PaMP5MuK2mI9kwDDWHW6Xg3
 VwJ5HlPVWMPj35glvUBJ3Rbhtch3vo1X6bSnjG/kj5jb9oPMxrAlg7OrGFDuLVw/2Ezw
 KlOl0o/SEQabhYg3mfe4eNldP19QN7f0CcDq5KOn3DSrmArbAsX2ofhmR3PhXduZR4jR
 ZQtKEsEtaLhPZHJ0cREIP/Q1x/5ffRWJhbATEDVVY1J45tQno1kiiYzUDPnN5KoSm7AE
 YYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756168115; x=1756772915;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gGzMnasQy2mkZHVqEpGWQ8oq4zpQ2Y1vs7WVAa/f9Ds=;
 b=TIDWci1AfdiKqAxf00Ih2yieIp84KdBASjcgcgQEanSGf8Bi88oPT9ih64ZX1NnKaF
 PXxmNJvY85USzrL3mi6zEYxFKVxPYgPYWc93/O0Y/DyXwpdS225esODVDJTc4JxeTLAw
 8qT/7yAIIfs1gBjil/E8zatSz7zhAZAiMO2hhQIZ6tB6dD/Pu9KwwRzPP9hjuuszoAXj
 AmFMwvvRVUsNvgWhUjgOaR9i3neMBwzDl5ci9Jy1wEaoivOcMCiOCFfbCy+8ioJ2rcni
 OICAwT5leMHY2Jrh2QF+hZtZA7UOM0Ge+KoXsQAlebD3YprMrSvOpnKYw9Opo8siOC3Y
 CZQA==
X-Gm-Message-State: AOJu0YyxbfqIhlY/HNo1Och12kU1jYlmBlzVHyjKTpg8+UkKlftW/Vzx
 6k4IjRY93BW0idC5GFH6pw5sbcO4XVzSEzzCg3QKAWEalRNCGbK8k0OF9sH05816
X-Gm-Gg: ASbGncssldJrUc39oVyQWcHpdU6ET2hnWo0uQE6ayeyAVpErjfpo/Da/ZlGctGlauJR
 h7oKStsnApDpP1+cfZ20Xg4FYvnqpPBSd3dUl8dS9SRk4Dxq1W+dNlFJvyRsltaoG8mbVl8ZHZr
 +L/YsqhtKMHE/OERBQjdjGD9cqZpkdjd7/KySqjnYAIGtvksVHuHKQsIQk6DJEU+A29xMhAFHRh
 Blw/u0wnAY1IPssui8yG9Op5DMUvRfe/iH3WCWH8KJYcoOS1XZ9FjhBHu4MzAmE2P05u6pHBLiD
 6ZGILDMYL7k6o9zx2zijGT1GDYb6srbdVyPIfuAXevLHxvynUTSs+47RUcKOcKKBQumIWkVWiEB
 NVw78NJIF2oJ62lN89qxuHjrIANFbgYqrrCUg0F3jh6sMtqsgOMUY6ex1O0LydXx/DYnSFZuFbR
 G9qLjOe3jpIRx0OZoYimK7
X-Google-Smtp-Source: AGHT+IEeET/15nTlpjZokeyeRgZI0HfzejID6iEKlD9lCgfT+hMYHzW0j97s2YLnlNz1jnsQ8YuUkw==
X-Received: by 2002:a05:6602:2b89:b0:886:c53c:92db with SMTP id
 ca18e2360f4ac-886c53c979amr1657081439f.18.1756168114671; 
 Mon, 25 Aug 2025 17:28:34 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886cf7a8c82sm460611939f.16.2025.08.25.17.28.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 17:28:34 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/3] Fix Several Test Failures
Date: Mon, 25 Aug 2025 19:28:23 -0500
Message-Id: <20250826002826.51477-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d32;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd32.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
cGluZyB0aGUgdGVzdCBpZiB6c3RkIGlzIG5vdApzdXBwb3J0ZWQgdG8gYXZvaWQgbWFza2luZyBv
dGhlciBwb3NzaWJsZSAoZnV0dXJlKSB6ZnMgdGVzdCBmYWlsdXJlcy4KMi4gQ29ycmVjdCB0ZXN0
IGZhaWx1cmUgaW4gZXJvZnNfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApieSBh
IGNoYW5nZSBpbiBta2ZzLmVyb2ZzIHRvIGxpbWl0IHRoZSBtYXhpbXVtIGZpbGUgc3lzdGVtIGxh
YmVsCmxlbmd0aCB0byAxNSBjaGFyYWN0ZXJzLiBSZWR1Y2UgdGhlIGxhYmVsIHVzZWQgZm9yIHRl
c3RpbmcgdG8gd29yawp3aXRoaW4gdGhpcyBsaW1pdC4KMy4gQ29ycmVjdCB0ZXN0IGZhaWx1cmUg
aW4gZXh0MjM0X3Rlc3QgaW4gbmV3ZXIgTGludXggZGlzdHJvcyBjYXVzZWQKYnkgYSBjaGFuZ2Ug
aW4gZTJmc3Byb2dzIHRoYXQgcmVtb3ZlZCB0aGUgYWJpbGl0eSB0byBzZXQgInZlcnNpb24gMCIK
ZXh0MiBmaWxlIHN5c3RlbXMgdXNpbmcgdGhlICItciIgZmxhZy4gSW5zdGVhZCBhIG5ldyBmbGFn
IGlzIGFkZGVkCnRvIHN1cHBvcnQgdGhpcy4gVXBkYXRlIHRoZSB0ZXN0IHRvIHN1cHBvcnQgdGhl
IG9sZCBtZXRob2QgaW4gb2xkZXIKZGlzdHJvcyBhbmQgdGhlIG5ldyBtZXRob2QgaW4gbmV3ZXIg
ZGlzdHJvcy4KCkNoYW5nZXMgc2luY2UgdjE6Ci0gUmVtb3ZlIHVucmVsYXRlZCBjaGFuZ2VzIHRv
IC5naXRpZ25vcmUKCkFuZHJldyBIYW1pbHRvbiAoMyk6CiAgdGVzdHM6IFNwbGl0IFpGUyBaU1RE
IFRlc3QgSW50byBOZXcgRmlsZQogIHRlc3RzOiBBdm9pZCBUZXN0IEZhaWx1cmUgaW4gZXJvZnMg
Zm9yIGxhYmVsIGxlbmd0aAogIHRlc3RzOiBTdXBwb3J0IENoYW5nZWQgbWtmcy5leHQyIEJlaGF2
aW9yIGZvciAtciBGbGFnCgogLmdpdGlnbm9yZSAgICAgICAgICAgICAgICAgICB8ICAxICsKIE1h
a2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgNiArKysrKysKIHRlc3RzL3V0aWwvZ3J1Yi1m
cy10ZXN0ZXIuaW4gfCAxMyArKysrKysrKysrLS0tCiB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgICAg
ICAgIHwgIDEgLQogdGVzdHMvemZzX3pzdGRfdGVzdC5pbiAgICAgICB8IDMwICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKwogNSBmaWxlcyBjaGFuZ2VkLCA0NyBpbnNlcnRpb25zKCspLCA0
IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rlc3QuaW4K
Ci0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
