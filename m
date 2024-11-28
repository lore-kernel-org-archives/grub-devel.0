Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D0A8D70DEC
	for <grub-devel@archiver.kernel.org>; Thu, 28 Nov 2024 18:42:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGjT5-0003Uk-VH; Thu, 28 Nov 2024 13:42:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tGjT2-0003S7-L7
 for grub-devel@gnu.org; Thu, 28 Nov 2024 13:42:21 -0500
Received: from mail-il1-x130.google.com ([2607:f8b0:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tGjT1-00077f-3Y
 for grub-devel@gnu.org; Thu, 28 Nov 2024 13:42:20 -0500
Received: by mail-il1-x130.google.com with SMTP id
 e9e14a558f8ab-3a7685abbc4so4331915ab.2
 for <grub-devel@gnu.org>; Thu, 28 Nov 2024 10:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1732819338; x=1733424138; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=NLI6qVWLV/hr7R90etwi/Uw68qiGYD5SfkJszRgP+M0=;
 b=c0r719WjdNm3tRrslbREH5sZgJ9KWsaBTTy2cNaUEKhLESetGyia2g+UuZ2zhhhFTj
 0wcA4dtLGy5Ir+vDTIhoTVG4JlwtYbw/3HiP7aAl2k7LGotYSKY7+ZqBLMUP79ZZgkyE
 0RZLwVANz20fOCD2XlmFiqXdavo2+6Jnt12PQRqYpu9E5dtrKXtdAV90+voE5FSKqxN/
 hOxsZ6nHpiFSR3j2+cYCQQBuJDE1/gD2smHKER+Tk4JXr0uN5fOC60DeUXYHyPIQxsp4
 ygZeSA49Ti6Yu2302L8gHlEzLj+0locBKqk2NO5FtS9oS3qO0QljwrXtcGtYnx7OB2MV
 RP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1732819338; x=1733424138;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=NLI6qVWLV/hr7R90etwi/Uw68qiGYD5SfkJszRgP+M0=;
 b=JQ3jPx6JSTiLDo5Ft7PNHUdQZUagq3tMyRBM0v49FJLWbFSjC9zBWY0EFLcMdHd7OP
 ujAKAHjkEAqwD/6q6frZ2vugIf7FU+8pOOtv3eIeunij63FvXfc3KvWqb0iYVc12RWbX
 UikV0p2kl4VAtjVQQdVOMNZpqKilA1d6QvERZXvYKb/xLvpZcx5IPRi9lLK+xDDiIby+
 MmFsldgUxNCluqU6N6ZN34jpsBY0oVi69pbGrOR0yCC77D6jp/3hUj6dZpMUL/tq1Niw
 W4w0BH7/G7Nh2XKW36E5Jf08gPHrX+itmGClVeAMvkd4sdyfpE0euajhJkQA5IAaU1gs
 l1Gg==
X-Gm-Message-State: AOJu0YzdJQtZqOh8kxicpPRZPeAqy7zg/U6hQCGk+wN4/r79m5t5rgam
 wb+Q9k8hd7NQlNbiWyjFb5gkd/hDbuUvT0YJWQkRpdSaTCUbaGZ6imMYBf3g
X-Gm-Gg: ASbGncsLzBeJiSIFCowD/dfijx09WcrysiWR/S/rPSLqd5967PVhDyFx8MiG4vRiz3G
 dsV8NY1YU9YbbWfqRq6UyXmF8MzVmMtaz21/ovdyb1YMtPmyV4q4+NA2WNyNZahKA48hA+pabAU
 0eaJfxekhPcj4TMBOa8/VNKIXrujB0Vr2HmxaaEpbds/osMmQ+DdJF2tnLWnv+wxglqBeh1xHWg
 ebMU/E0G/7V6D1kWDJo7gYwoW3TTrSc2261PwQ+8ByX8DTuFP4JoyPBRb4iPFfVqHDX11VDmH2q
 tpxYc7PW1BXyXDLYWgsJNuwnc0LHubSiuOkwXylZRBn2ug==
X-Google-Smtp-Source: AGHT+IEkpkIDeNYPWb7LlbbmgJUzyvgwS7LSOBTM0/oMSxl8iO6uXDA+IUe76b5kNgu06CJRSRabOQ==
X-Received: by 2002:a05:6e02:1a02:b0:3a7:be5e:e22d with SMTP id
 e9e14a558f8ab-3a7c55237d6mr84662005ab.2.1732819337846; 
 Thu, 28 Nov 2024 10:42:17 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4e230dcc3fesm391469173.61.2024.11.28.10.42.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Nov 2024 10:42:17 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/3] docs: Document Module virtionet
Date: Thu, 28 Nov 2024 12:41:40 -0600
Message-Id: <20241128184142.270109-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241128184142.270109-1-adhamilt@gmail.com>
References: <20241128184142.270109-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::130;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x130.google.com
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

QWRkIGRvY3VtZW50YXRpb24gZm9yIG5ldyBtb2R1bGUgdmlydGlvbmV0IHdoaWNoIGNhbiBiZSB1
c2VkIHRvIHByb3ZpZGUKbmV0d29yayBkcml2ZXIgc3VwcG9ydCBpbiBHUlVCIGluIGEgdmlydHVh
bCBlbnZpcm9ubWVudCBsaWtlIFFlbXUuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24g
PGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE2ICsrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9j
cy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCA3OGQ0N2Y0NjcuLmUwMDAyMDk1YyAx
MDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTQxNjcs
NiArNDE2Nyw3IEBAIE1vZHVsZXMgY2FuIGJlIGxvYWRlZCB2aWEgdGhlIEBjb21tYW5ke2luc21v
ZH0gKEBweHJlZntpbnNtb2R9KSBjb21tYW5kLgogKiB2aWRlb2luZm9fbW9kdWxlOjoKICogdmlk
ZW90ZXN0X21vZHVsZTo6CiAqIHZpZGVvdGVzdF9jaGVja3N1bV9tb2R1bGU6OgorKiB2aXJ0aW9u
ZXRfbW9kdWxlOjoKICogd3Jtc3JfbW9kdWxlOjoKICogeGVuX2Jvb3RfbW9kdWxlOjoKICogeGZz
X21vZHVsZTo6CkBAIC01ODYxLDYgKzU4NjIsMjEgQEAgc3BlY2lmaWVkIHdpZHRoIGFuZCBoZWln
aHQuCiBUaGlzIG1vZHVsZSBpcyBpbnRlbmRlZCBmb3IgcGVyZm9ybWluZyBhIGZ1bmN0aW9uYWwg
dGVzdCBvZiB0aGUgdmlkZW8KIGZ1bmN0aW9ucyBpbiBHUlVCIGJ5IGRpc3BsYXlpbmcgYSB0ZXN0
IGltYWdlIGFuZCBjYXB0dXJpbmcgYSBjaGVja3N1bS4KIAorQG5vZGUgdmlydGlvbmV0X21vZHVs
ZQorQHNlY3Rpb24gdmlydGlvbmV0CitUaGlzIG1vZHVsZSBwcm92aWRlcyBuZXR3b3JrIGRyaXZl
ciBzdXBwb3J0IGluIEdSVUIgZm9yIGEgInZpcnRpbyIgZGV2aWNlLCBzdWNoCithcyBtYXkgYmUg
YXZhaWxhYmxlIGluIGEgdmlydHVhbCBlbnZpcm9ubWVudCBsaWtlIFFlbXUuIFRoaXMgZHJpdmVy
IHVzZXMgdGhlCit2aXJ0aW8tcGNpIGludGVyZmFjZSwgYW5kIHByb3ZpZGVzIHN1cHBvcnQgZm9y
IFBDSSBJRHM6IFZlbmRvciAxQUY0IHdpdGgKK2RldmljZSBJRCAxMDAwICh0cmFuc2l0aW9uYWwg
dmlydGlvIG5ldHdvcmsgZGV2aWNlKSBhbmQgVmVuZG9yIDFBRjQgd2l0aAorZGV2aWNlIElEIDEw
NDEgKHJlZ3VsYXIgdmlydGlvIG5ldHdvcmsgZGV2aWNlKS4gVGhlIGZvbGxvd2luZyBpcyBhbiBl
eGFtcGxlIG9mCitwYXJhbWV0ZXJzIHRoYXQgY2FuIGJlIHBhc3NlZCB0byBRZW11IChpbiB0aGlz
IGNhc2UgdGhlICJUQVAiIGludGVyZmFjZSBpcyB1c2VkCit3aGljaCBwcm9iYWJseSByZXF1aXJl
cyByb290IHBlcm1pc3Npb25zIHdoZW4gbGF1bmNoaW5nIFFlbXU6CitAc2FtcHstbmV0ZGV2IHRh
cCxpZD1ob3N0bmV0MCxpZm5hbWU9dGFwMCxzY3JpcHQ9bm8sZG93bnNjcmlwdD1ubyAtZGV2aWNl
Cit2aXJ0aW8tbmV0LXBjaSxuZXRkZXY9aG9zdG5ldDB9LgorVGhpcyBtb2R1bGUgbWF5IGJlIHVz
ZWZ1bCBpbiBjYXNlcyB3aGVyZSB0aGUgbmV0d29yayBkcml2ZXIgc3VwcG9ydCBwcm92aWRlZAor
YnkgdGhlIEJJT1MgLyBVRUZJIGFyZSBub3QgYXZhaWxhYmxlIChzdWNoIGFzIHdoZW4gQklPUyBQ
WEUgaXNuJ3QgdXNlZCkgb3IKK3doZW4gYSBzcGVjaWZpYyBjb25maWd1cmF0aW9uIGRvZXMgbm90
IGhhdmUgYSBuYXRpdmUgbmV0d29yayBkcml2ZXIgYXZhaWxhYmxlLgorCiBAbm9kZSB3cm1zcl9t
b2R1bGUKIEBzZWN0aW9uIHdybXNyCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0
aGUgQGNvbW1hbmR7d3Jtc3J9IGNvbW1hbmQgdG8gd3JpdGUgdG8gQ1BVCi0tIAoyLjM5LjUKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
