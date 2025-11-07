Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD274CCFA13
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 00:25:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHAHb-0008D6-Bk; Thu, 06 Nov 2025 19:24:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHAHY-0008Bl-8c
 for grub-devel@gnu.org; Thu, 06 Nov 2025 19:24:49 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHAHW-0001zm-CA
 for grub-devel@gnu.org; Thu, 06 Nov 2025 19:24:47 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-4ed614777a3so1926991cf.2
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 16:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762475085; x=1763079885; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=43M6FKcDn9nfsA9oZGuU8ztMrGvjc20IiWW5KWS+mfs=;
 b=UViSilRzeGRBI+296up39HSOJC0C637E21aPbT+OxzcSKA0/rqQs7QckkEQLoPw+an
 Be5VzVfc7NqIqM9uCnaOZEHHKIKBuJDJud+qD5zWUWCIPfC6BRP6jt0lM731ak6L0klY
 9eVsHX/+rFBqoc6OIIYYIxpvGvG4XFsaCeQFlylk0qobHdPJgYl9vKFQFLx02FE8or+q
 YrwO+Ni4/MtAFCS3vn6YQG27giT9m/OJ+uk09C3j1vv5EnW9WYP541gE0pkxOnjHF+rm
 FYKEPbWxy40xnmx/6pdwON9aa1aSTkhute2NyZAX0NSbB5N1dZc0EmDeqrlfo6V6FymR
 cLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762475085; x=1763079885;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=43M6FKcDn9nfsA9oZGuU8ztMrGvjc20IiWW5KWS+mfs=;
 b=et/0y+q51tc62pH0bRphVjK2NPS8nMLyrZ3oq/jAzhIO59Mlj34P7CykeMvU/Ouj0l
 B/cp73Ys/Ta2fQNOIM5XrgXhGOBAoTFCPgv01I2bPd560aqvKvq2FjtOawy+1cEYeW9m
 fOVmIKNHRJWiLar3dLJrUMNikZyqHNJIhlQIhe9ErPxzbk+OYXvg2gEmj6C58onzOChY
 CnmnYGxNT/AE5GzgdNUDqUzM7OVfgty+iQxAYx69QmEGF6GHDuWFw5jvGYqErZPbO4L6
 SXJcf7KJPnp1uOEjiZR3PTTmi/UZucp7+S0YkLFQkCx6OeeX8KJGvTB8apF/jK8Ch1TG
 OQyg==
X-Gm-Message-State: AOJu0YyIbqvb5y+U3h0qV2yQzab+n0O7Kfy9MSzTMAFjU1+lVZv26if+
 zv8jiPOHILhnqq5Hto9pxbxBBDvx/4OxZ45Txr2ZTNo9VzbI/h9SYX4S2ueArWAR
X-Gm-Gg: ASbGncsx7vJDR7KFm+Xug3s93vWejAKIWfv5zW+GP/FGpxl/chGHPMfmFgnrhLgJsoP
 v0Vm5EmLHmcR//3Fmp4EbZ3sbyPuW2Is+vlv2iiNXV9c4tdWblTa0jW2iEWFfmpsYqn1vlk5pkC
 woW7JopN94tkuIjcIp//37o5GEJMENfn+20wWjREKEFkhgmIKhrzANWUbQk0KJOQt4ZKWXuMxgx
 d5OwjQJxCzhPb4yOPHiniifgSsInMW9pQQImA3EJJGxUiCEm18GGGuVVY5QyugBKwtmvb5ToARM
 F30erpm9GRkHhZk5XFeTsNdlldu9PUksB6e1v7HtdQhFwyq878AZxk5Sj9Crm+jsk85TyGO852Y
 lA/EJONvnGSC1nR14nuiaISvtohBuprKKUQhpi9Hag/ageHbdxtDz+DuiUwIq/1qcCEnIvN02Vk
 A2tYLUbu6ytUqdDnC6pojXBUgHxLVVRJletEfscZa8yBfc+8Sra5Cu7WaX
X-Google-Smtp-Source: AGHT+IGI9fr0EaOXLOcSAnWxhYHkqurDum11SqzvfR7UzgD3DkZ5fXVeJem1VfTdvRk0+uiDRA7y1w==
X-Received: by 2002:ac8:7f4c:0:b0:4eb:a6c5:f6c7 with SMTP id
 d75a77b69052e-4ed949590camr17657351cf.2.1762475084723; 
 Thu, 06 Nov 2025 16:24:44 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8131b3eesm27972601cf.7.2025.11.06.16.24.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 16:24:44 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/1] Update 00_header to load efi video on EFI platforms
Date: Thu,  6 Nov 2025 18:24:32 -0600
Message-ID: <20251107002433.42648-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x835.google.com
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

