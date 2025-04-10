Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DEFEC3601E
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 22:03:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2zyf-0002ey-3a; Thu, 10 Apr 2025 18:02:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyR-0002bj-0E
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:15 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyP-00045T-DK
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:14 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-43cfecdd8b2so10356775e9.2
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 15:02:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744322530; x=1744927330; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0KzQbLxgM2YSbtPFwajKQFqDEV+JIO/qg3jF0JYiHUk=;
 b=Yn8mkOB1xj1Rc4xR6GHEjQeQkhxL9gQlr1jbCCGfVVVn8OTq+NOOJVMvmveEkRJmyD
 OExmNibU56dADQY5GUz1ACP/Z4Z0lkzu0iZloZCr6JtwHhbtFK9iosANX1GGSNkpfpUW
 TmjW4naCOU083W18oz7FSg/N2ughAf0AMbT5Ho829S9NOhFgQ4Bq4NtaMYgeqVGiL3nM
 u5oc22GggQI4e5PBjqCXv127a3i+IpiS5TiMc5zpAY1duVIn6URPj4uiPKAxTNAxrl4O
 SG6i7zXWBWeInK65CfpkmoWv/yhMQNESdBuT7iO7jSb11i9iFIEQBjO38MNs3exoZKHl
 MpRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744322530; x=1744927330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0KzQbLxgM2YSbtPFwajKQFqDEV+JIO/qg3jF0JYiHUk=;
 b=afo457HZy1jWj+dwaMS7Bueya024H9MSFt1jXuaWbrKQ9ytH0rs3ANKrM5F8ljKl1E
 zeXfRnMAKO6vgQxTqgLocm/785DohunJ+IipBVXCcrO00IzW2vFk59whGEAOslRtwoln
 WaAnlcUCL4fzSL9Ku41tb27ttk9vc7h5P/1OM2G/xoffmOi42gNz96+0NHPWtdtodSPi
 r2sSlYj1RrQDMl+57n0m7IqRgfPDB39HNHPynN8z2k8qyweVvdeQUCJRE52uFlajmzkz
 QqLK7BOVx9aur8OXiHLthjIYWASrlR6naJ8ogecfGXR5jHqTyqYpbe1TPOYSgYrjbx03
 RFhw==
X-Gm-Message-State: AOJu0YwFEX6ajVOlL3BTUyF70Hf7TUspzJGKMsaCcnY2IfnClcbpjj5/
 fgkwk7hBzySKFps1OVh8ftd6yaco1YSNYhKY22OnkMYm2l26Z8qB/+GVVu8/
X-Gm-Gg: ASbGnct+JZW7l5pnD4/NlnUfYIeCSpJqwLGZ7hPJgYBiN7BwAKpi5Z3PA7AKOQnAHM1
 jUM5E2qRHLb1B89/JDPP1SUbqp6O7Ge2duHpHRH9ID5Bcn50Xe45pxKEpv9G4FpkqCMVOP+a30p
 0oK3S241HfFutXs0sNzcaEf2f2MMminsjJHpNcBP0n4zh+lWO3Lmhyi1C9kr6glt03c3b9V/HRO
 u/ntrgCimQNG4NE2l4/NSCg8gpXXGdiOHRq32GMFZhJHk60TYnhZ8gOc2nVxiK22G1vUN0+e8uT
 eVKnm85GfWEcK7ICgb34c9GKEjfz86o=
X-Google-Smtp-Source: AGHT+IHplxWJa4K5o63NfWnbPHH0p3yUM/Nyzwigmku/e5DXkDP3DE621GTcKWhp/Xhexh+zv/pJtQ==
X-Received: by 2002:a05:600c:1382:b0:43c:fb95:c76f with SMTP id
 5b1f17b1804b1-43f3a94c64amr2112475e9.9.1744322529441; 
 Thu, 10 Apr 2025 15:02:09 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43f207c90b4sm69567705e9.38.2025.04.10.15.02.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 15:02:09 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 10/14] Enable udivdi3 and umoddi3 for mips
Date: Thu, 10 Apr 2025 22:00:18 +0000
Message-ID: <20250410220138.3983879-11-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250410220138.3983879-1-phcoder@gmail.com>
References: <20250410220138.3983879-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32f.google.com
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

