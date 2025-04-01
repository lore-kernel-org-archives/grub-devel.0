Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBA92C36018
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:28:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYpj-0005Fz-3E; Tue, 01 Apr 2025 06:27:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYph-0005FB-KP
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:01 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpe-0002J5-Oo
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:01 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 5590740060
 for <grub-devel@gnu.org>; Tue,  1 Apr 2025 10:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1743503212;
 bh=0/bmi42o4WKdGlYWaLUdPrGnbcRT2F0SLFdWdlvNWck=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=NEunCYP+KOqe1N7n9zHHzq9R504GmO5+nU0lxZXxDsIlPMV4Pw7E3TM//f9rDd9Fl
 QyA2UcGd7EuZsP4OSTOwDhDbGk38K2AK7RW636YD/221M7INyltq9MUu/BBhoQRhCA
 9Waj9UU05moD47jSuuZFA0AOnaKNN/a/K9DGiG/NQTqFg+tS6VQypoK2/sEIxTxqJ3
 yoN9WTx9D547K+Zvby0l1ptxK6oaunBIh6aDXs0SvMYEkRxtdoKaLgB/7yd8P7m3kA
 78KLKHKhHGNrPa5Puq0GVg49GZ251TevlvFjw1tHIQW+8JOedrz7+gcW3MsIY22Kpy
 gNQ52x+u1kbzg==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-39c1b1c0969so1557824f8f.1
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:26:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503211; x=1744108011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0/bmi42o4WKdGlYWaLUdPrGnbcRT2F0SLFdWdlvNWck=;
 b=jh1vUSZaub8fEoLnYhbEWaGnB7Lw3a/p0ZbTETIKF5W46gD8uovhfeyLqPUo6rqY8e
 JQgWLA/GjE9LpmSNTbgZMx8uOXXF98Dnb9RXanq8htzKcdsCJspclZH62gSw3ZGxepi+
 188mYfO3DEbXdzL+g2Ki+1d3NgicCz4/uNriTUdME945SUkYNHpqnob1Q+4Vla6PBhcK
 EA/QflVNE1f/xHb8OezjPfA4wfW/edl3VAF1F3RGH0F14VhNekITnDotIRrX/xdeXNQs
 1VBIzon9pDMhCZzGv3TP6bf655nW7W+gyB06nLzAdP8UXlKIlzdkde5YD1zEUMMvC/bc
 zScA==
X-Gm-Message-State: AOJu0YxCoJkElORg/Uxz+V1qtnI8tLZOwzyZbmPC83HQSfXsE+5t3Dmc
 9iM2PDzbmGsDR+iQd1kwSYa/usYkcOWVx8QcMo0ca20jUdLNUmBaw8SDs5RN/j8addwdGwyxWEL
 KzguL8G+jAcgUC7xIsOdKuXOIh/mXACY13XdZglw/ZBBnJ9Qg9dIhrSEnpEFIlYZYTslcMJod
X-Gm-Gg: ASbGncsPfwMOgW+6syzWeLbz5bq1CbfFt8GTDAwliYM5be2f9LGuJYZMZPwBqKtriA5
 AVTPNzm3q1JY6wGLThorywAi+bH1y3lTK9YyOEjuIzawjxABcXReDe3JJHTd3VpKsFKO/BtGHuJ
 uNfSINroXsdE+ZDroanW9egnx3oCsDkwOFh5Lp1KYfQGiJIKSuHuUzeX4CxE9dsGbM9d5q59k1+
 5d5VvySuMLp+/P8p//47X+xRWUC4jIAKK8gc9cWRVGSmjIdMk/IRAuYr0RWru5p7rvMX3+CQZsC
 3YxvJXPmL/DGcIsY3mo6fNnDwEB3G85xmAhNDcxJ+GhjBicRLsRgywpOd/IdlsJgIZIIJMQ5oG8
 qRGd4Tpyi4SBl/kgpWghBC30=
