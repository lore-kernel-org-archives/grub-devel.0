Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41D22C5AE59
	for <grub-devel@archiver.kernel.org>; Sat, 31 May 2025 16:05:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uLOhy-0007GG-QB; Sat, 31 May 2025 12:05:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOhu-0007EZ-0r
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:15 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOhs-0002md-8v
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:13 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-86cf3a3d4ccso249102539f.3
 for <grub-devel@gnu.org>; Sat, 31 May 2025 09:05:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748707510; x=1749312310; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RBvBSkUCIp2K/hsk6kCsa89BNJwJBDsg35P/DuVbWzQ=;
 b=S47BAOb/wJ50IxrDjerPhBcbuPdJpF/Z+iMLV4AMnVkOZW/gBOm90mHoOFvmvulMMl
 ylJ2MD97dkkIURv8kOH/1MIkgZ8V63J4aVM3qjwRKCN4XB9EviQAZ6e3x5RXXxU2vpIU
 oEW9vQ17dhsXWWguvm5u58nahKOPx1GHJEvUmwBSgYjskHmmCBaeEDCdCIp+VEudWr/z
 KIHgXN4PDmLDDqdTZTjWGNhMssOWmw9qtXpw0e1nOhIwWQFaynixc+KqloTyLAmqO3P4
 JmWz3/onYZQ9kfDVjU/QGwFok5aoI8N0u9HsYE+/0tn4bTtkyJxsRZMHHfED8YdG1G5X
 stPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748707510; x=1749312310;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RBvBSkUCIp2K/hsk6kCsa89BNJwJBDsg35P/DuVbWzQ=;
 b=sEYYN8UNtV8N1k1RO1ACGOhoCtwdZNYfmRWYP2W/JxNE4TKR4YCmwQrrgzb5ZtPpzN
 4FY9D1tKVuXEErBjDqACjh14nccJCj7NbdLhwEk/5CyTewHvxYqk6T3CvPDjUJVUMONQ
 XhYw06nsYjUvnxqbXRBoE8KHRguNDdQVkOSwnNcCvvIE3I65Vp/7JARmrpcMn0Bura0D
 61+DdVaKjMcvfTCoDHf4gx/h3D/lRbMpUJC+pSn9loQM1On0FWvKOd/laAJwRE40CPT8
 OrQq3w2vzEtBY0K/le74Q5n8/2RizGqxLZT4LNzvGiKlKWOe02Y+hcXGZ4Gqb7ymQUKF
 f00A==
X-Gm-Message-State: AOJu0Yyf4zzxmlhEQ8VTW/NBAnqOYBMXr2UjW3o/H27zojfzTSulMn/C
 wWW/0tj36bqh/PK3I8F6+DwP7/43BjIKRMPGD3CPZp8p8atWBR73iIpEDxaAfJZr
X-Gm-Gg: ASbGncsOHT5HSHrrUe0Ljmsw0cpYvOYy/1y4HChyO373zwQSVJHMK+9xQaEpnfomwMz
 8Z4wxWTfBPNXZXysY+vkKJ0mQ1zpDMKiD/i1nRHwvCVNmsua8gsoZ8Im+sUXeK23qR9a3TVSw5H
 R3RKbV3Blnnn9QAeCo8D7JNbH2NDCgNf+dvrwLf4Ms6B8xTU2YALHgBSgr0gapBDv8A07A2Ybco
 fl9aLHOoUVn6u5c6Vwjoc13BrtuiqpFfg5y8qR28T1Gg3NpQD1S/5ZMGPizFoOiWCmfA+OsaqXd
 iY0AAVOOkWr/sRTKuN6ihbavGPUP6TNPw+ccw6B2onRKcM4PuYgDn4bkaQSj6UWHq4uGfQ8Ifq+
 LTMCgsExkyRbtMC4UZnKBOErkH5itRnCcnM7AsTNrTNojg/JEy5iSCcyGT88Zqw==
X-Google-Smtp-Source: AGHT+IGed3w5Q/aX3Uz7/I/QoNcTsgzqJnHJokF98kCymiYBQ4C6Udm/io9VtWCuLENyrtEAxpDulw==
X-Received: by 2002:a05:6602:474d:b0:86c:fea7:6b83 with SMTP id
 ca18e2360f4ac-86d000b6d96mr903657739f.6.1748707510248; 
 Sat, 31 May 2025 09:05:10 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fdd7dfe4a5sm947507173.16.2025.05.31.09.05.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 31 May 2025 09:05:09 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/2] gnulib: Add patch to allow GRUB w/GCC-15 compile
Date: Sat, 31 May 2025 11:04:57 -0500
Message-Id: <20250531160458.484804-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250531160458.484804-1-adhamilt@gmail.com>
References: <20250531160458.484804-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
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

