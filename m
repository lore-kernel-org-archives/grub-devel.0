Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8659C25B75
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:03:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aM-0001Ro-Qy; Mon, 03 Jun 2024 05:02:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a9-0001Dd-CX
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a6-0005NW-1q
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 359913F18B
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405334;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=rynqPrgNCCwkT2KSPkUvXI2rb4pjN1OSM9gjNeYX150F4S0XN7QQLrSXdK2E2A6Pt
 4oeMY+fV3Uzhzo7Wtal4gGSXp6boenSSmf9QYcPIns4hOuBHLD6A5Q3ihl+bBBkNdx
 6+cLKt22npIWF2QvsWJND3qVyHZfIN0ExZavY2A34ZoTzsxFHL8AFIy95xJTZRCKzu
 N+jEJTtrcl4oAuTgzC6O34vtCa4lP1p8ICtr836KwEWkT1EZJ6LE0tt1n9P34k5S8q
 FMxA3NZXYZ/U47EXOHPhMT6LidEBFGkE/WG/p6yqIpuJwSPpL7Q43r2pcraRJdtVzI
 86KeGXDd1XGWA==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-35dca0dc826so2664133f8f.1
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405334; x=1718010134;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 b=X9lyVCE+EIjmPjaWczh65U78r76X8PHaztFcDp+tEnTuyRQXuVKhaJUPK6NSwq0RLU
 p3bN3TTY9jhSHZtO4tgDG32IU/g90arN/Z/K3rWFIVmp6aBxXXlQqEBKsfajwjdV23Mg
 hrUXr5FSjgqayGsqVK4dLqLZtsBmarttWMX6SfnTaVy9CpzZuKJUk/Rm4Byg2w3JvGuy
 mVjvVsxJYa5wEViRv5Mfd+i0MfwY6LvmNIt4joThmt1OlzB9VejJv3bvhc4c9JdPDtjM
 VjuXe0sVnBThqsVENzYFhX4m1XZwr4ryHaUOMyqLW5O/yGtIjyCh95zLd0PrXV6n9J/R
 rJfw==
X-Gm-Message-State: AOJu0YzlxzsnHdoZHq7CZKLNQu7rx2OaatIAZR4SVmMRE3GO+hjEXqlT
 H7KQGFb7XXx8pOUN4mIZD3gGKhxNmQD4QhI/fkXmmLc9gr3IItarevtUbDVvAcQ4ZJC5C7hQmiZ
 vQ+f58+9R6z3PN1pKIgGML+rWP0yqwB45dQARXyJpoFy6n53zXRmUPic9XTfvsjced9HfimU/j5
 Y=
X-Received: by 2002:a5d:5643:0:b0:355:2ee:9f09 with SMTP id
 ffacd0b85a97d-35e0f2a3f93mr5614106f8f.41.1717405333822; 
 Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGiFzfpJD8Iurp+GQRUnqBgzDZ94rEi4h1B9CyqfCA/EhO3wSKUXy8n63Z73kiPv+gEu63O0w==
X-Received: by 2002:a5d:5643:0:b0:355:2ee:9f09 with SMTP id
 ffacd0b85a97d-35e0f2a3f93mr5614095f8f.41.1717405333590; 
 Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 01/10] modules: make .module_license read-only
Date: Mon,  3 Jun 2024 10:01:59 +0100
Message-Id: <20240603090208.337999-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603090208.337999-1-mate.kukri@canonical.com>
References: <20240603090208.337999-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IC5tb2R1bGVf
bGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0aGUKU0hG
X1dSSVRFIGZsYWcgc2V0KSBpbiB0aGUgbW9kdWxlJ3MgRUxGIGhlYWRlcnMuICBUaGlzIHByb2Jh
Ymx5IG5ldmVyCmFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3NzaWJseSBiZSBjb3Jy
ZWN0LgoKVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3QiLCB3aGljaCBjYXVzZXMg
dGhhdCBmbGFnIG5vdCB0byBiZQpzZXQuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpv
bmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRq
ZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3Jp
QGNhbm9uaWNhbC5jb20+ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvCi0tLQogaW5j
bHVkZS9ncnViL2RsLmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUvZ3J1
Yi9kbC5oCmluZGV4IGNkMWY0NmM4Yi4uNzUwZmM4ZDNkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTE5LDcgKzExOSw3IEBAIGdydWJf
bW9kX2ZpbmkgKHZvaWQpCiAjZGVmaW5lIEFUVFJJQlVURV9VU0VEIF9fdW51c2VkX18KICNlbmRp
ZgogI2RlZmluZSBHUlVCX01PRF9MSUNFTlNFKGxpY2Vuc2UpCVwKLSAgc3RhdGljIGNoYXIgZ3J1
Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0cmlidXRlX18gKChzZWN0aW9uIChHUlVCX01PRF9TRUNU
SU9OIChtb2R1bGVfbGljZW5zZSkpLCBBVFRSSUJVVEVfVVNFRCkpID0gIkxJQ0VOU0U9IiBsaWNl
bnNlOworICBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9saWNlbnNlW10gX19hdHRyaWJ1
dGVfXyAoKHNlY3Rpb24gKEdSVUJfTU9EX1NFQ1RJT04gKG1vZHVsZV9saWNlbnNlKSksIEFUVFJJ
QlVURV9VU0VEKSkgPSAiTElDRU5TRT0iIGxpY2Vuc2U7CiAjZGVmaW5lIEdSVUJfTU9EX0RFUChu
YW1lKQlcCiBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9kZXBlbmRfIyNuYW1lW10gXAog
IF9fYXR0cmlidXRlX18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTihtb2RkZXBzKSksIEFUVFJJ
QlVURV9VU0VEKSkgPSAjbmFtZQotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
