Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4730ACE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 04:24:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKqmi-0000iv-EK; Sun, 16 Nov 2025 23:24:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKqmg-0000ie-0R
 for grub-devel@gnu.org; Sun, 16 Nov 2025 23:24:10 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKqmd-0006x5-Lc
 for grub-devel@gnu.org; Sun, 16 Nov 2025 23:24:09 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-8b1bfd4b3deso314761685a.2
 for <grub-devel@gnu.org>; Sun, 16 Nov 2025 20:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763353445;
 x=1763958245; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hchEzi8wZlVqxX2yQP7FduC5hyufrQFwCB0Q87ZKFzM=;
 b=mucq+B4PiMSP+Rr5jCl+OdoJlrU7eBRQsEEF4Ig0nFH7iFiFANVcy8/3LDNQK9UM82
 1vWKW6qktTkTvL033GIHRt+WuLF5X831jHlS7zCVjHQLrYUiuXijG8iFNYXB1C0Lz8Fr
 Rq/s6dc71wugdyc+/My+GOcm9eb4OzAyYhKuokDEoGuCMr9Z3gU6LU32BcPxnUv/5vEt
 KCmPwNt78Q2rZdFTSXnZG6n/nW/fgZcnGQbmCI4LuO5KyK3H1NBKpiaYEoIpQ0e0TN7Y
 CtNojRft/sqC5Zd2wCN+IaZbQAprBmiZmdlLrGgShdkIRfkp4zmL9ivYzAaypNn2kM/h
 mdRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763353445; x=1763958245;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hchEzi8wZlVqxX2yQP7FduC5hyufrQFwCB0Q87ZKFzM=;
 b=gXO5IaOWGEUzloyYfzgyVY6E4kWU0wyEo5qyicgl8AicA3KYpzlkfpNaMxmfhv0Eqd
 FtIQxPjp3xrA6p47U6QqxcsACj5rl65BI6ZIP7UzatqipTPNa8UZaBZ2EvpcU+jGsz02
 Dkkhd4zEFCcuqjdRwrW7ciYWMm1J0XByFPtN+AXjrjS5rYQ8o/aWEUeVHhL6OBZ9f5vT
 4Pa6OALZFM9ObCaMtWo3jmza6oose3TeBAzq7Rwij7Dx7GoCN0dFxBXuku4xazdCmsGC
 +0lHWhEtn5hfYJMalEF8Ql69tvV6Gmy4m40lgb+nWu2vcbfAW7NIag8wFakaAQQk9Xlq
 TbqA==
X-Gm-Message-State: AOJu0YwcBPz0/qbgUREayTPt8ZQM5LgcYXoVzQDAXGkz2Zqe8NgJk/6l
 GAfWpn1v7FX1NUJaW2mXibis1NCzlDaYnvPxHBsyAACSYBTIIarY1QgOTUsp1I1aRJVGCkOMG8L
 CGXY=
X-Gm-Gg: ASbGncs65aw6gjTTnhSJ+U/lXm/+EenKBkCeROLuyDnQI15axPSfeG+zhK9Fs7Aw4Jz
 NzqbQlxlcqtt8WQ1Q55zXEHOX8QiGfMe8xs0x33peWQ86oVUH8qxpS/bsBEGOPfZHfNbOOcQRRE
 25vpNNcaqAztUn3gjvK8FA3ZBo4BMgmGSRIakwnteXXm5jiYBildoFxamoss3BUSxBR2+W+YWHk
 7wXo1cDkwu7b1TAIdf/x60sjTt0bZmcb6s03p/rfAMRIdlrttWhWPkyba8Ymrm6fjZyO8zrv+g2
 mLwYB82q9JWGhLsXZ870s4nqQ1G2mL0HOBpP8X8kssiZhCqNvBWMnOcLHJ1pvAuXzCkhSIZ4qRu
 fPEidv0NvuPKPdX3KlTh2nSe5lcWj0rxhWmlnmYCC7OtymkVstm4INo9yOQSiOR8QYm1c/+f67I
 YYlGllpnpt5NMFJMuDI+62tDLHPcdEWSXwU8S6AO989tPYqQ==
