Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDCF7CD1284
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 08:31:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ru6sz-0007X2-W6; Tue, 09 Apr 2024 04:31:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6sx-0007WK-TR
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:19 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6st-0003A8-Kj
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:19 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2d87660d5dbso31280811fa.3
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 01:31:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712651474; x=1713256274; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=OdMR5eJ/a/d35ghnWolfZ+HPY0Pw3pZE+Wyu/1eYj9PJUrG82xrbeL8ppGsCl7KGdo
 UfZwbOHaH54CuK6Xp7AcZfl0c6wK/chjdqeUcdgZFHudHjF7L43PaSYCxxARsGOuZI2m
 ReCwGV0pGvDadjnTd3OawpJ+eDWi5AKZ8zUqRp9h/KmWE/gIyd1GvkteodctCy4L/y3F
 fFlkD/FViGZDZqb9hiRoBF0zrm0bLJw4ENNNn4YgEkDSalVnYoznOjS+VasKpPvuqEkd
 mnQLoTBj5N20N6hiiHT4bJXbas9qwzi0g2yxc6DExjUMOg0nAUc5DO+Z/do1u2MoTHU4
 uN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712651474; x=1713256274;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=NWpgD0wg/VOKS9DNsfjS0EFHvPtAM4FRi1BH5O2lz5dyC9oSDmzFZRth9aGHvNw3NG
 tAfJuXKBkJ/O92M/Vz6/OBva4pwpJfCHiGdilNcIyBwq7d9HwjKHEjUw/4OycnILHnDW
 0F2+tSdAJ32EuwozTbrjIgouWAdcGl6Ww+Vm67hv00+KpI6cTqXlnxR7I5021L0Dda/6
 ALRu3FCLSPpLzqMROOz0vBby1x8sxFxmlcdjfXxmeyEXIZL8KnRC2Ls2EMorEprLzXiO
 dhaDChvsMMr8pdkED/YKNZpxaTXIkGkqXGOZe6EjaMYGr9+A8/aPIUs/YikB/Db27QjZ
 qfqw==
X-Gm-Message-State: AOJu0YzTphJKQtgHam7C9Kdlm08tvz6dEnrLD2Thl9Mxk1+BrLummLj4
 Ism/9jN6/TKMjEOLmxsfEV3oXnW9wP0COKGNaxAv3HUdgsWvarXh9IAzOQboND9Zq+g7rsfP5dx
 w
X-Google-Smtp-Source: AGHT+IHsa50xCYnwzzTWiofR+PdjxhjUj7dfne3b704g63ocaDSvIISqAf/uxM04j0H1SUGnJP9e+g==
X-Received: by 2002:a2e:bc18:0:b0:2d8:a921:dfc1 with SMTP id
 b24-20020a2ebc18000000b002d8a921dfc1mr781760ljf.20.1712651473908; 
 Tue, 09 Apr 2024 01:31:13 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 jw38-20020a056a0092a600b006ece7286c68sm7838019pfb.41.2024.04.09.01.31.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Apr 2024 01:31:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v10 06/20] libtasn1: compile into asn1 module
Date: Tue,  9 Apr 2024 16:30:38 +0800
Message-Id: <20240409083052.27390-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240409083052.27390-1-glin@suse.com>
References: <20240409083052.27390-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysrKwogZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI2ICsrKysrKysrKysrKysrKysrKysrKysrKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDE1
NzE0MjFkNy4uYjEyOTRlMGY3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNTk1LDMgKzI1OTUsMTgg
QEAgbW9kdWxlID0gewogICBlZmkgPSBjb21tYW5kcy9ibGkuYzsKICAgZW5hYmxlID0gZWZpOwog
fTsKKworbW9kdWxlID0geworICBuYW1lID0gYXNuMTsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
L2xpYi9kZWNvZGluZy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2NvZGluZy5jOwor
ICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYzsKKyAgY29tbW9uID0gbGliL2xp
YnRhc24xL2xpYi9zdHJ1Y3R1cmUuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9wYXJz
ZXJfYXV4LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIvZ3N0ci5jOworICBjb21tb24g
PSBsaWIvbGlidGFzbjEvbGliL2Vycm9ycy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjFfd3Jh
cC93cmFwLmM7CisgIGNmbGFncyA9ICckKENGTEFHU19QT1NJWCkgJChDRkxBR1NfR05VTElCKSc7
CisgIC8vIC1Xbm8tdHlwZS1saW1pdHMgY29tZXMgZnJvbSBsaWJ0YXNuMSdzIGNvbmZpZ3VyZS5h
YworICBjcHBmbGFncyA9ICckKENQUEZMQUdTX1BPU0lYKSAkKENQUEZMQUdTX0dOVUxJQikgLUkk
KHNyY2RpcikvbGliL2xpYnRhc24xL2xpYiAtV25vLXR5cGUtbGltaXRzJzsKK307CmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMV93cmFwL3dyYXAuYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAu
LjYyMmJhOTQyZQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjFfd3Jh
cC93cmFwLmMKQEAgLTAsMCArMSwyNiBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwIElCTSBDb3Jwb3JhdGlvbgorICoK
KyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0
aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0
aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJS
QU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRB
QklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICog
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisgKgorICogIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251
Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNsdWRlIDxncnViL2RsLmg+CisKKy8qCisgKiBs
aWJ0YXNuMSBpcyBwcm92aWRlZCB1bmRlciBMR1BMMi4xKywgd2hpY2ggaXMgY29tcGF0aWJsZQor
ICogd2l0aCBHUEwzKy4gQXMgR3J1YiBhcyBhIHdob2xlIGlzIHVuZGVyIEdQTDMrLCB0aGlzIG1v
ZHVsZQorICogaXMgdGhlcmVmb3JlIHVuZGVyIEdQTDMrIGFsc28uCisgKi8KK0dSVUJfTU9EX0xJ
Q0VOU0UgKCJHUEx2MysiKTsKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
