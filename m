Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45110C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:05:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASil-00031T-Ip; Fri, 24 May 2024 07:04:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASii-0002zu-PT
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:20 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASig-0001cV-WE
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:20 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AEB1641203
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548645;
 bh=ILASa4C8gaoK+gYsxF24xDAZxbDAa2pFMvBO1k40Xls=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=rxO5ZKdy9S65o1jTV5qqa/m0Tabg6YJFQ4MNlXRtzxEjPVG1juvZMvuOmIHiterWd
 1Uc+7j21B6613QdMFihAZcudmKZYAu7fxZE3xLtHgYm+Bpdr+aIyBYlG3BZHe5kp4E
 Ky4t4qzxmkSWXSpCAZEMjyn9MHvFssX2tn4MDGpqEC4Dgg7kmD/rpBwqGjszKEPmqH
 4TY73g1mKWZtDHcKjBjWhVqNZujaWwgVUkWzOHw0lqO4SNzySkaqctFAy5ngWCQ1rE
 7laGzWJCSKHyjzoVDM5ryMAoorw6Lf0Dc2pMfuApt1xXRTh+m1LKLGFVlJ9gkd/q/l
 bBebBHQ0EFrmA==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-420151eb455so749225e9.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548645; x=1717153445;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ILASa4C8gaoK+gYsxF24xDAZxbDAa2pFMvBO1k40Xls=;
 b=ZnlRWSo91iUQaZ+lMeWVQv+F/mu3Ks6s3cAeC60Jv/4gmBOovKzH9CGEmlVleSjIBk
 UVyqJA7IsqAOc/63T7HsY14r94R7b7dHZmeadZ+fQDsfXLCp817AxqwWlJ22M3/cilCY
 mQbCwX2P3cQrvvargolTYaxwMrN3fLH4ghV52rY2NTA9jOr9hsmb5xwjuM0DcxKYbC+n
 HQfdSYk7vuExy05swy9DBP07l5tODyQfxqA94NzbUHa4HQVPzMwT0O/HfQJW7SXcuMVH
 yOzqeUdxFyMtlemUPQw8ChbkOppGavHeo96SBi1jN/Xb1tKICVaHFJHmj0O/dP48gyrv
 SqkQ==
X-Gm-Message-State: AOJu0YzWq3WdDnh18g4V7nPaat3hRszEgJw9Yhu4YXYGfi2GVX96udPs
 vZ5hkvmhGrDWMTEr5sod22vaMOR2PXEC/hVTqglID0pKdJRlmCWbLkyVktB6v1c1aucRP/19hYo
 hUN15Hocf6SrqugstThqG+SPNXkT5gLX4OggpnSJmanEAm5forLaw2CEmZ7DY6+mBnFIcSLArNH
 8=
X-Received: by 2002:a05:600c:a3a8:b0:41f:e7e6:7f4d with SMTP id
 5b1f17b1804b1-421089fe331mr14858435e9.27.1716548645323; 
 Fri, 24 May 2024 04:04:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH/c4Upzl/kjy+HkmM6/m3qzXvpQ5KbV/bWZLsPFE3c2URjogusPv7e8bIIuSLvx5PVoyPpEg==
X-Received: by 2002:a05:600c:a3a8:b0:41f:e7e6:7f4d with SMTP id
 5b1f17b1804b1-421089fe331mr14858315e9.27.1716548644953; 
 Fri, 24 May 2024 04:04:04 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:04 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 01/15] modules: make .module_license read-only
Date: Fri, 24 May 2024 12:03:48 +0100
Message-Id: <20240524110402.203880-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
bmVzQHJlZGhhdC5jb20+CihjaGVycnkgcGlja2VkIGZyb20gY29tbWl0IGY2NTYzZTE1YmI0OTBi
Yjc2YTFhOTVjZDM2NDhmZTAzZDExMzRkMTQpClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxl
cnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3Jp
IDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2RsLmggfCAyICst
CiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUvZ3J1Yi9kbC5oCmluZGV4IGNkMWY0NmM4
Yi4uNzUwZmM4ZDNkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZGwuaAorKysgYi9pbmNsdWRl
L2dydWIvZGwuaApAQCAtMTE5LDcgKzExOSw3IEBAIGdydWJfbW9kX2ZpbmkgKHZvaWQpCiAjZGVm
aW5lIEFUVFJJQlVURV9VU0VEIF9fdW51c2VkX18KICNlbmRpZgogI2RlZmluZSBHUlVCX01PRF9M
SUNFTlNFKGxpY2Vuc2UpCVwKLSAgc3RhdGljIGNoYXIgZ3J1Yl9tb2R1bGVfbGljZW5zZVtdIF9f
YXR0cmlidXRlX18gKChzZWN0aW9uIChHUlVCX01PRF9TRUNUSU9OIChtb2R1bGVfbGljZW5zZSkp
LCBBVFRSSUJVVEVfVVNFRCkpID0gIkxJQ0VOU0U9IiBsaWNlbnNlOworICBzdGF0aWMgY29uc3Qg
Y2hhciBncnViX21vZHVsZV9saWNlbnNlW10gX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24gKEdSVUJf
TU9EX1NFQ1RJT04gKG1vZHVsZV9saWNlbnNlKSksIEFUVFJJQlVURV9VU0VEKSkgPSAiTElDRU5T
RT0iIGxpY2Vuc2U7CiAjZGVmaW5lIEdSVUJfTU9EX0RFUChuYW1lKQlcCiBzdGF0aWMgY29uc3Qg
Y2hhciBncnViX21vZHVsZV9kZXBlbmRfIyNuYW1lW10gXAogIF9fYXR0cmlidXRlX18oKHNlY3Rp
b24oR1JVQl9NT0RfU0VDVElPTihtb2RkZXBzKSksIEFUVFJJQlVURV9VU0VEKSkgPSAjbmFtZQot
LSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
