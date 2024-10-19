Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63BC8D3C917
	for <grub-devel@archiver.kernel.org>; Sat, 19 Oct 2024 13:30:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t29Wh-0004gS-1N; Sat, 19 Oct 2024 09:29:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29We-0004fq-Ej
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:29:48 -0400
Received: from mail-io1-xd2d.google.com ([2607:f8b0:4864:20::d2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29Wc-0006YE-UV
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:29:48 -0400
Received: by mail-io1-xd2d.google.com with SMTP id
 ca18e2360f4ac-8323b555a6aso171913439f.3
 for <grub-devel@gnu.org>; Sat, 19 Oct 2024 06:29:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729344566; x=1729949366; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Hch889W3li3YiJGSE2Ai4WL4KWRCiZKvltHEH9Eb/xo=;
 b=eJxquVEuKdtqlOqUotOwBQRUkrZkz6vGlLpT/ycltyb0yqftidGe5hc7R/KljUQTdQ
 Df6ngL9dhFS9g+fJuGH9v0RT3gHHaD11DntrB3EdGvgj5O1NGPelBBFPBQ9aGerecKrf
 uTvlchz5U79TcB+Pcp3Ix2umtB/1h++P+EfNwKiEVd6BcDDjKz8m20TcuTmHhl7mX4aY
 +2CBhkwJbWoyNhGjKkImsFopIPOFlQhJCtt89KCh+sYwZcnW9khDdrts4MLkEMjlCZ3P
 UojAyvjtysiBSumo1VCVoED/73Dh/YKgNOgE2xvmwHHBWdUXgpnBeJeZkN3llb1UZZsn
 2kmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729344566; x=1729949366;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Hch889W3li3YiJGSE2Ai4WL4KWRCiZKvltHEH9Eb/xo=;
 b=YWkCx4+flm7mCMUpgRO7zVhKm7rxsOTGQJlBV42nhgt37O9J2Bk6Vp/IqKZ3IKN26Y
 r6fq0q7FaUCfSmOvFFysae7Cy2+DWLUIt6ujziw85aPnH0Zugroat9qt888padZ7JBEI
 tIl2V812VjpFUS/3gkhIoB4xqZiz4oOkwi5Neg2dzKA+ub2L20JB43Pp8y4GkF+KMkTV
 980KP/sojaEUqkkle3BWxW8UliXyDBUAK1u7h4AeDkbUc8kT69AVPjDg+6ZXhuhbvXUB
 mfO/eyhEtle8X/AEkPlCGI+UcfiiKyrGX7vHGDlmuZ7ZZYP+XfBRnjBTM7c6grCwxWS5
 rMkQ==
X-Gm-Message-State: AOJu0Yy7NDYZjnr+F8qgoEbQPoS06bq1gG/5k+DB1vSCqJOotJI6Nmrs
 /W3f33gp/B+EaA0zWN9HbZ74nwMX+9lbBb1+kXPDZ26Xw8gAr9acCakw1qIg
X-Google-Smtp-Source: AGHT+IHH4EpLRaQwSPmf5Q3deET/v2nFvsf0xSJJS6BLy4E0yc7sWjka+B1vyck6NW2cR41PtRPA7A==
X-Received: by 2002:a05:6602:6345:b0:837:6dae:207b with SMTP id
 ca18e2360f4ac-83aba68133fmr464398039f.16.1729344566116; 
 Sat, 19 Oct 2024 06:29:26 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-83ab9d80d74sm97505039f.7.2024.10.19.06.29.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Oct 2024 06:29:25 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/1] docs: Small Fixes for Network, Secure Boot, PXE
Date: Sat, 19 Oct 2024 08:28:56 -0500
Message-Id: <20241019132857.10004-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2d;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2d.google.com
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

Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBoYXMgYSBmZXcgc21hbGwgaXNzdWVzIGNhcHR1cmVk
IGluIGJ1ZwpyZXBvcnRzICg1NDQ4MCwgNjIwMDQsIGFuZCA2NTE1MikuIFRoZXNlIGFyZSByZWxh
dGVkIHRvIGlzc3VlcyBpbgpkb2N1bWVudGF0aW9uIGZvciBlbnZpcm9ubWVudCB2YXJpYWJsZXMg
InB4ZV9kZWZhdWx0X3NlcnZlciIsCiJweGVfZGVmYXVsdF9nYXRld2F5IjsgaW5jb3JyZWN0IHN0
YXRlbWVudCB0aGF0ICJjaGFpbmxvYWRlciIgZG9lcwpub3Qgc3VwcG9ydCBzZWN1cmUgYm9vdDsg
YW5kIGFuIGlzc3VlIGluIG5ldHdvcmsgYm9vdCBkb2N1bWVudGF0aW9uCmZvciB0aGUgc2VhcmNo
ZWQgZ3J1Yi5jZmcgbmFtZS4KClRoZXNlIGlzc3VlcyBoYXZlIGJlZW4gdXBkYXRlZCBpbiB0aGUg
Z3J1YiBtYW51YWwgKGdydWIudGV4aSkuCgpGcm9tIHVzZXIgcGVyc3BlY3RpdmUsIHRoaXMgcGF0
Y2ggaW1wcm92ZXMgLyBjb3JyZWN0cyAvIGNsYXJpZmllcwpkb2N1bWVudGF0aW9uIGFyb3VuZCBQ
WEUsIFNlY3VyZSBCb290LCBhbmQgTmV0d29yayBib290aW5nLgoKQ2hhbmdlcyBzaW5jZSB2MjoK
CS0gUmVnZW5lcmF0ZSBwYXRjaCBhZ2FpbnN0IGN1cnJlbnQgbWFzdGVyIGJyYW5jaC4KCkFuZHJl
dyBIYW1pbHRvbiAoMSk6CiAgQ29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBweGVfZGVmYXVsdF9z
ZXJ2ZXIsIHB4ZV9kZWZhdWx0X2dhdHdheSwgYW5kCiAgICBweGVfYmxrc2l6ZS4gT25seSBweGVf
ZGVmYXVsdF9zZXJ2ZXIgaXMgYWN0dWFsbHkgdXNlZCAoYWxpYXMgZm9yCiAgICBuZXRfZGVmYXVs
dF9zZXJ2ZXIpIHNvIGNhcHR1cmUgdGhpcywgYW5kIHJlbW92ZSB0aGUgb3RoZXIgdHdvLgogICAg
Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBzZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3Zl
IHN0YXRlbWVudAogICAgdGhhdCBjaGFpbmxvYWRlciBkb2VzIG5vdCB3b3JrIHdpdGggc2VjdXJl
IGJvb3QsIGFzIHRoaXMgd2FzIGFkZGVkCiAgICBieSBhIHByZXZpb3VzIEdSVUIgdXBkYXRlLiBD
b3JyZWN0IHRoZSBkb2N1bWVudGF0aW9uIGZvciB0aGUKICAgIGdydWIuY2ZnIHNlYXJjaGluZyB2
aWEgbmV0d29yayB0aGF0IHdpbGwgYmUgZG9uZSBiYXNlZCBvbiBhIGdpdmVuCiAgICBNQUMgYWRk
cmVzcyAod2FzIG1pc3NpbmcgdGhlIEV0aGVybmV0IFR5cGUgLSAwMSkuCgogZG9jcy9ncnViLnRl
eGkgfCAzNSArKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDEyIGluc2VydGlvbnMoKyksIDIzIGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
