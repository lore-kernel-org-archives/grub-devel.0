Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F2F5CCD1BF
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 15:55:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCgad-0006fn-St; Sat, 25 Oct 2025 11:53:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgaa-0006di-9i
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:56 -0400
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgaY-000175-Ko
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:56 -0400
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-87c13813464so41251446d6.1
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 08:53:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761407632; x=1762012432; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0MtEXAkwXiNIBZRtsoZLvpNuY8jsy7RS0oAr/wHleGg=;
 b=TeXacUBenPxTJZUMpTy8bT3IwEhYxiDfxGy5u0RXsgnDjg9DpPiO4WLEQN7KtbtLr7
 U0Gv4UhjJNCzyjRDytOhy/oNFP4d5xb/PVYK8u3Ty3uMctDM2mfrUloHkcn5GcUjKkam
 jU4OFq3dscIZE4mdqw7pIYftL07ii1AuwUqwgdIk6/5Er71xTXzGAkKxLIBc7mEkMJwU
 kwof2LQ+oNY2H/DdMTLsSO/qax3O0eBARXerMdeiElq9MYkOy5bEdmYaw/Eu5KlHkuIP
 MwiPwCsSKamcFBq01Pk8xRKEvYgmZ/vixvtYeNaBVF0yN4ryVviJR7UCOXh5K9Uru2z/
 TOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761407632; x=1762012432;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0MtEXAkwXiNIBZRtsoZLvpNuY8jsy7RS0oAr/wHleGg=;
 b=EtDsMnG7BRjdCU/wnLOwtwdELtHebU1dEpQhYFg+iKpWWuwnxnR0rK/l3AMzV4fDBw
 vUvdz8T4Jo3OAh2KF8nShaLKjh9eo4xTrUamsmNMhsTTewB7IVMkxabXDty2dzKYyy/w
 0xyu9NinpeTeQsekP+Nkno5YtHHzEOzqboA+GC/UbMCPD4X3wv+CdlWJJtQgBzU+Qgwe
 mbWShFLw4v2AHpqOTLQknFtHu9zwX7lsasjUdTOK+1z/PYeRWgBaFJwaOfkkajACOgnN
 cYnpoWRRbWklcBbPKsFkIxeTB//XWu2lR/jHNKKszNr8a9wtD0kxK8RCha2F66CurMZ3
 /HcA==
X-Gm-Message-State: AOJu0YzjLmanCOf1XKgz+Maz8SzHnxoUB2uiDLsipW/uT+biUa0XZZLK
 SgcnU2lKyEeYbKN80POgyWszMswWLEMmcNvKsmmDN+At4BmppgUQpg/GUAgmAi/W
X-Gm-Gg: ASbGnctoU4xm06eRNTArMFtX+iPWBmdUjjhDPkZ7yCan8qky/8+ij+yGzMXrA5yrubF
 WTd5JQKWu5qaakwOI0mwFbBZe5Ppb1ZSLGS1ozUD1MgEE503LQ/FjC9HPXH9bmVUSqhpuGGnb6F
 vVo2b0NpJioUirGllqOEJ6fABduSBZNxRMhzXl5YODVPauCexHzogjijFZVePG/ulMyoAczzO+G
 P8ZeJL/gvB0sGk3lzU/vABe982F0v4bg+b5lILDru8lPdPMBIIbNePsPcoOMZ4BHWHXgL/F7V/V
 k1HHWzZYhIiv/7hiiAsyMaLoiQTpnluYMr5rNbUuapoq2/neYHF3J1g3ZPN0sIrTU14f2V/phbB
 0QKKW5sn82XkCTS2CA2G/9bTqUWELFKk3hH3HBWlf4rNcpK0NDm65nPvjzvQum2GdZnjSr6gk4R
 6eGWXOUAj1EseDox7Dr8TULwcQ8WpG6BJ6ENq99EL5o9dEigli0UoeXxAgc11BGpTsydPn5Xlkh
 bj3jt+IIuNyXPyGbJsuI1jr4VGzSFQ=
X-Google-Smtp-Source: AGHT+IHdVUrCJcav1463+n3/s6lmusQEEw2SbCfNIXIqf2TrPjBGnx26ImK+a/maEJQv6evKdPUMdw==
X-Received: by 2002:a05:6214:406:b0:791:c933:ad45 with SMTP id
 6a1803df08f44-87c20637704mr330284196d6.37.1761407632239; 
 Sat, 25 Oct 2025 08:53:52 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-87fc48f7323sm15796926d6.29.2025.10.25.08.53.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Oct 2025 08:53:51 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/4] build: Include MAINTAINERS and SECURITY files in dist
 archive
Date: Sat, 25 Oct 2025 10:53:37 -0500
Message-ID: <20251025155340.578883-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251025155340.578883-1-adhamilt@gmail.com>
References: <20251025155340.578883-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf2c.google.com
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

SW5jbHVkZSB0aGUgTUFJTlRBSU5FUlMgYW5kIFNFQ1VSSVRZIGZpbGVzIGluIHRoZSBkaXN0IGFy
Y2hpdmUKZm9yIHJlZmVyZW5jZSBpbiBkaXN0cmlidXRlZCBhcmNoaXZlcyBieSBlbmQgdXNlcnMu
CgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0t
CiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9N
YWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IGRjYjBiZWQwNy4uOTM2ZDNiZWY2IDEwMDY0NAotLS0g
YS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0
CkBAIC04Myw2ICs4Myw4IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9Mem1hRGVjLmMK
IEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2ZzL2NwaW9fY29tbW9uLmMKIAogRVhUUkFfRElTVCAr
PSBCVUdTCitFWFRSQV9ESVNUICs9IE1BSU5UQUlORVJTCitFWFRSQV9ESVNUICs9IFNFQ1VSSVRZ
CiBFWFRSQV9ESVNUICs9IHV0aWwvaTM4Ni9lZmkvZ3J1Yi1kdW1wZGV2dHJlZQogRVhUUkFfRElT
VCArPSB1dGlsL3Nwa21vZGVtLXJlY3YuYwogRVhUUkFfRElTVCArPSB1dGlsL2ltcG9ydF9nY3J5
cHRoLnNlZAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
