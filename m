Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C40BCCED628
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:18:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRsx-0000Ac-H6; Wed, 09 Oct 2024 04:17:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsY-00005e-TM
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:06 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsW-000752-MX
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:06 -0400
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B15253F5D0
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461811;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=EBpACZbydHATrg79JanAczPNmdZ+g+lIxVbQMxjy87YuUx74ZSJh6IOBHo0EnRU6B
 Dvy38bJz9kM7lUKsw/AZbJVvoTXXkVs+krKDK0kQbttGl9k9Qv+GjY1dA46G+B8X/w
 Ybx/V8HZmkfVE35sd4Yiin2tCt3N8qkdQvyFaargVAHIAzCJUjh/S5C2iaogCLeQPs
 3CnIH4vKapdV4nK2NnUxnbr+q7H87GreVGFcXFW8QJRqjQoB1D3ip3gNc+BYn/m3v5
 SlNlWAl+x+9FugvSUpQeLl7sTNncLn3LY/F2rW9/iDjD/i7JsfvyyTdayBlQWPNdM5
 qBvkzcMRw2TJw==
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5398b9176dcso5598885e87.2
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:16:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461809; x=1729066609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 b=OLMhB/hMB2F8UKsY76hNEPmagO2H4SJAqAWtfHXRDNgiZW9MPvwXQmxrwvcKlipwMJ
 VskHrm8Hkq7MUMiuBYPBjLzymiowHULRrmbWAfPlAep5DaOM0+QNZ3pt7x8CtJn2j5y8
 lLkyWEgbiMINBcOxzOpOvETvPWPqg5MOWUA6HSmYNQgQA9PHyuOYYRS2lYtnNQ5yaOiJ
 W5lnD3RnbT1g4hKUBRCWKpRs35HhU0kqbdymENI9z3p78V70U3WVdnVhrCqNZrRkuv8q
 qfRMNwB8H1XWMbE2CMwaBKmgiGCq27iZdlmmdIv3/vq83NyeL3s5yidsrU3ylYP3iYKb
 c8lw==
X-Gm-Message-State: AOJu0YyWjn/n2fnmNWew2zZqWlyE9dl3/k7gYNQEmESuemUNn4enwBi/
 is99xV7HIDXUuJn48u9uPKHHPJ0FrmGYpeakdLLIAmrJqWJ4v5CBFzwl5DvKjoFTtPDs1ls1aUn
 OFgXdJg/PIDkmObD3HVuJ+8u84j6OLIkgwGqAR5E1cW9HXtm/+aPBW7hFGl9tIhQ7xZjYx3kt
X-Received: by 2002:a05:6512:3988:b0:539:9360:b288 with SMTP id
 2adb3069b0e04-539c48d93f7mr771416e87.34.1728461809041; 
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGzj+t3xDUZaOSlRJfokC/eqr9eDGlt36s9FiqzjLRGtAzCHkxLkw4mgjiX4p4yac152/xu6A==
X-Received: by 2002:a05:6512:3988:b0:539:9360:b288 with SMTP id
 2adb3069b0e04-539c48d93f7mr771397e87.34.1728461808560; 
 Wed, 09 Oct 2024 01:16:48 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:48 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 01/10] modules: make .module_license read-only
Date: Wed,  9 Oct 2024 09:16:36 +0100
Message-Id: <20241009081645.27489-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241009081645.27489-1-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IC5tb2R1bGVf
bGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0aGUKU0hG
X1dSSVRFIGZsYWcgc2V0KSBpbiB0aGUgbW9kdWxlJ3MgRUxGIGhlYWRlcnMuICBUaGlzIHByb2Jh
Ymx5IG5ldmVyCmFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3NzaWJseSBiZSBjb3Jy
ZWN0LgoKVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3QiLCB3aGljaCBjYXVzZXMg
dGhhdCBmbGFnIG5vdCB0byBiZQpzZXQuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpv
bmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRq
ZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3Jp
QGNhbm9uaWNhbC5jb20+ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2RsLmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwu
aCBiL2luY2x1ZGUvZ3J1Yi9kbC5oCmluZGV4IGNkMWY0NmM4Yi4uNzUwZmM4ZDNkIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTE5LDcg
KzExOSw3IEBAIGdydWJfbW9kX2ZpbmkgKHZvaWQpCiAjZGVmaW5lIEFUVFJJQlVURV9VU0VEIF9f
dW51c2VkX18KICNlbmRpZgogI2RlZmluZSBHUlVCX01PRF9MSUNFTlNFKGxpY2Vuc2UpCVwKLSAg
c3RhdGljIGNoYXIgZ3J1Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0cmlidXRlX18gKChzZWN0aW9u
IChHUlVCX01PRF9TRUNUSU9OIChtb2R1bGVfbGljZW5zZSkpLCBBVFRSSUJVVEVfVVNFRCkpID0g
IkxJQ0VOU0U9IiBsaWNlbnNlOworICBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9saWNl
bnNlW10gX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24gKEdSVUJfTU9EX1NFQ1RJT04gKG1vZHVsZV9s
aWNlbnNlKSksIEFUVFJJQlVURV9VU0VEKSkgPSAiTElDRU5TRT0iIGxpY2Vuc2U7CiAjZGVmaW5l
IEdSVUJfTU9EX0RFUChuYW1lKQlcCiBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9kZXBl
bmRfIyNuYW1lW10gXAogIF9fYXR0cmlidXRlX18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTiht
b2RkZXBzKSksIEFUVFJJQlVURV9VU0VEKSkgPSAjbmFtZQotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
