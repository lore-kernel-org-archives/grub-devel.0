Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0ABDE77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzd-00048c-Fj; Sat, 04 Jan 2025 03:58:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzb-00048S-Eo
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:47 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzZ-0000BO-JJ
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:47 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-467a6781bc8so93276791cf.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981124;
 x=1736585924; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ndJnhSwiniWoU4PMP1R3+ncPyQCooExvCpE0VATEjTQ=;
 b=Mg9ROTe6qLssX/K3AzILIirjtIOZ3d5RlnPPSJEv71PM+fR8Cnte6p07I5/kTGku+4
 y0tQfwr2n8o3XyK4dzTmyaSFhl9fR1uAA9TVtdkHGsZo5+A8gXDiape9EcwiQDHVUXv/
 5pwsfmGskjxvSqqsngokEsgD1tAn+T8SmpfLCBX1A9P7mLPZePw3VWMS1GiWMVvM8Cx7
 6GPSHSRB2qLUpCK5FZ/0QqpKUFzyzf82yhbzo6JhMACwLdJuo69hYwm+FIvBpbeCXn0y
 lXHu1qXONTQZKC7/QBOD/Rakf0gdOi2x3Xxg5Skh9SBpzCDuFq3FbEWYMJrWzp3wB+8H
 Zwpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981124; x=1736585924;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ndJnhSwiniWoU4PMP1R3+ncPyQCooExvCpE0VATEjTQ=;
 b=la7ee7S8VcUpqZ2wmzVgiE6/wvEIGlLwnmZsBqW8IOlq/MxOscbW6h2WL38wfVEvtY
 XoNAGxM68jZ7BpgOn1c+0Dvs4n6MNy/2jTbNeTWaEU8B6HMDj0aERfn7Gyuj06NMdTz6
 60IawK6BuM2GBQzUAInKGYrn7wprCXnPAzP9aUiRAK7oTL//yt9F29yVZitT3ncWY8GR
 phmI1yGBSCX8R7fbeuAVFM2KTaqqiFBiRYVRuVGcd9O5dsMza9pwp9iHdp2wvtPj0Hon
 0g59CDWi2cVCl/S+CaYIQEayTulrmuXgjhz01haJfNORyB+ogvbwZdmEzxyumFm+Exgd
 +N5g==
X-Gm-Message-State: AOJu0YxlixVcJNbEbFfEtHxPPmshrhR5K7tIf6iq9NU1lW6d2aqI0vaH
 LP6NDsEmKMyjpLLpDRFTgY5ZOrdaCE9g8GFrpXbCYGj7r2mr4AUJenb4J5+wvUT8vdzORlJTQKQ
 =
X-Gm-Gg: ASbGncsotC0AxMbqT9Z2W1Hr0cjt/3MyadDCZc5h8ddsKfgroRGj4Iyb7TJWFHVxB3C
 Dd2xNVvYydSa5GznTrG4rKS6J0j87usiSDVYjX+ulnILd36bkKYwmUvLBr3r4RUllnw/4+udvM0
 jnS5O/6+w0DHKpkUZJNI/YwN8ysWO87u3tRuXVz5F/eujIgCT6hbxsGMe+3OZQrt8nrpYYG5uTO
 NMOeNFHK4L5FFrpJ0iMGovCyQ3+6sYC3IR42NIGKjSy1yVBDXnuLWdGUKZe8BP9jQdJcD7Ur6X9
 ow==
X-Google-Smtp-Source: AGHT+IFTwAYuWyYOESl/e8buRhTkBdGjEUWl4De9cdaDcB/KL7W/yO33Xd/aBijt9AXaUdDo1NGy0Q==
X-Received: by 2002:a05:622a:24c:b0:466:a6e4:4c1a with SMTP id
 d75a77b69052e-46a4a8e6c07mr680782351cf.31.1735981123703; 
 Sat, 04 Jan 2025 00:58:43 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:42 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 0/6] More ls improvements
Date: Sat,  4 Jan 2025 02:58:22 -0600
Message-Id: <cover.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q29uc2lkZXJpbmcgRGFuaWVsJ3MgZmVlZGJhY2sgb24gdGhlIHYyIG9mIHRoaXMgcGF0Y2ggc2Vy
aWVzLCBJJ3ZlIGJyb2tlbiB1cApwYXRjaGVzICMxIGFuZCAjMiBhbmQgZHJvcHBlZCBwYXRjaCAj
MyBmcm9tIHRoZSBvcmlnaW5hbCBzZXJpZXMuIFRoZXNlIGNoYW5nZXMKbWFrZSB0aGUgb3V0cHV0
IG9mIHRoZSBscyBjb21tYW5kIGEgbGl0dGxlIG1vcmUgbGlrZSB0aGUgR05VIGxzIG91dHB1dC4K
CkdsZW5uCgpHbGVubiBXYXNoYnVybiAoNik6CiAgY29tbWFuZHMvbHM6IFJldHVybiBwcm9wZXIg
R1JVQl9FUlJfKiBmb3IgZnVuY3Rpb25zIHJldHVybmluZyB0eXBlCiAgICBncnViX2Vycl90CiAg
Y29tbWFuZHMvbHM6IE1lcmdlIHByaW50X2ZpbGVzX2xvbmcgYW5kIHByaW50X2ZpbGVzIGludG8g
cHJpbnRfZmlsZQogIGNvbW1hbmRzL2xzOiBTaG93IG1vZGlmaWNhdGlvbiB0aW1lIGZvciBmaWxl
IHBhdGhzCiAgY29tbWFuZHMvbHM6IE91dHB1dCBwYXRoIGZvciBzaW5nbGUgZmlsZSBhcmd1bWVu
dHMgZ2l2ZW4gd2l0aCBwYXRoCiAgY29tbWFuZHMvbHM6IFByaW50IGZ1bGwgcGF0aHMgZm9yIGZp
bGUgYXJncwogIGNvbW1hbmRzL2xzOiBBZGQgZGlyZWN0b3J5IGhlYWRlciBmb3IgZGlyIGFyZ3MK
CiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDkzICsrKysrKysrKysrKysrKysrKysrLS0tLS0t
LS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNDYgaW5zZXJ0aW9ucygrKSwgNDcgZGVs
ZXRpb25zKC0pCgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
