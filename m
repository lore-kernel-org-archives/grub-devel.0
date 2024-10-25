Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95B35D10399
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 01:38:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t49Hl-0004ZX-S3; Thu, 24 Oct 2024 21:38:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hh-0004ZP-FZ
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:37 -0400
Received: from mail-il1-x12e.google.com ([2607:f8b0:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49Hf-00010b-Qk
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:37 -0400
Received: by mail-il1-x12e.google.com with SMTP id
 e9e14a558f8ab-3a4ccfde548so4635125ab.1
 for <grub-devel@gnu.org>; Thu, 24 Oct 2024 18:38:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729820314; x=1730425114; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Tzkp4WXo1ft/S1wog22tS6rDRYZ1WGlQLx+6P3RGn7A=;
 b=KdyaMKYAUXhyOHd2yATfJURv21p2arZdBgfTDskh8Hp26XL+DmOO1W3kbdDn/RQlaL
 wuHhLFigMlsrfejtMiZbYPrUu87wzEonwhZuhaToc+opMJFmikuSq+QF5dihzFZH/OSD
 aUsufm5PED6jHhPO6R7NvAf/kUMkcLBWqmvD5DvzhiQJs7Pj99xI0LwY3xnDRBJgOkS8
 CGdARWBMcwkDIbVu21q33lDwno6GqQ3WqJlufZgvjQKburbJN24FCTIYGdOtUKrW0nhP
 MDCAvMrkLFnDDsEeByDbO1rHdyeHGomjN1UOflNILtFWPtJsTed8YqJOcKBfHeKE2Rci
 cAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729820314; x=1730425114;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Tzkp4WXo1ft/S1wog22tS6rDRYZ1WGlQLx+6P3RGn7A=;
 b=JuhBPfc7/PLhSwnFn3DXfzGiyei2Dorle3VUfZUzVR1r/0R/RCrce7vDwsXXESWMLr
 CKwrirXeg4nzFPjDkkLhJKQDZoZYnKTrbhtIYPMuoyofTcDS67B202ho7JF5Q3Ni94cj
 qrrJw1BFLAcBTllvIukYeD6DLLehLxy1RcLW+rQYpxn9Bl0jWmWiupYDU2eawxvzQtsK
 NVsNAdiGbluF6bluCJSlAOGxJ8iK3i8hi+iI81qaJWV1iVXPGriWTfQYu7uNALEUyvh0
 DfDl6sZm7YOzD/8egoy0XfRn/B2YQN7iBpUpg+f/HN6E5inw/igP/OTB9xdpOBMrsfxW
 kBwg==
X-Gm-Message-State: AOJu0YxERxdNaMpm+o7ocXgbzb6YfbaWBEmXwT3O5gOpFKVeHrBKsQGo
 L+qBO0/pvtObP01rx8w1PV573BOAqkwu+RkQ8+ZYNbja+Bgh+NYCGHqFygra
X-Google-Smtp-Source: AGHT+IHLuJUWd1aRJ5V5MqFVrvpP6EnoYeuny3snSDzT0hkxUkvo53Qs0o6C/0FN1MvaC2CxlMju5A==
X-Received: by 2002:a05:6e02:20c8:b0:39d:3c87:1435 with SMTP id
 e9e14a558f8ab-3a4de6f6b3dmr30959755ab.1.1729820314249; 
 Thu, 24 Oct 2024 18:38:34 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4dc727b06c2sm23700173.163.2024.10.24.18.38.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Oct 2024 18:38:33 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 1/3] docs: Small Fixes for Network, Secure Boot, PXE
Date: Thu, 24 Oct 2024 20:37:52 -0500
Message-Id: <20241025013754.10532-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241025013754.10532-1-adhamilt@gmail.com>
References: <20241025013754.10532-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12e;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12e.google.com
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

Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBweGVfZGVmYXVsdF9zZXJ2ZXIsIHB4ZV9kZWZhdWx0
X2dhdHdheSwgYW5kCnB4ZV9ibGtzaXplLiBPbmx5IHB4ZV9kZWZhdWx0X3NlcnZlciBpcyBhY3R1
YWxseSB1c2VkIChhbGlhcyBmb3IgCm5ldF9kZWZhdWx0X3NlcnZlcikgc28gY2FwdHVyZSB0aGlz
LCBhbmQgcmVtb3ZlIHRoZSBvdGhlciB0d28uCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUu
b3JnL2J1Z3MvPzU0NDgwCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0
QGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE3ICsrKy0tLS0tLS0tLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDJlYTZjNTZkMS4uNjJk
YWNlODI4IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpA
QCAtMjY4MCw2ICsyNjgwLDkgQEAgVGhlIGRlZmF1bHQgaW50ZXJmYWNlJ3MgTUFDIGFkZHJlc3Mu
ICBSZWFkLW9ubHkuICBUaGlzIGlzIGFsaWFzIGZvciB0aGUKIFRoZSBkZWZhdWx0IHNlcnZlciB1
c2VkIGJ5IG5ldHdvcmsgZHJpdmVzIChAcHhyZWZ7RGV2aWNlIHN5bnRheH0pLiAgUmVhZC13cml0
ZSwKIGFsdGhvdWdoIHNldHRpbmcgdGhpcyBpcyBvbmx5IHVzZWZ1bCBiZWZvcmUgb3BlbmluZyBh
IG5ldHdvcmsgZGV2aWNlLgogCitAaXRlbSBweGVfZGVmYXVsdF9zZXJ2ZXIKK1RoaXMgcGVyZm9y
bXMgdGhlIHNhbWUgZnVuY3Rpb24gYXMgQHNhbXB7bmV0X2RlZmF1bHRfc2VydmVyfS4KKwogQGVu
ZCB0YWJsZQogCiAKQEAgLTMzMTAsOCArMzMxMyw2IEBAIFRoZXNlIHZhcmlhYmxlcyBoYXZlIHNw
ZWNpYWwgbWVhbmluZyB0byBHUlVCLgogKiBuZXRfZGVmYXVsdF9zZXJ2ZXI6OgogKiBwYWdlcjo6
CiAqIHByZWZpeDo6Ci0qIHB4ZV9ibGtzaXplOjoKLSogcHhlX2RlZmF1bHRfZ2F0ZXdheTo6CiAq
IHB4ZV9kZWZhdWx0X3NlcnZlcjo6CiAqIHJvb3Q6OgogKiBzaGltX2xvY2s6OgpAQCAtMzc1NSwx
OCArMzc1Niw2IEBAIGR5bmFtaWNhbGx5IGxvYWRlZCBmcm9tIHRoaXMgZGlyZWN0b3J5LCBzbyBp
dCBtdXN0IGJlIHNldCBjb3JyZWN0bHkgaW4gb3JkZXIKIGZvciBtYW55IHBhcnRzIG9mIEdSVUIg
dG8gd29yay4KIAogCi1Abm9kZSBweGVfYmxrc2l6ZQotQHN1YnNlY3Rpb24gcHhlX2Jsa3NpemUK
LQotQHhyZWZ7TmV0d29ya30uCi0KLQotQG5vZGUgcHhlX2RlZmF1bHRfZ2F0ZXdheQotQHN1YnNl
Y3Rpb24gcHhlX2RlZmF1bHRfZ2F0ZXdheQotCi1AeHJlZntOZXR3b3JrfS4KLQotCiBAbm9kZSBw
eGVfZGVmYXVsdF9zZXJ2ZXIKIEBzdWJzZWN0aW9uIHB4ZV9kZWZhdWx0X3NlcnZlcgogCi0tIAoy
LjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
