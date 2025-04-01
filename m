Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29222C36014
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:27:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYpn-0005Hd-PH; Tue, 01 Apr 2025 06:27:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpj-0005GW-VQ
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:03 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpi-0002K1-Gx
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:03 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9DF73400DF
 for <grub-devel@gnu.org>; Tue,  1 Apr 2025 10:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1743503216;
 bh=KFolEdF/8rzlpHQ56yoFEhYIyqziuFk6O2W0N+2JqdQ=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=QVs5K+3i+q9f2RfiAWWizyOkoaRqjX0fkJ2Qo39vvEKb+XvkfBifVDgGbbKx2O5EL
 7U8Oanc6Ee8kKYBEJByj6natqF2WHskjj4ufpg8G+bnE9nUlGpsgMu3T9sUpmzd/UU
 C2D1bDP+tmIoCb7rYHLsV+gN+1EcYLvQ5jqtu9gn0QHk6bAQ/hECZJ5Tc5TnDvXmnk
 g3gPnNfi2/xwbOzKge3F+o2RbXWe3Q29x5vYA9NK94N6+4+v2Y5TvX5gwOze7wAG/F
 dO/1NHDGuJ2LSdT0aImJ6W15yVzbNLkWeFlxL82LpAXyIIRQoFpSkYZvqnbYe++gpc
 jdnOkcyLKYJrg==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-3912d9848a7so3227618f8f.0
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:26:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503211; x=1744108011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KFolEdF/8rzlpHQ56yoFEhYIyqziuFk6O2W0N+2JqdQ=;
 b=wG6WxFyklXNF5Q7O5Up5lyMijQuSofyL+T8QQ5+R80NTUCQogdBkHxZ4qdMSYxUdRl
 m7uBxV1mx0CUUGklG+r8Hr4iXppaPb0ElkHNs+hdWd/oF9GwU2myLRZApEKsiSLHmeGx
 WgesGY9cgTO7645TG5RvabuN1xNvU92ZvpW7+4C312lfUqvYmh3dgSdpxHey66vNmgPg
 Ena1HT4YOWB3YkrzdzhbBLIuzWxw6PNOsvXQgA0+UDnT+vlDBL6w3XDsNdO4kD0G3WHf
 iJyY3IYC4XqqxEPQ6Xyzh+Uvx7zvKNxo38K/jVkOq5yjVBoYLvFNKILsFeWciTi7vY5h
 j+7w==
X-Gm-Message-State: AOJu0YzYx/25L3ovzSfBPofp7BIVhClAqcAAOIerIuozyRr5Pe7kZcmC
 xKXl9+pJK2NCvpdEw9zrDfGlUBmwpLcNgu28QcoPcHlJrRo99mC53fLw615/8tUN3LIdMtEuXYl
 V3w6GnMWMG2I1o2YrGxNJPkoKEnOzy5klUKXo2KNc8tg+Ds+7GPvIy7SqB8izOMmFlXFxyDTU
X-Gm-Gg: ASbGncuVvxJ7icZS0s+uteqOTCyunGJXLoj0FxHJ8fVOUJ9yv7I6FebVFSUW6ReVcVk
 DCQhAivkXH64t5akIY0+qhLYro2BMkYEEVmCm+1eFWOteXX78EzyEa81b3c5awrCbQ9L3kW3QHC
 3PxJ3YqwdteKiXt40K6WHtvXPiQLCtmpt/ZrPHilWkx3y/qB5I/gE0N2xHFDOwT+nrDSpYo54tb
 B/7JO9r6fUFHjRGmAoRMHlzvAAq8z1sn3vI+R9ZdD3JVS3SfYpP4xM+Yzos8iNP0Srd6RiZuGCo
 rAGY/ElkblwKChRMPAo2HJBoGOCO9LgFs3FW3TiMEhHY5P64kY14aLW30Xl0UFLr1CeN7ukbkMp
 ggwtDqChBGa+i3TJeiqm42qU=
X-Received: by 2002:a05:6000:250d:b0:39c:2673:4f79 with SMTP id
 ffacd0b85a97d-39c26734fe7mr1056664f8f.26.1743503211524; 
 Tue, 01 Apr 2025 03:26:51 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHwfd/iIEyeJ3Y1x2KGlFkbfYU1gcaSuJyypx9NQ21aSorHyNE9GSdGDlkpgZuTO/DgsjJiyQ==
X-Received: by 2002:a05:6000:250d:b0:39c:2673:4f79 with SMTP id
 ffacd0b85a97d-39c26734fe7mr1056646f8f.26.1743503211230; 
 Tue, 01 Apr 2025 03:26:51 -0700 (PDT)
Received: from lungo.pbs.mkukri.xyz
 (3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.2.4.0.0.0.b.8.1.0.b.8.0.1.0.0.2.ip6.arpa.
 [2001:8b0:18b0:42::3]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c1845e66esm7766464f8f.18.2025.04.01.03.26.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 03:26:50 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 5/5] loader/efi/linux: Use shim loader image handle where
 available
Date: Tue,  1 Apr 2025 11:26:45 +0100
Message-Id: <20250401102645.126390-6-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250401102645.126390-1-mate.kukri@canonical.com>
References: <20250401102645.126390-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.198,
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAxNCArKysrKysrKystLS0tLQogMSBmaWxl
IGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXgu
YwppbmRleCA5Y2Q4NGFiMTIuLjE4MjlkNTY4OSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCkBAIC0yMDYs
MTEgKzIwNiwxNSBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90
IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgIG1lbXBhdGhbMV0uaGVhZGVy
LnN1YnR5cGUgPSBHUlVCX0VGSV9FTkRfRU5USVJFX0RFVklDRV9QQVRIX1NVQlRZUEU7CiAgIG1l
bXBhdGhbMV0uaGVhZGVyLmxlbmd0aCA9IHNpemVvZiAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCk7
CiAKLSAgc3RhdHVzID0gZ3J1Yl9lZmlfbG9hZF9pbWFnZSAoMCwgZ3J1Yl9lZmlfaW1hZ2VfaGFu
ZGxlLAotCQkJCShncnViX2VmaV9kZXZpY2VfcGF0aF90ICopbWVtcGF0aCwKLQkJCQkodm9pZCAq
KWFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOwotICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NV
Q0NFU1MpCi0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5vdCBs
b2FkIGltYWdlIik7CisgIGltYWdlX2hhbmRsZSA9IGdydWJfZWZpX2dldF9sYXN0X3ZlcmlmaWVk
X2ltYWdlX2hhbmRsZSAoKTsKKyAgaWYgKGltYWdlX2hhbmRsZSA9PSBOVUxMKQorICAgIHsKKyAg
ICAgIHN0YXR1cyA9IGdydWJfZWZpX2xvYWRfaW1hZ2UgKDAsIGdydWJfZWZpX2ltYWdlX2hhbmRs
ZSwKKwkJCQkgICAgKGdydWJfZWZpX2RldmljZV9wYXRoX3QgKiltZW1wYXRoLAorCQkJCSAgICAo
dm9pZCAqKWFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOworICAgICAgaWYgKHN0YXR1cyAhPSBH
UlVCX0VGSV9TVUNDRVNTKQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJj
YW5ub3QgbG9hZCBpbWFnZSIpOworICAgIH0KIAogICBncnViX2RwcmludGYgKCJsaW51eCIsICJs
aW51eCBjb21tYW5kIGxpbmU6ICclcydcbiIsIGFyZ3MpOwogCi0tIAoyLjM5LjUKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
