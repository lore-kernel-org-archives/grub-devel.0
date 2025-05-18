Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CAA5C3ABD8
	for <grub-devel@archiver.kernel.org>; Sun, 18 May 2025 08:00:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGYwe-0008B8-13; Sun, 18 May 2025 04:00:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uGYwT-000885-21
 for grub-devel@gnu.org; Sun, 18 May 2025 04:00:18 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uGYwR-00077l-FC
 for grub-devel@gnu.org; Sun, 18 May 2025 04:00:16 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-30e57a37294so3029380a91.2
 for <grub-devel@gnu.org>; Sun, 18 May 2025 01:00:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747555213; x=1748160013; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wD7gIfAAI4o4wFG12fuqsZWCAIP2LJvC/FTlFll6MTY=;
 b=jg9oGIKXG/voWglQgSO8gYJCHqZYQe+Q2Lyq+UbqQbgFIY8G49xsG0M7laTJsEOxmH
 k3oTxRHlq5M4DE8Feav0Jrvm4NiWhm8qaDVrOkeNbpiS42lkgDwjKnX+39HV8/eWHWuA
 +PRX9ofr2s0p2njQREsE5qWge+LXlLytfrvJvGzruQVePX0Le3YSp65PveWPoEPYgLkX
 NtLUzqZ6WN+Vd9dmh1RboHF0M8/iD8VIJ7TsiY/isBeipfzjIFM6A89Huw5GSk82UB7J
 fQGTOHuKrpZwTmb+rZmMrX+piAi76lowv/JzAGeHs1vC17at9BvCzPQC9/HiVHq9C39D
 o2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747555213; x=1748160013;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wD7gIfAAI4o4wFG12fuqsZWCAIP2LJvC/FTlFll6MTY=;
 b=EkfDAOGH0aUau/uc2wUyvAgyRNPh62IJcqG4ptCixJ/fFKxa1V3CkBxscBP2IfyPTf
 EIcOX0+rN7LjbIAQjM92hBSz6xPMMNZFYBoIIQI7+tPGXQd+OiCJjERzVR0g2hCJdnN6
 fJVEe9ZrdXFnlnWVTDxo/mFeWF8zX9aBJ+uqR6gHiiFmGkL5FS0PfDXOEQH2WeEtDUHT
 cy2DfWjxc9l1HW8lFBYlVJqTqeyqWySWX8kS3OTJwATPmxRU1lin2JQPsRCV3AWJgxJ+
 nyE9BFmNf4wdoWM1M0SxzRKyW30ZbVfrkuJXb/ROt4wELYC1lp2MO9ghy80b4kbGrcIm
 Zb4A==
X-Gm-Message-State: AOJu0YzOFLDKrtQW0Ni63IVqePzqUWgYP1DJhS96YTCkZBAN1rR5GBf0
 hA2qJLY7wOdEOKz/GXsM72jA+LyeifzXI8MxSsbRuSise4nkD5rDWP9K78gkOFHv
X-Gm-Gg: ASbGncv5Q4AD2/O5Vdu104A4Lps/oPFuOs5nvTtzJ7NSmg2TtyyPJzID6MlXcICrKKF
 xsXBKyy+4uEQfewbOpUtIr1ngTRto7dSYf68Y4uQtsXe24SKMI9tKPnKuIEqawQLPGng99SEEfv
 2M9juiv6yt7AAY4GetBrSzlgitCuO30OuJr9v/URayDCxfNoSMr6qrJ8VU+Jk9oBaK3gJOrYyMi
 Du6fW2hrT/aIsM9clBuQrXrw2CLBDlN99hFdGQZIzfM1C/dwpXxIo0zxt9Mo3I+Vmb7vfyO6Kt5
 vpD742lARGDQkNT25JOBHw5w/FJRLnN8dIgiYQEwfVV6qPDm51EvxEftjqhVDFnkFrfr3t/13Tu
 gXPycPn/QXTi2oATb3WY=
X-Google-Smtp-Source: AGHT+IHUgB/ZU/YMdl3M20dqUP2cz9IYN+fZsN4mIdtFegg39lBHqrPJZF88MgKQ5sxU3hIPNFMUdw==
X-Received: by 2002:a17:902:c951:b0:22e:7971:4d48 with SMTP id
 d9443c01a7336-231de37ebb8mr107381875ad.45.1747555213535; 
 Sun, 18 May 2025 01:00:13 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 d9443c01a7336-231d4eba4bcsm40158865ad.182.2025.05.18.01.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 May 2025 01:00:13 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: [PATCH v1 1/2] envblk: ignore empty new lines while parsing env files
Date: Sun, 18 May 2025 13:21:20 +0530
Message-ID: <20250518075121.76584-2-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250518075121.76584-1-yesshedi@gmail.com>
References: <20250518075121.76584-1-yesshedi@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+CgpF
bnZpcm9ubWVudCBmaWxlcyBtYXkgY29udGFpbiBlbXB0eSBsaW5lcywgd2hpY2ggc2hvdWxkIGJl
Cmlnbm9yZWQgZHVyaW5nIHBhcnNpbmcuIEN1cnJlbnRseSwgdGhlc2UgbGluZXMgYXJlIG5vdCBz
a2lwcGVkIGFuZApyZXN1bHRpbmcgaW4gaW5jb3JyZWN0IGJlaGF2aW9yLiBUaGlzIHBhdGNoIGFk
ZHMgYSBjaGVjayB0byBza2lwIGVtcHR5CmxpbmVzIGFsb25nIHdpdGggdGhvc2Ugc3RhcnRpbmcg
d2l0aCBgIycuCgpTaWduZWQtb2ZmLWJ5OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNo
ZWRpQGJyb2FkY29tLmNvbT4KUmV2aWV3ZWQtYnk6IEFsZXhleSBNYWtoYWxvdiAgPGFsZXhleS5t
YWtoYWxvdkBicm9hZGNvbS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi9lbnZibGsuYyB8IDIgKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvZW52YmxrLmMgYi9ncnViLWNvcmUvbGliL2VudmJsay5jCmluZGV4
IDJlNGU3OGIxMy4uZjA4ZGFiYWFkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2VudmJsay5j
CisrKyBiL2dydWItY29yZS9saWIvZW52YmxrLmMKQEAgLTIzNSw3ICsyMzUsNyBAQCBncnViX2Vu
dmJsa19pdGVyYXRlIChncnViX2VudmJsa190IGVudmJsaywKCiAgIHdoaWxlIChwIDwgcGVuZCkK
ICAgICB7Ci0gICAgICBpZiAoKnAgIT0gJyMnKQorICAgICAgaWYgKCpwICE9ICcjJyAmJiAqcCAh
PSAnXG4nKQogICAgICAgICB7CiAgICAgICAgICAgY2hhciAqbmFtZTsKICAgICAgICAgICBjaGFy
ICp2YWx1ZTsKLS0KMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