X-Received: by 2002:a05:6000:4203:b0:391:2c0c:1247 with SMTP id
 ffacd0b85a97d-39c120cbaf2mr9547573f8f.1.1743503211003; 
 Tue, 01 Apr 2025 03:26:51 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHMB+f+gS9ESyWo+gHNtY8YGwqnUR+goX7MkgMHMvIp01uCsZJF4FzKVYDDB312mmvPA6yL+g==
X-Received: by 2002:a05:6000:4203:b0:391:2c0c:1247 with SMTP id
 ffacd0b85a97d-39c120cbaf2mr9547557f8f.1.1743503210652; 
 Tue, 01 Apr 2025 03:26:50 -0700 (PDT)
Received: from lungo.pbs.mkukri.xyz
 (3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.2.4.0.0.0.b.8.1.0.b.8.0.1.0.0.2.ip6.arpa.
 [2001:8b0:18b0:42::3]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c1845e66esm7766464f8f.18.2025.04.01.03.26.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 03:26:50 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 4/5] loader/efi/chainloader: Use shim loader image handle
 where available
Date: Tue,  1 Apr 2025 11:26:44 +0100
Message-Id: <20250401102645.126390-5-mate.kukri@canonical.com>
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
IGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgfCAyMSArKysrKysrKysrKysrLS0t
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgYi9ncnViLWNv
cmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCmluZGV4IDExYjY0YWMxYi4uZTc3YmQ4NjNjIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCisrKyBiL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKQEAgLTMzLDYgKzMzLDcgQEAKICNpbmNsdWRl
IDxncnViL2VmaS9lZmkuaD4KICNpbmNsdWRlIDxncnViL2VmaS9kaXNrLmg+CiAjaW5jbHVkZSA8
Z3J1Yi9lZmkvbWVtb3J5Lmg+CisjaW5jbHVkZSA8Z3J1Yi9lZmkvc2IuaD4KICNpbmNsdWRlIDxn
cnViL2NvbW1hbmQuaD4KICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL25l
dC5oPgpAQCAtMzM3LDE2ICszMzgsMjAgQEAgZ3J1Yl9jbWRfY2hhaW5sb2FkZXIgKGdydWJfY29t
bWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgfQogI2VuZGlmCiAKLSAg
c3RhdHVzID0gZ3J1Yl9lZmlfbG9hZF9pbWFnZSAoMCwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLCBm
aWxlX3BhdGgsCi0JCQkJYm9vdF9pbWFnZSwgc2l6ZSwgJmltYWdlX2hhbmRsZSk7Ci0gIGlmIChz
dGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUykKKyAgaW1hZ2VfaGFuZGxlID0gZ3J1Yl9lZmlfZ2V0
X2xhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlICgpOworICBpZiAoaW1hZ2VfaGFuZGxlID09IE5V
TEwpCiAgICAgewotICAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9PVVRfT0ZfUkVTT1VSQ0VT
KQotCWdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2YgcmVzb3VyY2Vz
Iik7Ci0gICAgICBlbHNlCi0JZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxv
YWQgaW1hZ2UiKTsKKyAgICAgIHN0YXR1cyA9IGdydWJfZWZpX2xvYWRfaW1hZ2UgKDAsIGdydWJf
ZWZpX2ltYWdlX2hhbmRsZSwgZmlsZV9wYXRoLAorCQkJCWJvb3RfaW1hZ2UsIHNpemUsICZpbWFn
ZV9oYW5kbGUpOworICAgICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTKQorCXsKKwkg
IGlmIChzdGF0dXMgPT0gR1JVQl9FRklfT1VUX09GX1JFU09VUkNFUykKKwkgICAgZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiByZXNvdXJjZXMiKTsKKwkgIGVsc2UK
KwkgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UiKTsK
IAotICAgICAgZ290byBmYWlsOworCSAgZ290byBmYWlsOworCX0KICAgICB9CiAKICAgLyogTG9h
ZEltYWdlIGRvZXMgbm90IHNldCBhIGRldmljZSBoYW5kbGVyIHdoZW4gdGhlIGltYWdlIGlzCi0t
IAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
