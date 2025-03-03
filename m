Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 085D9C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0vi-0007QZ-Fv; Mon, 03 Mar 2025 03:13:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uh-0006Ua-1i
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:35 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uf-0006Q2-IR
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:34 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-7c0bb7328fbso479072785a.2
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989552;
 x=1741594352; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1cxZHSWy9HqtiMQArF4/pyN6V+cMXz7Gn4WZSyoj0j4=;
 b=Qc2h1xJgAEqRZsCbrUG6R4VKis+itHjOcbiH0geOd+j6oE8As3dKkohn475SDgFLFL
 tVgtZ97I7fKGeura8aFCcRl/UF43TBPHPzlWc+BoD/3/LeIdFLueIZDRSBthpDPrkfWm
 z6DW2kt+8Ro5QZFCWmCt8bJPYueINId1Gi9mQWN2OX0cShaBzAkvBsxHrVoHYvPTuxU3
 hVlAzgyQQNvPyqf9JYdM9jSt5uZJIqMqw/SIjxEstDNxjv8GGyxnnGbSL59g2x7I3rrc
 +qNlmAJwqeAFr72bMtCAGkchl0fcWwBu3BClxgmIujzKsNg8DLsIGdizMENuNpBjBB1G
 cIFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989552; x=1741594352;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1cxZHSWy9HqtiMQArF4/pyN6V+cMXz7Gn4WZSyoj0j4=;
 b=MiQZHgqCiHXwkHc/g4nr28qhPIZPf5VlrpWXGWfjv2anAWEQmok3FLKhVZuRBNiS53
 RBaVnzXAawHeBYBsKiejfqGTcAY1xjWVNE0y/CwIxn1e+bSd2R18ewo6G2PL5zK3GfCk
 Zgns7mDBh5A7l1bRV9kzlPTOQqGAqUgbXaWAJVuPrh2E3Zatfu9Hj71hnbFuzeb5HjF2
 5yZIzswiof8O+2qUXZttaKaNKwBKEwSguM2YOOuyvj8uOKCipc8o8H+L5FfDUTYn9hOI
 MBSa4zOSav4Kvea3LmemJdM9xmq+0jAVfGwDAVPitski+eUnrKkQDBuPIrk6IL/a0PuN
 V2Nw==
X-Gm-Message-State: AOJu0YxoXM8JV1eLleq7Irr8AxJKoysCNkLvaaY11UQ9oYTNzMLw9dGh
 QPo5gdPIeqqReSVTXNum6HBK264z4IAhCe3HQ0ipbdJMk8VtmPykAxBulhmVp7sVB3fy0vafVes
 =
X-Gm-Gg: ASbGncvC148AQuBlIpa0iWIeWRT6galOL5n+guAipwvZN19erVQaYPsZcXXrnbbnzmH
 DSXwxUa3Gladr7whMfHjUSJRrgMsOaFlWjgmgP9W8hnYjThllHeWiEIJI8Ns0H7MLQF1w+jUlGx
 3ia4V6s07CLrEO5Utkrxjm2k7xT9Elyh0lKHqM7UbpTTRI8itOH/wykcqCgZTA9l/3AisheLE8W
 Lde74BWrkfmWXMcO++F3QIJHrZPLEBBo2F5+3qWt4/a89U7CxZt1ZqlPnndzj2sv1wh72buLpGS
 Z3AG1rw/2ReMBQ2/wsY/jx23QdR8pWURDMHQaWDPfA6X8lJdREpCJfFDVrFJs9SsFg==
X-Google-Smtp-Source: AGHT+IFDFxSJ1AWotiATRMKe0/5YSXvdNf7TC6Wamd1oZegaEAve/MfOoTDAfC6QPdfAcRStwVf5mw==
X-Received: by 2002:a05:620a:8904:b0:7c3:c4ba:d8a9 with SMTP id
 af79cd13be357-7c3c4bae452mr121397885a.6.1740989552368; 
 Mon, 03 Mar 2025 00:12:32 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:31 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 5/6] tests/grub_cmd_cryptomount: Remove temporary
 directories if successful and debug is not on
Date: Mon,  3 Mar 2025 02:12:05 -0600
Message-Id: <779233064126da189215a57e91e0d7e85164b0f9.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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

RnJvbTogVGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgoKZ3J1Yl9jbWRfY3J5cHRv
bW91bnQgY3JlYXRlcyBhIGRpcmVjdG9yeSBwZXIgc3VidGVzdC4gSWYgYSBzdWJ0ZXN0IGlzCnN1
Y2Nlc3NmdWwgYW5kIGRlYnVnZ2luZyBpcyBub3Qgb24sIHRoZSBkaXJlY3Rvcnkgc2hvdWxkIGJl
IGVtcHR5LiBTbyBpdApjYW4gYmUgZGVsZXRlZC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hi
dXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogdGVzdHMvZ3J1Yl9jbWRfY3J5
cHRvbW91bnQuaW4gfCA5ICsrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIGIvdGVzdHMvZ3J1
Yl9jbWRfY3J5cHRvbW91bnQuaW4KaW5kZXggOGRjOTkxMjdkMzllLi5lYWExODdlZmFkMGEgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCisrKyBiL3Rlc3RzL2dydWJf
Y21kX2NyeXB0b21vdW50LmluCkBAIC01NCw2ICs1NCwxNSBAQCBfdGVzdGNhc2UoKSB7CiAgICAg
c2V0IC0tICIkQCIgJChbICIke0VYUEVDVEVEUkVTfSIgLWVxIDEgXSAmJiBlY2hvICItLXhmYWls
IikKIAogICAgIG91dHB1dD1gIiRAIiAyPiYxYCB8fCByZXM9JD8KKyAgICBpZiBbIC16ICIkZGVi
dWciIF07IHRoZW4KKyAgICAgICAgaWYgISBybWRpciAiJFRNUERJUiIgPi9kZXYvbnVsbCAyPiYx
OyB0aGVuCisgICAgICAgICAgICBlY2hvCisgICAgICAgICAgICBlY2hvICJOb3RlOiBUZW1wb3Jh
cnkgZGlyZWN0b3J5IGNhbm5vdCBiZSByZW1vdmVkOiIKKyAgICAgICAgICAgIGVjaG8gIiAgICAg
ICAgJFRNUERJUiIKKyAgICAgICAgICAgIGVjaG8gIiAgICAgIFBsZWFzZSBpbnNwZWN0IGFuZCBy
ZW1vdmUgbWFudWFsbHkuIgorICAgICAgICAgICAgZWNobworICAgICAgICBmaQorICAgIGZpCiAg
ICAgVE1QRElSPSRfVE1QRElSCiAKICAgICBpZiBbICIkcmVzIiAtZXEgIiRFWFBFQ1RFRFJFUyIg
XTsgdGhlbgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
