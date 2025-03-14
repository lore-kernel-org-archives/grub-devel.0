Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 30F69C35FF3
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 14:00:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tt5ZL-0005w9-PN; Fri, 14 Mar 2025 09:59:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tt5ZK-0005v1-4I
 for grub-devel@gnu.org; Fri, 14 Mar 2025 09:59:22 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <diorcet.yann@gmail.com>)
 id 1tt5ZH-0001dt-C3
 for grub-devel@gnu.org; Fri, 14 Mar 2025 09:59:21 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-390f5f48eafso1276315f8f.0
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 06:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741960758; x=1742565558; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=SIzKRoV6AIT7Cv3e+u/xUu4ZriuRPiuJxFp1l/f0fRI=;
 b=Ak15H14kZjoxGpgTKqOkN509fmellV00MuHO6bOkn9OlvZCCT8dCFON2mHAj4dwr/W
 d4s0UmAD30uG61MW5KvpzfcSFYUYhyxJSUNGuzhaLUqM29AnuAy5CpbSx0oO7sblTzpK
 0qdddy0/jiUCZre+CtEr5dKa70fMgpDYOVBMuWTIup02HKsj+gPzSg1AY5Z/lBCQ1TZh
 3Y00kMR39LAgKoVMjPApR/Rjrl9KuRytp8AJbw0lt6sMKFTI7cStwZyxhjl3WkOdQVxr
 k2vfdZPLX9CreSCiPLT+bOWIxDRrwN5ZwZoKHr/ZBJr88EY/I7bcAZmaWfFBsBDufxFO
 CF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741960758; x=1742565558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SIzKRoV6AIT7Cv3e+u/xUu4ZriuRPiuJxFp1l/f0fRI=;
 b=LJoamq4hQyu19T0BOIEkhrJmTobg7q7R047PGi+dSiDNrOFTanUltdLSm/+ftKiXJI
 +p7P5wTaBcmh+piYdwI4BI15B2M61WvtWl7SapxkHejadZ8+cMYwbyCBO9yAFZcsUIKF
 8ycefp1es4gzpbM51x0xpSAiEDwoVL+oiyFuFzuvU2OFe6BY+nYnmyFn206wK0aSSo5i
 SzpGwv14XjaMJxobDcVXygoP/0kRwncZaoQgAg/MhGljC8db0rRgyuF2mS2s1/O2CSqA
 izLgwnN3qrSb4hoAi+HCa+tA3loYGFz22OeJMTLHqfvSxm2yfS78g0NZdqivnLKaV12K
 ogHQ==
X-Gm-Message-State: AOJu0Yw4kQV1S3Frl/n22DZGuGS2AObcCxjkY/zdjmEMUp5gN04zwbFc
 GZJrrFOwWBI1XRV4gjNxrfiSvpmu20c4ndIgrtVsVUDGdMvafkF5gbghpnvi
X-Gm-Gg: ASbGncv+hJSs46eIXjZUwtxePCzLSFt6G1Naxmj1EllLBDTMbz5uyWCOe1vKHwnMEgI
 g6+1D2MvBdJblmBMBcTtII/vdDKIryAyL3436zthqz7cDZ9B4O129571N37M1MC7WrXVde3A1oR
 SK4PUPw+RIbqyBNviOpB+5BH4Qny9aBNZiQibF+ZKeJ4mguQTEKadOlafOnuXAhmCga0GHMQceX
 lKPLfnn5GL68UqB4iVhkAfaQKs8UDt7Jzs5T5v9j7yQB6Ho+hPrtXpNZrCD0evzoyeRLtd75EJe
 xc6bhYai64/DO6brj+f8WCNXMq6hnEV0e76D5432GJm+UDadqLsL/Lcuh87McfBmJ5N+11stL1w
 r7QgxvUuCNKWgYY3QQKRXBOub51ROCRtJkg0LLPRr1vWF
