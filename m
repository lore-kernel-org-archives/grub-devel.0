Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F120D5CC91
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 00:27:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6J1A-0004Cs-4j; Wed, 30 Oct 2024 20:26:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J17-0004CX-3h
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:25 -0400
Received: from mail-io1-xd2a.google.com ([2607:f8b0:4864:20::d2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J11-0008SM-F6
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:23 -0400
Received: by mail-io1-xd2a.google.com with SMTP id
 ca18e2360f4ac-82cd93a6617so10783839f.3
 for <grub-devel@gnu.org>; Wed, 30 Oct 2024 17:26:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730334378; x=1730939178; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IxZPYlUBhFG3XzZsGcmEzO0tY11aEBfZi/JlKMu/D+w=;
 b=aJNwJtyogaaKY1RQhxEPpykQjUGOpTJnUMXi0HfoHVziqbiP/TgthxGf+Tub2TjsdO
 KETu6kabM4NgPcI6CV/CA6dMskeZ1KA6PPwhBboYOSkdYV/t3qfzgVnP2r5KJ5GO0Uep
 er5M3JPkfklt5fmFmISUK2QdV7lu33vS9ilhgni5e6YRV+bGbpN+qcaSqJ6v88DEtq92
 tzBJZt3+7g7HQDri5nySMzY07ek/r4G/Fc9fKtHVK9V50yh/DSG05zusjQoY7DAMAMcZ
 HtxLecx/IRi9rqJuTrH/S5jSusD6MIuEhaCMVTk4RrXQ/84MBXbP9gh1byzk5K40T2Fe
 kXbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730334378; x=1730939178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IxZPYlUBhFG3XzZsGcmEzO0tY11aEBfZi/JlKMu/D+w=;
 b=cJO1ljyVKra24EWBMtAqd5ANAc+HeTUt7YB/8500ikCehd3aRbbwj81lc9r7ls/hFX
 x0BUZ4FYlyxUaTK/gKqI26oN8uBkJXmeS8wCPCC+XBOJd4w0Fb0BLF8UIRkxkCAAxEYU
 GVRATtXwXpQ+GGc9KvUqC94n1biwWzgKaRWNT0bbEH409Jw1GwsRiL2ne1ysOQfXj7D8
 KiyhJQzKNsU7J5RLnmIr8Q5ELdIQXU6TBTTZ2/GgnKTRji+K9aewq3FY9/3p2V+wakIv
 LAL60EuqQGQI2aB6YlcqzvMabpmEK4zSU/ZtOkz70Q8rpxhiGTYAU9ZwJfIm4N4hyjq1
 bnMA==
X-Gm-Message-State: AOJu0YynJoPS50qpi0xu2T0werTuBQR+rwhexIwBizUCMze2qPhudfeH
 l56n6sghe184vgMf8YsejbwwlT2OM8Oyqx4+OQ7779ZPmkY1+UXaVSgverXR
X-Google-Smtp-Source: AGHT+IF46egthtxNncOylXFI3p2SQGLWD4MiAtp0qpPOqCSmLtSrifgIYiZ02isHvcy1ab+5Exgt5g==
X-Received: by 2002:a05:6602:29c6:b0:82d:3c2:9118 with SMTP id
 ca18e2360f4ac-83b1c5f0af5mr1917533039f.16.1730334378251; 
 Wed, 30 Oct 2024 17:26:18 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4de04977869sm56922173.118.2024.10.30.17.26.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Oct 2024 17:26:17 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 3/3] docs: Correct net boot conf name for MAC addr
Date: Wed, 30 Oct 2024 19:24:54 -0500
Message-Id: <20241031002454.3584-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241031002454.3584-1-adhamilt@gmail.com>
References: <20241031002454.3584-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2a;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2a.google.com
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

Q29ycmVjdCB0aGUgZG9jdW1lbnRhdGlvbiBmb3IgdGhlIGdydWIuY2ZnIHNlYXJjaGluZyB2aWEg
bmV0d29yayB0aGF0CndpbGwgYmUgZG9uZSBiYXNlZCBvbiBhIGdpdmVuIE1BQyBhZGRyZXNzICh3
YXMgbWlzc2luZyB0aGUgRXRoZXJuZXQKVHlwZSAtIDAxKS4KCkZpeGVzOiBodHRwczovL3NhdmFu
bmFoLmdudS5vcmcvYnVncy8/NjUxNTIKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8
YWRoYW1pbHRAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDQgKystLQogMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dy
dWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDVkZDRlZDg0Zi4uNzhkNDdmNDY3IDEwMDY0
NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMjU3MSw3ICsy
NTcxLDcgQEAgdmFsdWUgY29ycmVzcG9uZHMgdG8gYSB2YWx1ZSBvbiB0aGUgY2xpZW50IG1hY2hp
bmUuCiBAZXhhbXBsZQogQGdyb3VwCiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KFVV
SUQgT0YgTUFDSElORSl9Ci1Ac2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KE1BQyBBRERS
RVNTIE9GIE5JQyl9CitAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctMDEtQHNhbXB7KE1BQyBBRERS
RVNTIE9GIE5JQyl9CiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KElQdjQgT1IgSVB2
NiBBRERSRVNTKX0KIEBzYW1weyhGV1BBVEgpfS9ncnViLmNmZwogQGVuZCBncm91cApAQCAtMjU5
Niw3ICsyNTk2LDcgQEAgSVBWNDogMTAuMC4wLjEzMCAoMEEwMDAwODIpCiBAZXhhbXBsZQogQGdy
b3VwCiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctNzcyNmE2NzgtN2ZjMC00ODUzLWE0ZjYtYzg1
YWMzNmExMjBhCi1Ac2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctNTItNTQtMDAtZWMtMzMtODEKK0Bz
YW1weyhGV1BBVEgpfS9ncnViLmNmZy0wMS01Mi01NC0wMC1lYy0zMy04MQogQHNhbXB7KEZXUEFU
SCl9L2dydWIuY2ZnLTBBMDAwMDgyCiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctMEEwMDAwOAog
QHNhbXB7KEZXUEFUSCl9L2dydWIuY2ZnLTBBMDAwMAotLSAKMi4zOS41CgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
