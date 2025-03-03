Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89E7EC282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0v0-0006e3-8d; Mon, 03 Mar 2025 03:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uj-0006WM-61
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:37 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uh-0006Qi-M9
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:36 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-7c04df48a5bso438409485a.2
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989554;
 x=1741594354; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AnY9M6HgC7ZtzMaRW5Vq58MWcXwu4WsI4jbejo1fX70=;
 b=laW24JqfvGTh3XkDvIP/W+vxvGBGJA4FWhHZ33l33e89bhZe1mYOm+fO12mKEQLXjH
 RLO5ugsGDkG9HVtg4oqQpTidLaeEMqSxadQdKLdFrxnI2NtSseV9DpWIHjWx/++hWFZS
 4l8dKjbgXbmngUAzPBfdc+zwDKBL1sAzUiObuyULGywmtRiupidgx/eTTHbd2jKknTJo
 xgQNj45DO+aNBYN6LQHGra72X/TctUQGIyW35kXlbb1YCtvTk3fHCIziOR8Jv44ZidMh
 rLaBfNc/MGvxU04ad70a/xN9IW2TzI9wRJxHTJ6IrPygWfXisM1YLc+CA4zwwqrN1Y0Q
 k02w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989554; x=1741594354;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AnY9M6HgC7ZtzMaRW5Vq58MWcXwu4WsI4jbejo1fX70=;
 b=bMAvYpjDBVpyqzP4wkmmZsci1Hh4j6F+asqqkcMTr7mu7e2ky+BIhE9bvMQvauWO+m
 DLNiPXKN05ApQl5BkPToxZ2XEhj24XArXSbjYoZQgg3zJ1jgIOB3hsL6sndiC+scVcT8
 voO9er/7Z7dWHQ0OYKjAiRBg4QELXnmzEwq+3k/pHO++Drw2COf1TuDtrq2qrA/x/Ija
 ta6TdTxL68vIeKUWEV0vplj1loIsgxW20dq2QR2o/khvDo2FtI/xolIr+hxWfsbDCMo6
 i3nK8NtQH5qTCXHXVFcMAVfOQ882In4rSlaegx8LKKrPNVO2KMxB77XF2qHKHDULdgYI
 vZBw==
X-Gm-Message-State: AOJu0YypmrEHI9UE0WOjVUolNmiEP1wpDIGcVuCzBAkyMNy07trlyLn3
 L4gDARhhESUjto0zUNQFr6wYT5hsaxEoGtKHvarukUVb/duKCh8GUDK2FTshDsrgqsQF+cesW3g
 =
X-Gm-Gg: ASbGncs5YVF2gJoIFuDTwNsNM8Noq2cj0yJ24GdgeTF7GV3tng82ciUDgezJuWLuFD2
 WCOyUzqjzAQZLo1eEq1WPu+29xClYryAQ7oGJCz1/BAh6Yk0SZbWSkpVVCxxJMlyLyjf1SwMt2u
 kADw2a2HOKU38IahvZIpOvf5Urge4oNKM37H7grbN97qRNlr/+IKVCusTldyYhElL8twJqfgIyR
 S06ELv/ATobZJhgFoctDJqxGnTzpWxjWD5qQ0o4k9TqaNsMcuHa6sNorBb8fHRFZxZizwcohQ79
 t55kW8vi29vK6x2LbbtKiAJ3sBYk3KZzctcdqAVCP2582/4frex1KLCimLv8kxsc/Q==
X-Google-Smtp-Source: AGHT+IEJgVBKiHtNbTmUKJRCb3/kDcnd/7Zs5KedskYuDVfzG7v8PkRpoZCyZPZZg5hZFQjE6zjhZQ==
X-Received: by 2002:a05:620a:4083:b0:7c0:a431:6c63 with SMTP id
 af79cd13be357-7c39c4cd2b1mr1781723585a.28.1740989553889; 
 Mon, 03 Mar 2025 00:12:33 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:33 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 6/6] tests/util/grub-shell: Remove the work directory on
 successful run and debug is not on
Date: Mon,  3 Mar 2025 02:12:06 -0600
Message-Id: <e9fc44e07539977fbe7eacbec28a67b1f7043a41.1740988397.git.development@efficientek.com>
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

VGhpcyByZW1vdmVzIGFsb3Qgb2YgZW1wdHkgZ3J1Yi1zaGVsbCB3b3JraW5nIGRpcmVjdG9yaWVz
IGluIHRoZSBUTVBESVIKZGlyZWN0b3J5LgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQg
PHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiB8IDEg
KwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRp
bC9ncnViLXNoZWxsLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCmluZGV4IDE1YzVmNDVh
NWMzMC4uYWYzZDMxZWY0NjA5IDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4K
KysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCkBAIC03MTUsNiArNzE1LDcgQEAgdGVzdCAt
biAiJGRlYnVnIiB8fCBybSAtZiAiJHtpc29maWxlfSIKIHRlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0g
LXJmICIke3JvbV9kaXJlY3Rvcnl9IgogdGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtZiAiJHt0bXBm
aWxlfSIgIiR7Y2ZnZmlsZX0iICIke2dvdXRmaWxlfSIKIHRlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0g
LWYgIiR3b3JrX2RpcmVjdG9yeS9ydW4uc2giCit0ZXN0IC1uICIkZGVidWciIHx8IHJtZGlyICIk
d29ya19kaXJlY3RvcnkiCiAKIGV4aXQgJHJldAogCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