U29tZSBtaXBzIGNvbXBpbGVycyBpbnNlcnQgNjQtYml0IGRpdmlzaW9uIGludG8gdGhlCmNvZGUg
Y29tcGlsZWQgZnJvbSBsaWJnY3J5cHQgc291cmNlIGFuZCBwb3NzaWJseSBvdGhlcnMuClJldGhl
ciB0aGFuIGZpZ2h0aW5nIGl0LCBzaW1wbHkgcHJvdmlkZSB0aGUgZnVuY3Rpb24gaW4KcXVlc3Rp
b24uCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgMzIgKysrKysrKysrKysrKysr
KysrLS0tLS0tLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oICAgfCAgNCArKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgYi9ncnViLWNvcmUva2Vybi9j
b21waWxlci1ydC5jCmluZGV4IGVkYTY4OWEwYy4uYzgzY2YzZDJkIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9jb21waWxlci1ydC5jCisrKyBiL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0
LmMKQEAgLTgyLDIwICs4Miw2IEBAIF9fbW9kc2kzIChncnViX2ludDMyX3QgYSwgZ3J1Yl9pbnQz
Ml90IGIpCiAgIHJldHVybiByZXQ7CiB9CiAKLWdydWJfdWludDY0X3QKLV9fdWRpdmRpMyAoZ3J1
Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90IGIpCi17Ci0gIHJldHVybiBncnViX2Rpdm1vZDY0
IChhLCBiLCAwKTsKLX0KLQotZ3J1Yl91aW50NjRfdAotX191bW9kZGkzIChncnViX3VpbnQ2NF90
IGEsIGdydWJfdWludDY0X3QgYikKLXsKLSAgZ3J1Yl91aW50NjRfdCByZXQ7Ci0gIGdydWJfZGl2
bW9kNjQgKGEsIGIsICZyZXQpOwotICByZXR1cm4gcmV0OwotfQotCiBncnViX2ludDY0X3QKIF9f
ZGl2ZGkzIChncnViX2ludDY0X3QgYSwgZ3J1Yl9pbnQ2NF90IGIpCiB7CkBAIC0xMTIsNiArOTgs
MjQgQEAgX19tb2RkaTMgKGdydWJfaW50NjRfdCBhLCBncnViX2ludDY0X3QgYikKIAogI2VuZGlm
CiAKKyNpZiBHUlVCX0RJVklTSU9OX0lOX1NPRlRXQVJFIHx8IGRlZmluZWQoX19taXBzX18pCisK
K2dydWJfdWludDY0X3QKK19fdWRpdmRpMyAoZ3J1Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90
IGIpCit7CisgIHJldHVybiBncnViX2Rpdm1vZDY0IChhLCBiLCAwKTsKK30KKworZ3J1Yl91aW50
NjRfdAorX191bW9kZGkzIChncnViX3VpbnQ2NF90IGEsIGdydWJfdWludDY0X3QgYikKK3sKKyAg
Z3J1Yl91aW50NjRfdCByZXQ7CisgIGdydWJfZGl2bW9kNjQgKGEsIGIsICZyZXQpOworICByZXR1
cm4gcmV0OworfQorCisjZW5kaWYKKwogI2VuZGlmCiAKICNpZmRlZiBORUVEX0NUWkRJMgpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmggYi9pbmNsdWRlL2dydWIvY29tcGls
ZXItcnQuaAppbmRleCA0M2ZkOGY0ZDcuLjk3OWMzZGIxNiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL2NvbXBpbGVyLXJ0LmgKKysrIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmgKQEAgLTQ1
LDYgKzQ1LDEwIEBAIEVYUE9SVF9GVU5DIChfX2RpdmRpMykgKGdydWJfaW50NjRfdCBhLCBncnVi
X2ludDY0X3QgYik7CiBncnViX2ludDY0X3QKIEVYUE9SVF9GVU5DIChfX21vZGRpMykgKGdydWJf
aW50NjRfdCBhLCBncnViX2ludDY0X3QgYik7CiAKKyNlbmRpZgorCisjaWYgKGRlZmluZWQoR1JV
Ql9ESVZJU0lPTl9JTl9TT0ZUV0FSRSkgJiYgR1JVQl9ESVZJU0lPTl9JTl9TT0ZUV0FSRSkgfHwg
ZGVmaW5lZChfX21pcHNfXykKKwogZ3J1Yl91aW50NjRfdAogRVhQT1JUX0ZVTkMgKF9fdWRpdmRp
MykgKGdydWJfdWludDY0X3QgYSwgZ3J1Yl91aW50NjRfdCBiKTsKIAotLSAKMi40OS4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
