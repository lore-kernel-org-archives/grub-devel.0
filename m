Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A9DACE8D6B
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 00:02:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL9Ap-0007Ar-TJ; Mon, 17 Nov 2025 19:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Ao-0007AL-Fr
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:18 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Am-00087s-OS
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:18 -0500
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-4ee1fca7a16so13205711cf.3
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 16:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763424135;
 x=1764028935; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vUGkpsUjHaroiKurVzT9EsoBZR3NSFbkRYZ5oH50XpY=;
 b=Yc0QdtdQIfQgPMW+k1aQyOMkPfK+q+2zMJQMOKVVq/xd3AZMd8xds4yFsOIE0YXg1K
 aFfqECxp0Mlb53N4giKYoUHL+8fflGGCdzUm5/D8el6W4mqaKzTWoEeXK7JC/u8L6mkt
 61gombl9Atgc1LCGdB8SvFjOAOuSOLif72+riaakBgJhB0jmZJEwlECGqe0R72A6IVpS
 oKREPkbZxCHS7W2VmPcvWL6dg8F8oAqdIy9X/KtG44RZIgr7gLkLgdNtpzAacxhrgXZs
 CQpgJpNQJXjyMIYHaCLJ3fecrkuDXkG/1baYeE2Jq70WMGi6GYp/NKhn5bc+oBGk9loX
 L6Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763424135; x=1764028935;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=vUGkpsUjHaroiKurVzT9EsoBZR3NSFbkRYZ5oH50XpY=;
 b=jOxl3mHGG4RxYPgyp2qneGZvsVrpB+fxPUFSD6ezFr4UpQHfjnCqJRkF07BSkjoj60
 Ol3ZkzaK2o2kbpFYWe75ImZoj4yqoGswW6XFgUU5X6wD4LMDg2yaWs+wt/ZXRkNNu+57
 rIxrc7pTnI5Wi9h5FuZakytPhbSGEVtwq6VHqX/PM2+n7m7swulsLV2d0QklORV/VWQt
 nh+DSnLA1q9rrWzWOwr1G0vG8ayKMp5hu/I73Gx+kK35LAGbPlsku0hrjJ+2/ReoIs4y
 us3oBPC/LUSA16/1vz0kBoUl1qNJmfQ7ecRlUud/LW/HfQGBEvhdzuPNLLDkBfObVDKH
 zzyQ==
X-Gm-Message-State: AOJu0YwSBurwjSx7wXvUVJtMDCyOI0Kkdl00Pxa6uaF2VyAJm+vGfJuO
 2KN9a7HL/ktTlEUuXm/UpA++E7NEgB6oAgeQCA1fpHFhWhuwrEMODX0Y8R61va4B9sIIHKZj4X7
 sG1U=
X-Gm-Gg: ASbGncuQLa8kc0vDMkE7729Cu9LGtGYCb8XKuM5lhqXobtzjZHuEx+9DYOe/eP30xKo
 qdaId/pbn51IV4mzwa0VhSNPMM6BLPz9UqClmXMeqMBab2acxYwXxVU/RGfFT2Xf2myMAtwFCTe
 GAcYc8qn6r787/7kQGAjWnIVLJSYw5fZ2SXZfgmrXpMPCWlx6vstu2bzV0hwJF3Ztqy0Hk2O9i7
 zPXbRbq9dIrWvBZBfK2+P2Fo0Ht8My/W7TaiAKp2fRDDIG09xUUdP2f6z6IBMG9ebwuhIaqKKKH
 Ttfb5/5O9jjOIKRa8bmF336dr7e9rm2+Qx8AtXljI+1FRju7TJxcq12wCioB5WDdZYfjVJ8py3+
 YChrhq0O1xxwOeRmDRtBsb/OOkCyvuqNC7muApJdxNH5YRHJ1Ac85Tguvb5xsOxPl+L6/AMWDxO
 u4tBKx25ZzWz82FTqcl2UFJTzktoIBZmr89M82Db6WTWPelQ==
X-Google-Smtp-Source: AGHT+IHCXHfU8UGikl29odqJwXKTIRLBkde3r9mPLXq+KfCZevgKKvqBZYYwh3mH5ajn17X5lV2ueA==
X-Received: by 2002:ac8:7d0b:0:b0:4ed:b0f9:767f with SMTP id
 d75a77b69052e-4edf21688e0mr195509691cf.70.1763424135255; 
 Mon, 17 Nov 2025 16:02:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee275abad5sm21446191cf.14.2025.11.17.16.02.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 16:02:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/5] docs: Add note and explanation that the privileged user
 is required for properly running the tests
Date: Mon, 17 Nov 2025 18:01:42 -0600
Message-Id: <55676b8471d5660ac199a2203a3dfa577861fa87.1763423880.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763423880.git.development@efficientek.com>
References: <cover.1763423880.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBkb2NzL2dydWItZGV2LnRleGkgfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi1kZXYudGV4aSBiL2RvY3MvZ3J1Yi1k
ZXYudGV4aQppbmRleCA5YTJlOWQ5MDYyNGYuLjlkMjU2MTQ1ZWFhMCAxMDA2NDQKLS0tIGEvZG9j
cy9ncnViLWRldi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi1kZXYudGV4aQpAQCAtNDk1LDYgKzQ5NSw5
IEBAIFRoZXNlIGRlcGVuZGVuY2llcyBhcmUgY3VycmVudGx5IGRvY3VtZW50ZWQgaW4gdGhlCiBA
dXJlZntodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2NnaXQvZ3J1Yi5naXQvdHJlZS9JTlNU
QUxMLCBJTlNUQUxMfQogZmlsZSBpbiB0aGUgc291cmNlIHJlcG9zaXRvcnkuIE9uY2UgaW5zdGFs
bGVkLCB0aGUgdGVzdCBzdWl0ZSBjYW4gYmUgc3RhcnRlZAogYnkgcnVubmluZyB0aGUgQGNvbW1h
bmR7bWFrZSBjaGVja30gY29tbWFuZCBmcm9tIHRoZSBHUlVCIGJ1aWxkIGRpcmVjdG9yeS4KK1Rv
IHByb3Blcmx5IHJ1biBhbGwgdGhlIHRlc3RzLCB0aGUgdGVzdCBzdWl0ZSBtdXN0IGJlIHJ1biBh
cyB0aGUgcHJpdmlsZWdlZAordXNlci4gRm9yIGluc3RhbmNlLCB0aGUgZmlsZXN5c3RlbSB0ZXN0
cyByZXF1aXJlIGNyZWF0aW5nIGFuZCBtb3VudGluZyB0aGUKK3Rlc3RlZCBmaWxlc3N5dGVtcy4K
IAogQG5vZGUgVXBkYXRpbmcgRXh0ZXJuYWwgQ29kZQogQGNoYXB0ZXIgVXBkYXRpbmcgZXh0ZXJu
YWwgY29kZQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
