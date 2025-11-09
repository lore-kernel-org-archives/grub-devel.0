Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C819CCF9F8
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 22:32:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIDxN-00054O-Rb; Sun, 09 Nov 2025 17:32:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIDxG-00052R-0Z
 for grub-devel@gnu.org; Sun, 09 Nov 2025 17:32:18 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIDxD-0002Gt-Ee
 for grub-devel@gnu.org; Sun, 09 Nov 2025 17:32:13 -0500
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-8b271e6833fso46186685a.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 14:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762727530;
 x=1763332330; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hlk2m4P+JootJDBXSnGS92IusFM7SYjH2n2HmPDan5Y=;
 b=vcNCCcJqgYIBpNwijrEOLgoA8JwC+LkwRpxDPCvywqdTIbQLzrmtfZm99SiKpeloJv
 DHJH8T9LCExlUID/ssVyC4rGT3a91roH2kA0doGvTBvPiNf7SyJYJmWqjlPhIuT46NfX
 qji//vCdw3Y5OPmbXZqx37CQqrMQcLI5hz34edLZBHswTP9aRYDnaDvRjHaUENowtvjB
 Xjw2leQb4RHPA4ZIsCJz/HrC5k4mqJnURJpUnZ0ROzYmFCYjFs1IG9yUQDwpmAyZ1WS1
 ZLdZJEaTBYv5tGg0KcLGOmCKryHOVRtZCKb8rvit+IXFygXMJp+L/i9/ERgzGzVDwSPa
 tAOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762727530; x=1763332330;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hlk2m4P+JootJDBXSnGS92IusFM7SYjH2n2HmPDan5Y=;
 b=Jk06DRq9fyzoyJROenlccdgQEYancgZ4187oNcLsi+WaMXRlT6G5JFk20q4bgwdPet
 X8jUTAy/DxKJESVFS+bjlK5DJc4dm4Eey5WZSuE0piHt15pZgk9+PnGQsPIOQFbwkQPU
 QB8K2eUusi3O9oXBrdMxMK+4fzwF8ZhxTQNJ3S1jzzvPlAebITY2gKp36jj6n3Tyei5h
 deDh4VtDMZXfrmEe56kLuiOZ62RbrE/71bORquZxKXoL9KR9XOieu5fyCJT7/BEIqPQW
 kSNptqvG9X1sAAWrFhsvHaLRRQV5HOE0NsyN0vW8u0omDJhWauXTrAIuPFsLzj47zmz4
 UMpA==
X-Gm-Message-State: AOJu0YwPsLu9krm/0WgyRDjv+1N/mPFGiQR1y82aQ7Zm3f8LFPXRibWb
 H0jbA1jKyMsSTrIWGYB7+amobGKmXtIMy6BWMyUxPW+wj7uAYFKnjIjgwe1BAwkbnOqDwfmIrD0
 1JAQ=
X-Gm-Gg: ASbGnctCuvJvlj0QqwdkcxeuwbMl53fqaRkJaDTof6GpwEcs8WPfdxFxjEP2RupLlP4
 J2VJ035la7F2/ooSFKOI0TaLJB20cNGz4KyKkRG6L8yQfeJOg/dzTyvSJOmuf+wZ+Fs/a7WjNOB
 DDcLEjEWAPqLMQI0ApSbLrfe9dZ26mBNEoHFpq4v/89e6NEr0MB5uPkomkYYTRfinoMA8BtZx7r
 mpBmjweCV3Da0QeXA0WOkDS1hIOygtRcD5sKNvZSce4QSWObLgGQDNVTzZjMaeoluNVZed4LJXY
 NjLwndTg4nLigKfSoYjPHQ7pZ/sHoAwSqcjs4INAqX58/7ZKDANLYxZkxe1QHsb24CmJKazwFrZ
 8oYg6ud3NdAoJlChEPjTO40Hin4quvtYUxMkWmPwRmIr8PWV4Xt6LcTjxq/0ojEQo1sQSCegqVX
 6flCTuUS2DnQ+nAWRSxzlEwlhq
X-Google-Smtp-Source: AGHT+IGonD4uk1dO3JSVSDW6vXDtwLrXqL4UVL0vARiKuqRkHk3RcmdvdRef9uZ7VabGGQecgrYqgw==
X-Received: by 2002:a05:620a:1a1a:b0:8a3:90cb:9224 with SMTP id
 af79cd13be357-8b24d69660bmr1009276685a.2.1762727529695; 
 Sun, 09 Nov 2025 14:32:09 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2355c2960sm871081285a.11.2025.11.09.14.32.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 14:32:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] linguas: Ensure that scripts runs from the directory that it
 resides
Date: Sun,  9 Nov 2025 16:31:52 -0600
Message-Id: <20251109223152.3741702-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
X-Spam_score_int: 28
X-Spam_score: 2.8
X-Spam_bar: ++
X-Spam_report: (2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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

VGhlIHNjcmlwdCBhc3N1bWVzIHRoYXQgaXQgaXMgcnVuIGZyb20gdGhlIHJvb3Qgb2YgdGhlIHNv
dXJjZSB0cmVlLAp3aGljaCBpcyB3aGVyZSBpdCBpcyBsb2NhdGVkLiBTbyB0aGlzIHNob3VsZCBi
ZSBlbmZvcmNlZCB0byBwcmV2ZW50CmFjY2lkZW50YWwgbWlzdXNlcy4KClNpZ25lZC1vZmYtYnk6
IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogbGluZ3Vh
cy5zaCB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9saW5ndWFzLnNoIGIvbGluZ3Vhcy5zaAppbmRleCBiOTVhZDRmN2Q5YzIuLjQ1Y2RmMmFj
MTRhYyAxMDA3NTUKLS0tIGEvbGluZ3Vhcy5zaAorKysgYi9saW5ndWFzLnNoCkBAIC0xLDUgKzEs
MTAgQEAKICMhL2Jpbi9zaAogCitTRElSPSQocmVhbHBhdGggLWUgIiQwIikKK1NESVI9JHtTRElS
JS8qfQorCitjZCAiJFNESVIiCisKIHJzeW5jIC1McnR2eiB0cmFuc2xhdGlvbnByb2plY3Qub3Jn
Ojp0cC9sYXRlc3QvZ3J1Yi8gcG8KIAogYXV0b2dlbmVyYXRlZD0iZW5AcXVvdCBlbkBoZWJyZXcg
ZGVAaGVicmV3IGVuQGN5cmlsbGljIGVuQGdyZWVrIGVuQGFyYWJpYyBlbkBwaWdsYXRpbiBkZV9D
SCIKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