VGhpcyBpcyBhIG5ldyBhdHRlbXB0IHRvIGZpeCB0aGUgaXNzdWUgd2l0aCB2aWRlbyBjb3JydXB0
aW9uIHRoYXQgY2FuCm9jY3VyIGluIHNvbWUgY2FzZXMgb24gRUZJIHdoZW4gYWxsX3ZpZGVvIGlz
IGxvYWRlZC4gUHJldmlvdXNseSwgdGhlCnByb3Bvc2VkIGNoYW5nZSB3YXMgdG8gZGlzYWJsZSBi
dWlsZGluZyB2aWRlb19ib2NocyBhbmQgdmlkZW9fY2lycnVzCmZvciBFRkkgY29tcGxldGVseSwg
aG93ZXZlciB0aGVyZSB3YXMgY29uY2VybiBhcm91bmQgdGhpcyBhcHByb2FjaC4KClByZXZpb3Vz
IHRocmVhZDoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjUtMDkvbXNnMDAyNjUuaHRtbAoKVGhpcyBuZXcgYXBwcm9hY2ggbW9kaWZpZXMgdGhlIDAwX2hl
YWRlciBzY3JpcHQgdG8gZGVmYXVsdCB0byBvbmx5CmxvYWQgZWZpX2dvcCBhbmQgZWZpX3VnYSBm
b3IgRUZJIHBsYXRmb3Jtcy4gQSBuZXcgZW52IHZhcmlhYmxlIGlzIGFkZGVkCnRvIGZvcmNlIHRo
ZSBvbGQgYmVoYXZpb3Igb2YgbG9hZGluZyBhbGxfdmlkZW8gZm9yIEVGSSBpZiBkZXNpcmVkLgoK
VGhlcmUgaXMgbGlrZWx5IGFuIGFkZGl0aW9uYWwgY2hhbmdlIHJlcXVpcmVkIG9uIGRpc3Ryb3Mg
dGhhdApidW5kbGUgYWxsX3ZpZGVvIGludG8gdGhlIHNpZ25lZCBFRkkgR1JVQiBpbWFnZSwgc3Vj
aCBhcyBEZWJpYW46Cmh0dHBzOi8vc291cmNlcy5kZWJpYW4ub3JnL3NyYy9ncnViMi8yLjE0fmdp
dDIwMjUwNzE4LjBlMzY3NzktMi9kZWJpYW4vYnVpbGQtZWZpLWltYWdlcwoKVGhlcmUgaXMgc29t
ZSBhZGRpdGlvbmFsIGFuYWx5c2lzIGZyb20gdGhlIFFlbXUgdGVhbSBpbiB0aGlzIHRocmVhZDoK
aHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vaXNzdWVzLzI1NjIKClRoaXMg
aXMgYW4gaXNzdWUgb24gc29tZSBtYWpvciBkaXN0cm9zIHN1Y2ggYXMgRGViaWFuIG9uIEVGSQp3
aGVuIHJ1bm5pbmcgdW5kZXIgUWVtdSBhbmQgcG90ZW50aWFsbHkgb3RoZXIgc2NlbmFyaW9zLgoK
VGhlcmUgaXMgc29tZSBkaXNjdXNzaW9uIG9uIHRoZSBEZWJpYW4gc2lkZSBpbiB0aGlzIHRocmVh
ZDoKaHR0cHM6Ly9zYWxzYS5kZWJpYW4ub3JnL2tlcm5lbC10ZWFtL2xpbnV4Ly0vbWVyZ2VfcmVx
dWVzdHMvMTQ1MwoKVGhpcyByZWxhdGVzIHRvIHRoaXMgZGlzY3Vzc2lvbiBmcm9tIGdydWItZGV2
ZWwgYWxzbzoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjUtMDkvbXNnMDAyNDQuaHRtbAoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdz
L2luZGV4LnBocD82NjIwMAoKQ2hhbmdlcyBzaW5jZSB2MToKLSBGaXggc29tZSBjb21tZW50cwot
IENoYW5nZSBuYW1lIG9mIGVudiB2YXJpYWJsZQotIENvbWJpbmUgcGF0Y2hlcyBpbnRvIG9uZQoK
QW5kcmV3IEhhbWlsdG9uICgxKToKICB1dGlsL2dydWIuZC8wMF9oZWFkZXIuaW46IERpc2FibGUg
bG9hZGluZyBhbGxfdmlkZW8gZm9yICBFRkkKCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgfCAg
NyArKysrKysrCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAgfCAgMyArKy0KIHV0aWwvZ3J1Yi5k
LzAwX2hlYWRlci5pbiB8IDE2ICsrKysrKysrKysrKysrKy0KIDMgZmlsZXMgY2hhbmdlZCwgMjQg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