UHVsbCBpbiBnbnVsaWIgZml4IHRvIGFsbG93IGJhc2U2NC5jIHRvIGNvbXBpbGUgdXNpbmcgR0ND
IDE1IG9yIG5ld2VyLgoKUHVsbGVkIGZyb206IEdOVUxJQiBjb21taXQgMjVkZjZkYzQyNTM0ODBh
MzQzZGRlMzM3NmNlNmZkOTljMzE2YTUzMgoKR0NDIDE1IGFkZHMgYSBuZXcgY29tcGlsZXIgd2Fy
bmluZyAiLVd1bnRlcm1pbmF0ZWQtc3RyaW5nLWluaXRpYWxpemF0aW9uIgp0aGF0IHdpbGwgdHJp
Z2dlciB3aGF0IGlzIGNvbnNpZGVyZWQgYSBmYWxzZS1wb3NpdGl2ZSBpbiBiYXNlNjQuYyBhcyB0
aGlzCmFycmF5IGlzIG5vdCB0cmVhdGVkIGFzIGEgc3RyaW5nIGJ1dCBhbiBhcnJheSBvZiBjaGFy
YWN0ZXJzIHNvIHRoZSBsYWNrCm9mIE5VTEwgc3RyaW5nIHRlcm1pbmF0b3IgaXMgZXhwZWN0ZWQu
CgpHQ0MgdGVhbSBoYXMgYWRkZWQgYWJpbGl0eSB0byBmbGFnIHN1Y2ggaW5zdGFuY2VzIG9mIGFy
cmF5cyB0aGF0IHRoZQpjb21waWxlciBtYXkgdGhpbmsgYXJlIHN0cmluZ3MgYXMgIm5vbnN0cmlu
ZyIgYXJyYXlzIHRvIGF2b2lkIHRoaXMKd2FybmluZzogX2F0dHJpYnV0ZV8oKG5vbnN0cmluZykp
LgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjQ3MAoKU2lnbmVkLW9m
Zi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogYm9vdHN0cmFw
LmNvbmYgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiBncnVi
LWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2djYy0xNS1jb21waWxlLWZpeC5wYXRjaCB8IDExICsr
KysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2djYy0xNS1jb21waWxlLWZpeC5w
YXRjaAoKZGlmZiAtLWdpdCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKaW5kZXgg
N2E3ODEzZDI4Li40NzFhOWY0ZWIgMTAwNjQ0Ci0tLSBhL2Jvb3RzdHJhcC5jb25mCisrKyBiL2Jv
b3RzdHJhcC5jb25mCkBAIC04NSw2ICs4NSw3IEBAIGJvb3RzdHJhcF9wb3N0X2ltcG9ydF9ob29r
ICgpIHsKICAgIyBjaGFuZ2VzIHRvIGdudWxpYiBhbmQgdXBkYXRlIHRoZSBoYXNoIGFib3ZlIHdo
ZW4gdGhleSd2ZSBtZXJnZWQuICBEbyBub3QKICAgIyBhZGQgbmV3IHBhdGNoZXMgaGVyZS4KICAg
cGF0Y2ggLWQgZ3J1Yi1jb3JlL2xpYi9nbnVsaWIgLXAyIDwgZ3J1Yi1jb3JlL2xpYi9nbnVsaWIt
cGF0Y2hlcy9maXgtd2lkdGgucGF0Y2gKKyAgcGF0Y2ggLWQgZ3J1Yi1jb3JlL2xpYi9nbnVsaWIg
LXAyIDwgZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9nY2MtMTUtY29tcGlsZS1maXgucGF0
Y2gKIAogICBmb3IgcGF0Y2huYW1lIGluIFwKICAgICAgIDAwMDEtU3VwcG9ydC1QT1RGSUxFUy1z
aGVsbCBcCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2djYy0xNS1j
b21waWxlLWZpeC5wYXRjaCBiL2dydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZ2NjLTE1LWNv
bXBpbGUtZml4LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uMjg3
MzMyZWEwCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9n
Y2MtMTUtY29tcGlsZS1maXgucGF0Y2gKQEAgLTAsMCArMSwxMSBAQAorLS0tIGEvbGliL2Jhc2U2
NC5jCisrKysgYi9saWIvYmFzZTY0LmMKK0BAIC02MSw3ICs2MSw3IEBACisgICByZXR1cm4gY2g7
CisgfQorCistc3RhdGljIGNvbnN0IGNoYXIgYjY0Y1s2NF0gPQorK3N0YXRpYyBjb25zdCBjaGFy
IGI2NGNbNjRdIF9HTF9BVFRSSUJVVEVfTk9OU1RSSU5HID0KKyAgICJBQkNERUZHSElKS0xNTk9Q
UVJTVFVWV1hZWmFiY2RlZmdoaWprbG1ub3BxcnN0dXZ3eHl6MDEyMzQ1Njc4OSsvIjsKKworIC8q
IEJhc2U2NCBlbmNvZGUgSU4gYXJyYXkgb2Ygc2l6ZSBJTkxFTiBpbnRvIE9VVCBhcnJheS4gT1VU
IG5lZWRzCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