X-Google-Smtp-Source: AGHT+IET47zmV4oCaFk48h+xq+G9SnKFF/9/5bCGCbNFnndrnuBryTTf8XhouyVz8CLRDW5Jd/44TA==
X-Received: by 2002:a5d:59af:0:b0:390:f6aa:4e80 with SMTP id
 ffacd0b85a97d-397200ac22fmr3260241f8f.53.1741960757789; 
 Fri, 14 Mar 2025 06:59:17 -0700 (PDT)
Received: from localhost.localdomain
 (aclermont-ferrand-653-1-142-147.w90-9.abo.wanadoo.fr. [90.9.29.147])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-395c7df342fsm5775514f8f.14.2025.03.14.06.59.17
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 06:59:17 -0700 (PDT)
From: Yann Diorcet <diorcet.yann@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 4/7] base64: Add new module allowing multiple modules to
 use base64 functions
Date: Fri, 14 Mar 2025 14:58:51 +0100
Message-Id: <20250314135854.905559-4-diorcet.yann@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250314135854.905559-1-diorcet.yann@gmail.com>
References: <20250314135854.905559-1-diorcet.yann@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=diorcet.yann@gmail.com; helo=mail-wr1-x42b.google.com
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

U2lnbmVkLW9mZi1ieTogWWFubiBEaW9yY2V0IDxkaW9yY2V0Lnlhbm5AZ21haWwuY29tPgotLS0K
IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8ICA5ICsrKysrKysrLQogZ3J1Yi1jb3JlL2xp
Yi9iYXNlNjQuYyAgICAgIHwgMjEgKysrKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5n
ZWQsIDI5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2Jhc2U2NC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDlhNWE4ODg4NC4uNGRh
YTU2ODllIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0xMjE1LDYgKzEyMTUsMTQgQEAgbW9kdWxlID0g
ewogICBjb21tb24gPSBsaWIvanNvbi9qc29uLmM7CiB9OwogCittb2R1bGUgPSB7CisgIG5hbWUg
PSBiYXNlNjQ7CisgIGNvbW1vbiA9IGxpYi9nbnVsaWIvYmFzZTY0LmM7CisgIGNvbW1vbiA9IGxp
Yi9iYXNlNjQuYzsKKyAgY2ZsYWdzID0gJyQoQ0ZMQUdTX1BPU0lYKSAkKENGTEFHU19HTlVMSUIp
JzsKKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19HTlVMSUIpJzsK
K307CisKIG1vZHVsZSA9IHsKICAgbmFtZSA9IGFmc3BsaXR0ZXI7CiAgIGNvbW1vbiA9IGRpc2sv
QUZTcGxpdHRlci5jOwpAQCAtMTIyOCw3ICsxMjM2LDYgQEAgbW9kdWxlID0gewogbW9kdWxlID0g
ewogICBuYW1lID0gbHVrczI7CiAgIGNvbW1vbiA9IGRpc2svbHVrczIuYzsKLSAgY29tbW9uID0g
bGliL2dudWxpYi9iYXNlNjQuYzsKICAgY2ZsYWdzID0gJyQoQ0ZMQUdTX1BPU0lYKSAkKENGTEFH
U19HTlVMSUIpJzsKICAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19H
TlVMSUIpIC1JJChzcmNkaXIpL2xpYi9qc29uJzsKIH07CmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2Jhc2U2NC5jIGIvZ3J1Yi1jb3JlL2xpYi9iYXNlNjQuYwpuZXcgZmlsZSBtb2RlIDEwMDY0
NAppbmRleCAwMDAwMDAwMDAuLmIxMjY2OGZhZAotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29y
ZS9saWIvYmFzZTY0LmMKQEAgLTAsMCArMSwyMSBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQg
VW5pZmllZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDI0IEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4g
cmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBG
cmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2Us
IG9yCisgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JV
QiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICog
IGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJh
bnR5IG9mCisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQ
VVJQT1NFLiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3Jl
IGRldGFpbHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90
LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNsdWRlIDxn
cnViL2RsLmg+CisKK0dSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MisiKTsKXCBObyBuZXdsaW5lIGF0
IGVuZCBvZiBmaWxlCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
