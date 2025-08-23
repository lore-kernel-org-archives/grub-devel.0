Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E8FA6CA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 21:23:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upvhH-0005Of-L4; Sat, 23 Aug 2025 17:22:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upvhG-0005OV-Ok
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:22:46 -0400
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upvhF-0001V3-AK
 for grub-devel@gnu.org; Sat, 23 Aug 2025 17:22:46 -0400
Received: by mail-il1-x133.google.com with SMTP id
 e9e14a558f8ab-3eb71ce05a4so5695755ab.0
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 14:22:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755984164; x=1756588964; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=FmKqyqV6fVtvb8vOVQ3mRbPmDnSz6S9a4VCwcLM9K1k=;
 b=eqgsamlz8MpsqeC/FtlKQ+vufTmONofQHo9M5yEmC6RctSiS0eZgYD8+1VsKE0vVIA
 1q2NWqtnhVnrBDbw0p6h4bNKguIxjI85KRKiKOs3XgBcYWEbJ+3PJtOnAboFXd4dgFQI
 2XJEoTwClL9SCEoV6t7J6+1kIFCo33z3/7EkYZ7IQeixngAQsmtRAwLYVa7uPsZ7MG1U
 DPpMxYSUFkl+GEQWee1kla5tSqUFRhXs2ILWmmPrF4+JD4KQ11L2XSEiCdGVNmY4hNdX
 /TVrGEJDyyn2KeNf1d9tj9miyEHpmKdA28K/brGMqFExCzh2HBvRYvydCkPDVx1/+0oR
 zVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755984164; x=1756588964;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=FmKqyqV6fVtvb8vOVQ3mRbPmDnSz6S9a4VCwcLM9K1k=;
 b=fwiuQDIlUEGZAL/WXI0oS937U8js8pfJRe4M/0g0yQ6wlEOkH8pXAs2NCn5Vx5uqKz
 Fc+51MXmrYw+6pYTsKIVnTChmvcg79I6SV7PMotUU6f3o8S41Bpp4FG62MuKnbs16HUs
 2NLOngO7l3dT5r+u0OHy3P7oqwfEJfZStW8oUgCvuOVy88Fz7M4R79NMY/GB4/+1Inp4
 r3bohrO28hkWS7V6NZIzSbDowlbTOwGquotsMv0ZXlyEaCvnGqduot0GbP0f4ysRz6uF
 Xi4UoPRB4NSzLbLyt31A5bfVMbJXA89875Fz1X/N3Ov0pVboUHak6kpA9SNOvKnpWSUB
 RX7g==
X-Gm-Message-State: AOJu0YxWBMJn5am3vwG1G6Mts0Ui/1gkXdLletOCDX5PDVHTw5R4WKkN
 etztOzQogjDWWMzcQs9KsubQfWqOEsFzVrp8vEnZMruARMzoHaRYSCpkWN0Oh6+Z
X-Gm-Gg: ASbGncur4W+RFajXR3g5ATg5TIFkyNddoKftLx819JuKaoPq61qgPK9WxctZ4q0lbE+
 7n4jz9osXqv9gCvOvcwotNjAmD7T3CAKBxWioyUzWyW2zM6Jaf+/uX9Ppgb2u229PmP3cQx0kHj
 C+Dk0zopoybSN8qwX45m9cYoUmAbyUZ8UOu5YxbG/R2f/ZiUv3kNeMkuTPb/zyBCTiFVW61x34d
 UWJ63/xdJ1hiKS3oruvo+qK0FpcXD9SB4/K7vPFMZMv0n2bfdLkct1rJNxrF/zmlGX8EG2tBCEF
 OyVWKGEqHQAPZY+2V3y1bfENT6f00DZ5VgdJwTKH5yS4HHe5GDC/RKM/Tkw/2sLxq+li/mB17Hd
 7TNpQu+/nLRyQHOVUKBYPsArcw71BPslZSH13s/KVBiNo6NsEp2WLLUppQf4RsV0Tree2f7PHSx
 sgWt0JliwuLB1HFBjIaJaPjmvjKw==
X-Google-Smtp-Source: AGHT+IFminuk5kMFy0OS180u02hsxL/kjUzVkZpl9+qmF9hV89Fwewn7sgCumJD0mIte06DAxFVYOQ==
X-Received: by 2002:a05:6e02:1988:b0:3e5:3521:46e3 with SMTP id
 e9e14a558f8ab-3e9228e4929mr120967595ab.23.1755984163603; 
 Sat, 23 Aug 2025 14:22:43 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4c191f23sm22791835ab.16.2025.08.23.14.22.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 14:22:43 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, ghetman@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] bootstrap: Reduce GNULIB Size on Newer GIT
Date: Sat, 23 Aug 2025 16:22:20 -0500
Message-ID: <20250823212221.61966-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x133.google.com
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

VXBkYXRlIHRoZSBib290c3RyYXAgc2NyaXB0IHRvIGJlIGNvbXBhdGlibGUgd2l0aCBuZXdlciB2
ZXJzaW9ucwpvZiBHSVQgdGhhdCBjaGFuZ2VkIHRoZSBnaXQgY2xvbmUgLWggb3V0cHV0IGZyb20g
Y29udGFpbmluZzoKIi0tZGVwdGgiCnRvOgoiLS1bbm8tXWRlcHRoIgpVc2UgYSByZWd1bGFyIGV4
cHJlc3Npb24gdGhhdCB3aWxsIHN1cHBvcnQgZWl0aGVyLgpJbiB0aGUgZnV0dXJlLCB3aGVuIEdO
VUxJQiB2ZXJzaW9uIGlzIGJ1bXBlZCwgdGhpcyBib290c3RyYXAKY2hhbmdlIGNhbiBiZSByZXBs
YWNlZCBieSB0aGUgbGF0ZXN0IEdOVUxJQiBib290c3RyYXAgc2NyaXB0CmFzIGl0IGFwcGVhcnMg
R05VTElCIGJvb3RzdHJhcCBub3cgYXNzdW1lcyBHSVQgc3VwcG9ydHMgdGhlCmRlcHRoIG9wdGlv
bi4gVGhpcyBjaGFuZ2UgYXZvaWRzIGEgZnVsbCBjbG9uZSBvbiBHTlVMSUIsIHNhdmluZwpzb21l
dGhpbmcgbGlrZSA1MCBNQi4KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/
NjYzNTcKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29t
PgoKQW5kcmV3IEhhbWlsdG9uICgxKToKICBib290c3RyYXA6IEVuc3VyZSBzaGFsbG93IEdOVUxJ
QiBjbG9uZSBXb3JrcyBvbiBOZXdlciBHSVQKCiBib290c3RyYXAgfCA0ICsrLS0KIDEgZmlsZSBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgotLSAKMi40Ny4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
