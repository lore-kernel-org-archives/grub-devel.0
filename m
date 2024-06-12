Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A32EC41513
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:57:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQLp-0000mx-Ih; Wed, 12 Jun 2024 11:57:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLj-0000fS-CW
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:23 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLh-0000Hf-1b
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:23 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D21CD3F699
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718207837;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=KV0Jdhwu/iFT2ec4Rktv24SOWoWFhz21lFFWbXVbDAKqAFsvSTN6tR1FbV4shtmxV
 yvf5EBcgL8TQLK78OFL0ObToaMGU3k5gItxYsbvqKZKD8XJ0xwHHLwaQLdKK32X/Dh
 d5yVfoppqk1LlH0omP1VyUS5bbYddfMC7JVb+yUaCqEvafGYeIs9h0VJGKqr3aAmR6
 U7RsQIaZ+UhcKasB+l3RNZ4HLNbairG5woj5V9KdTl2Ipu9+ll6CGekopRykZfvI9x
 W7O9i6/SekuUVfy1m5Vf9PiLMXS6JrRUiRCVh345L8UKlvCe7yJph+VwVCKGU0rKIE
 Z0xPG6iO0YaRg==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-35f2030f868so19631f8f.2
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:57:17 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718207836; x=1718812636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 b=aLBUL/YEEsHHQUbBg59vqWYXzSdmvYZJ+VB2skUca1E1Lsh/uJnhEEJdyYebn+Cs4u
 8B0DqL7guk8v2CO1xEYI8hpTs2ww2MvHGNQf1hc9h7N/DiFLxjtFuv2Q2E3xy+vTYN+a
 0oce7SaaG/+LVpaO7Vc4QIo1iVqSLmGKERgfQfNyF4nkI7T3wBpt037fYWDF6XDfbz4J
 KnDO+IxuBZLg0qMEbe7rmbNcGaLddHQE1zOOCtEl7ZhE5eZPWntt5EB4OXuyDplt6Fj6
 yM5sEC/gUDpJqKm8BGsxgKdvk1xga+hcU/IijIz8nuqSuelpZLlsD5ekhuey9z8cipQw
 3p3Q==
X-Gm-Message-State: AOJu0Yxgr1HZqB49txmSc4i81nBwTGKuTkHdJXOYk6HsQpR8h3Zw43ga
 0hNY1AmdL4Klpru2tbS63ITm08whWGeRW9QQWVbu9pLiPtt0Ble7ljuiuU7jlQ8RumX+DM48del
 vNBdyZAmabrffViUdD+2+GAz9q6DxJk0nuqc/ly2a0Ok8h8a0du5bfeGlrs7mfo0cW1B41m84
X-Received: by 2002:adf:fa4e:0:b0:354:df31:6dfc with SMTP id
 ffacd0b85a97d-35fe89383f8mr1859680f8f.58.1718207836572; 
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHe5qI5Uou3NagKAQb1/ZaFF9ZMQYEuLoVpQ7Yesa4oAk927QR6sSh0tQTfgEYgzmgn9zPL/Q==
X-Received: by 2002:adf:fa4e:0:b0:354:df31:6dfc with SMTP id
 ffacd0b85a97d-35fe89383f8mr1859665f8f.58.1718207836347; 
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f116540d5sm12640063f8f.15.2024.06.12.08.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 01/10] modules: make .module_license read-only
Date: Wed, 12 Jun 2024 16:57:04 +0100
Message-Id: <20240612155713.2195958-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240612155713.2195958-1-mate.kukri@canonical.com>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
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
