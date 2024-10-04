Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A88DCF8842
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:42:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjV1-00016b-9l; Fri, 04 Oct 2024 10:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjUz-00016E-TG
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:41 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjUx-0006Jh-VW
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:41 -0400
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B8A4C3F297
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052896;
 bh=a14zV0+8bdoQMwejrOFgIoUrqF08KHALOXr/mtUu1BQ=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=t0Xl58cVA/RY2EnLusTGn2DL+P+1q3h4iMk2343NjvFRR4uonmF7cu195LHC7ytaL
 MEmgrATnvAMEmKWoq+pjxGe2nqg4FYKDdFf2+9Fq/Q5BCjRBN63iUFFdpvt2nAPCzb
 uPPUQyobwv3kVnt1yc32Yl+lcoOoHW4peeHqvumdC7NEogmPe8X9GdJt/2ojHIe/YN
 hcqlJaYUUUeJj4gQXSQnvBjscfuVWCuJ1mwDKYmxIcxginwO5g/PmtqcxceOAyHl2Y
 xD0ebVlV3L50jlgX/QzEemNA27ToHiQe4NUHFpHFT7Chtm39kTGPVL2I/mgVseV2ZH
 gdxrvCU6arn6g==
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-5398fabdfe3so2047620e87.1
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052896; x=1728657696;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=a14zV0+8bdoQMwejrOFgIoUrqF08KHALOXr/mtUu1BQ=;
 b=M8N9xvEdiPvIxG0tt9s36cD6mLkWx7hZU0KJ3/z235YiudJHm9fs00aGU2WzFY4jJ2
 TCXCHGFMMmaqBas0ItyriehxZvDfoN5d0mZuuQ9uunJM6MBNphwWdoodbobKk+2FkMKa
 mcktX9jz3hoPKCvk8qw3Z4p52gSjM9ppZ72cS1pw8OrwyE4pCn2tunC8+4UonePrxNrI
 PwtXGxaEOKIfw578xx8Ehyomfk2flF1z/Unk941n1Anjee778nSYBBpzDXSenKpN+ZN9
 c5J2yOrIXhAqcvexIc8HIKoJPNgD2MaT9Z0GvOFJsFf1kVvLpXYjLMyJHSUiCd/zSE5a
 bXLw==
X-Gm-Message-State: AOJu0YwE6tsso2JmnRDbXdWruyLQe5bxLaGEwzaUcfH5mtonl96GE9b6
 ecoSuF5+fO9dicjstVmoEX/XZ9bhVaokc2aYKyhEpeRDm3gbVCUD5qj9pteIb/H5EyDW50yLb5h
 o5mYIHFhZ+wBULDs3tG6F52jCMwj5rgadbBEJ+8zjyfrjO8chtjOP2D4lTb5V1EzVPCgZGw19
X-Received: by 2002:a05:6512:31cc:b0:539:a3cd:97cb with SMTP id
 2adb3069b0e04-539ab9de441mr2001404e87.43.1728052896038; 
 Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFnoTg4C0ESCzwZTAjk4sclhYfiJaThrV96elT7fLiLXDlHVXZScMwOxDcytwx4lmhf9Vc8+A==
X-Received: by 2002:a05:6512:31cc:b0:539:a3cd:97cb with SMTP id
 2adb3069b0e04-539ab9de441mr2001383e87.43.1728052895553; 
 Fri, 04 Oct 2024 07:41:35 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:35 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v7 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Fri,  4 Oct 2024 15:41:22 +0100
Message-Id: <20241004144132.193965-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.146,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhpcyBjb25zaXN0cyBvZjoKLSBEZXJpdmF0aXZlIG9mIEZlZG9yYSBOWCBwYXRjaGVzIHRvIG1h
a2UgR1JVQiBpdHNlbGYgd29yayB1bmRlciBOWC4KLSBKdWxpYW4gQW5kcmVzIEtsb2RlJ3MgbG9h
ZGVyIGZyYW1ld29yayBwYXRjaCAodXNlZCBpbiBEZWJpYW4gYW5kIFVidW50dSBmb3IgCnRoZSBk
b3duc3RyZWFtIGxvYWRlcikuCi0gU2hpbSBsb2FkZXIgcHJvdG9jb2wgaW50ZWdyYXRpb24gdXNp
bmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQ2hlY2sgdG8gZGlzYWxsb3cgdXNpbmcg
dGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBOWCBpcyByZXF1aXJlZC4KCkp1bGlhbiBBbmRy
ZXMgS2xvZGUgKDEpOgogIGVmaTogUHJvdmlkZSB3cmFwcGVycyBmb3IgbG9hZF9pbWFnZSwgc3Rh
cnRfaW1hZ2UsIHVubG9hZF9pbWFnZQoKTWF0ZSBLdWtyaSAoNik6CiAgbW9kdWxlczogbG9hZCBt
b2R1bGUgc2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3NlcwogIG54OiBhZGQgbWVtb3J5
IGF0dHJpYnV0ZSBnZXQvc2V0IEFQSQogIG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9h
ZGVkIG1vZHVsZXMuCiAgbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBmbGFnIGluIEVGSSBHUlVC
IGltYWdlcwogIGVmaTogVXNlIHNoaW0ncyBsb2FkZXIgcHJvdG9jb2wgZm9yIEVGSSBpbWFnZSB2
ZXJpZmljYXRpb24gYW5kIGxvYWRpbmcKICBlZmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxlZ2Fj
eSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNheXMgTlggaXMKICAgIHJlcXVpcmVkLgoKUGV0ZXIg
Sm9uZXMgKDMpOgogIG1vZHVsZXM6IG1ha2UgLm1vZHVsZV9saWNlbnNlIHJlYWQtb25seQogIG1v
ZHVsZXM6IHN0cmlwIC5sbHZtX2FkZHJzaWcgc2VjdGlvbnMgYW5kIHNpbWlsYXIuCiAgbW9kdWxl
czogRG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCgogZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiAgICAgICAgICAgICB8ICAgNSArLQogZ3J1Yi1jb3JlL2tlcm4v
ZGwuYyAgICAgICAgICAgICAgICB8IDEzNyArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLQog
Z3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8ICA1NyArKysrKysrKysrKysKIGdy
dWItY29yZS9rZXJuL2VmaS9tbS5jICAgICAgICAgICAgfCAxMTAgKysrKysrKysrKysrKysrKysr
KysrKysKIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgICAgICAgfCAgNTkgKysrKysrKyst
LS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8ICAxMyArKy0KIGdydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgICAgICAgfCAgNDAgKysrLS0tLS0tCiBpbmNsdWRlL2dy
dWIvZGwuaCAgICAgICAgICAgICAgICAgIHwgIDExICsrLQogaW5jbHVkZS9ncnViL2VmaS9hcGku
aCAgICAgICAgICAgICB8ICAzMiArKysrKysrCiBpbmNsdWRlL2dydWIvZWZpL2VmaS5oICAgICAg
ICAgICAgIHwgIDQyICsrKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAg
ICB8ICAgMiArCiBpbmNsdWRlL2dydWIvZWZpL3NiLmggICAgICAgICAgICAgIHwgICA1ICstCiBp
bmNsdWRlL2dydWIvbW0uaCAgICAgICAgICAgICAgICAgIHwgIDM1ICsrKysrKysrCiB1dGlsL21r
aW1hZ2UuYyAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIDE0IGZpbGVzIGNoYW5nZWQsIDQ3
MCBpbnNlcnRpb25zKCspLCA3OSBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjIKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
