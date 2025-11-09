Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5B91CCF9F8
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvzF-0006cQ-1j; Sat, 08 Nov 2025 22:21:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyk-0005vL-3q
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:35 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyi-0002OS-Gy
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:33 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-b710601e659so314845466b.1
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762658429;
 x=1763263229; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LuLw6Cpu1VZRuCU2dVsAmwRmJQDC250PFFAYYYerHv4=;
 b=ye+z3h2S8AwsCH5fn6601cM3gPG9eUoVYuznNDBGO8c7YKRtf3FoWMqF7Ems38OhLe
 aFXdI+w2LaRbm/nqOls9SVbt0zanBKCFv73YSzgEv6t9lNqMcMoRUcpathfPz6zwj2E+
 9D7R72oSUCZse7OzWyxxCm7kFAsAz+IezFqbp4t6paj5Hb/EYFVAU6wokgmTwfZvh2ci
 x+dJxZ/DmShmiBrMD5oUnlMwN+9YiUgm2YORdVkhflGNEJalwCP9VC0q/Z1L6g0GOk0I
 sClLUhm35lnwgLeEcUPlJ8zL19udEQpH06iX7slynrgrYMdPBZA2c0+IiDxQPgV2ZbSF
 9mVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762658429; x=1763263229;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=LuLw6Cpu1VZRuCU2dVsAmwRmJQDC250PFFAYYYerHv4=;
 b=rMpT3qpsW+5z0xviSJnPkVBiBnNfiwrPOXy2YR+ziLnf/S7M2OwJOPHAzyEL8bKzgB
 7PjDZuaytBIel45HNg2KH6wV3uZIkvJACDd3qZka0yxbUBeNjR6eq/GFuagkk0jTznX3
 kERJAt+widPqIm9cppVmtelARURSl/7KtmAhmxnwRxlvo0O/jaDd0fhQwl6aGC+GRsyj
 jX9Jfu6DT0r9HaqrYShkKwHSjftK507Pt74f7TNLX+WET381bBbGProfCIOuvhg7HO75
 NTgFxxIfXqhlkaiqYYG9Kz4GJnxnWfMgpn/DhQFbsN916gCpuAm/uYAUAnpU3CKGEFCi
 2bhA==
X-Gm-Message-State: AOJu0Yz0QNZhueLFhGH/+gJHrdoX9sL8ugQeT25bL6Cs62gp8qhVNq/w
 KAPmaIrrfbzuOZNsk1+u21eZniXecHvAUteZ7P/9xfP6zNbX4GCYHjIB5pcieHI3u8cDpy6TRe2
 N/Qw=
X-Gm-Gg: ASbGncv1nzRBFpTYlhigS60seA25kRZnYrREdSqSTIFa1v9WCIEnNtBb6IxsEBd4vFR
 bUoN+ZzVmw4fwWA20nLRnTt1a3TD031uUZ9QGprp7gv5rYFyYKzy2VTFZmEhjK95naq1x/K6FNh
 gjW/ZY9ur+W+lGeS5h+ZCzKDkNgdOh8lpFKwQXN6s18E00mduVbjvzvlIEPBKvMwsa7Oz3I7Thh
 v4IN0riZUr4OfrqdBhyNWhWhNFOJkzvP5CYg33YF6YTNzfMF8RGEg3ELd8L4wWu6DYKQih48Qgb
 2BN6pPK8TBHK1pDyzQabQSRpmlWVT4EbxRxV1S/1pGSOQWwkSb120QPm4uxGOn8vChVSz7LBdPl
 7e7KbIF0nEYXD9it5cYXOZzqf8NQG4pNtDXXAIuwDoCVLiSGHlnitRDQ9Ula1bUfbPU/EbRW5ZC
 9R1bmElLgFfbgTdrV+h8R0oGUMDRcWk7f52hc=
X-Google-Smtp-Source: AGHT+IEzpJrO6tB84dwNl8wp2bspfhiViAqmh6zp6+LF8RRqae26ZbTn4vqF29mFaB7rOACPFF7u+g==
X-Received: by 2002:a17:906:7304:b0:b6d:2d0b:1ec2 with SMTP id
 a640c23a62f3a-b72e04e4cc6mr451121266b.54.1762658429641; 
 Sat, 08 Nov 2025 19:20:29 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbcea8csm688092366b.8.2025.11.08.19.20.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:20:29 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] tests/erofs_test: Disable filetime check for erofs_compact
Date: Sat,  8 Nov 2025 21:20:09 -0600
Message-Id: <208e7de8e67b38522a708490312d213c0a6fc781.1762657969.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762657969.git.development@efficientek.com>
References: <cover.1762657969.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=development@efficientek.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q29tcGFjdCBFUk9GUyBpbm9kZXMgZG8gbm90IGFsbG93IGZvciBtb2RpZmljYXRpb24gdGltZXMg
dGhhdCBhcmUKZGlmZmVyZW50IGZyb20gRlMgY3JlYXRpb24gdGltZXMuIFRoZSBmaWxlIG1vZGlm
aWNhdGlvbiB0aW1lIGNoZWNrIGlzCmRvbmUgYmV0d2VlbiB0aGUgRVJPRlMgaW1hZ2UgYW5kIHRo
ZSBmaWxlIHN5c3RlbSB3aGVyZSB0ZXN0IHRlbXBvcmFyeQpmaWxlcyBhcmUgd3JpdHRlbiB0bywg
bm90IHRoZSBmaWxlcyBhcyBzZWVuIGZyb20gdGhlIG1vdW50ZWQgRVJPRlMgaW1hZ2UuClNvIGl0
cyBsaWtlbHkgdGhhdCB0aGUgZmlsZSBtb2RpZmljYXRpb24gdGltZSB3aWxsIGJlIGRpZmZlcmVu
dCwgbW9yZQpzbyB3aGVuIHJ1biBvbiBzbG93ZXIgc3lzdGVtcy4KClNpZ25lZC1vZmYtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbiB8IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91
dGlsL2dydWItZnMtdGVzdGVyLmluCmluZGV4IDM3ZjU0ZmFiZThmMS4uNTc5YjkzN2Y1YmMxIDEw
MDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4KQEAgLTU4Nyw2ICs1ODcsMTAgQEAgZm9yIExPR1NFQ1NJWkUgaW4g
JChyYW5nZSAiJE1JTkxPR1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCSMgRlMg
TElNSVRBVElPTjogcm9tZnMgaGFzIG5vIHRpbWVzdGFtcHMuCiAJCXgicm9tZnMiKQogCQkgICAg
Tk9GSUxFVElNRT15OyBOT0ZTVElNRT15OzsKKwkJIyBGUyBMSU1JVEFUSU9OOiBDb21wYWN0IGlu
b2RlcyBkbyBub3QgYWxsb3cgZm9yIG1vZGlmaWNhdGlvbgorCQkjICAgdGltZXMgdGhhdCBhcmUg
ZGlmZmVyZW50IGZyb20gRlMgY3JlYXRpb24gdGltZXMuCisJCXgiZXJvZnNfY29tcGFjdCIpCisJ
CSAgICBOT0ZJTEVUSU1FPXk7OwogCSAgICBlc2FjCiAKIAkgICAgTk9GU0xBQkVMPW4KLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