X-Google-Smtp-Source: AGHT+IHZ/r8q6VBKYENmXc/f4hT/0NATQAfksNbmEhBdletyXlV9AcvkjkUkRX4xiHO/dn+ys3Kyrg==
X-Received: by 2002:a05:620a:4546:b0:8b2:f962:79aa with SMTP id
 af79cd13be357-8b2f9627be4mr38203285a.72.1763353445176; 
 Sun, 16 Nov 2025 20:24:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2e4fcc2f7sm347349185a.9.2025.11.16.20.24.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Nov 2025 20:24:04 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2] linguas: Ensure that linguas.sh runs from the directory
 that it resides
Date: Sun, 16 Nov 2025 22:23:41 -0600
Message-Id: <20251117042341.875473-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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

VGhlIHNjcmlwdCBhc3N1bWVzIHRoYXQgaXQgaXMgcnVuIGZyb20gdGhlIHJvb3Qgb2YgdGhlIHNv
dXJjZSB0cmVlLAp3aGljaCBpcyB3aGVyZSBpdCBpcyBsb2NhdGVkLiBTbyB0aGlzIHNob3VsZCBi
ZSBlbmZvcmNlZCB0byBwcmV2ZW50CmFjY2lkZW50YWwgbWlzdXNlcy4KCnJlYWxwYXRoIGlzIHVz
ZWQgaW5zdGVhZCBvZiByZWFkbGluayBhcyB0aGF0IGlzIHJlY29tbWVuZGVkIGluIERlYmlhbidz
CnJlYWRsaW5rIG1hbnBhZ2Ugc2luY2UgYXQgbGVhc3QgRGViaWFuIDExLiBBbHNvLCB1c2UgdGhl
IHNoZWxsIHZhcmlhYmxlJ3MKcGFyYW1ldGVyIGV4cGFuc2lvbiBmb3IgcmVtb3ZpbmcgYSBzdWZm
aXggcGF0dGVybiB0byBnZXQgdGhlIGRpcmVjdG9yeQppbiB3aGljaCB0aGUgc2NyaXB0IHJlc2lk
ZXMuIFRoaXMgaXMgcHJlZmVyYWJsZSB0byB1c2luZyB0aGUgZGlybmFtZSBiaW5hcnkKYXMgaXQg
YXZvaWRzIGNyZWF0aW5nIGEgbmV3IHByb2Nlc3MuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGxpbmd1YXMuc2ggfCA1ICsr
KysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvbGluZ3Vh
cy5zaCBiL2xpbmd1YXMuc2gKaW5kZXggYjk1YWQ0ZjdkOWMyLi40NWNkZjJhYzE0YWMgMTAwNzU1
Ci0tLSBhL2xpbmd1YXMuc2gKKysrIGIvbGluZ3Vhcy5zaApAQCAtMSw1ICsxLDEwIEBACiAjIS9i
aW4vc2gKIAorU0RJUj0kKHJlYWxwYXRoIC1lICIkMCIpCitTRElSPSR7U0RJUiUvKn0KKworY2Qg
IiRTRElSIgorCiByc3luYyAtTHJ0dnogdHJhbnNsYXRpb25wcm9qZWN0Lm9yZzo6dHAvbGF0ZXN0
L2dydWIvIHBvCiAKIGF1dG9nZW5lcmF0ZWQ9ImVuQHF1b3QgZW5AaGVicmV3IGRlQGhlYnJldyBl
bkBjeXJpbGxpYyBlbkBncmVlayBlbkBhcmFiaWMgZW5AcGlnbGF0aW4gZGVfQ0giCi0tIAoyLjM0
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
