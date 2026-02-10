Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 714F7E94625
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:45:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbs1-0000wp-VH; Mon, 09 Feb 2026 19:44:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrt-0000vv-Ff
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbre-00016X-OU
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-897002b7576so3297766d6.3
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684264; x=1771289064; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=ne3yba4WeAKgGSr+WZJgELvhmJWpZ1iZa5JCpt9I38QkvGYXxT1v2lHrV2Hj/CeWKN
 DJWJ1lbDKT6sfhR+AR3SgmuWKQo5+lcxxam2+ThQLatGOjbW2z3BMVmR+MHOxi5lB8w6
 IKzlMpWqcmeszKG1odq/9lM7ogtwQVg+NUHZ9HwDlrjs4RUPeEUGXemqI+yYxQ5cjjlO
 kdGg7N6UO5FXd7YMMIuIvavK4WatAqOurM5dVD4ujRr9Fz9mreaesVftn7HhR6nu7HWi
 qu5nwX19n8GrZh4EwmplWUXFf5ltP9Q1TD6eaFrZk/h/P13LQ9iwtGbew5gYTwnyKtcA
 A8fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684264; x=1771289064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=nTwb8Cu3SwW0agG1T5SaRQxtYnHBOpOYAF7y3eCGtloD6k0sacwI30pFtswQmN0+kZ
 wlVCGy9+mXQWD+cUALZAMYoeU6cwXip+LnRhLb/YG22VkVMN9p+DtLFYa99AM5BQs2T7
 Pz02o9INmQiDSaXlA1dsE5Ieiskcu1iWpjcBLR1vythr9rQNYLC/hLxcA7jZlc0bDVIy
 Dc7Y7/xV+KaU8dmXwB4uiA0SgezHZZIRbo7svsJ5dCnZe5z+zSGhKG5h9hWrIqujg7c/
 /9XrtxcFSqmOTjDQpRJMgU1x3wohswAlESfIxIMHdr9urw/Db9dZBBwVUNqtjYYM7TXU
 PuHQ==
X-Gm-Message-State: AOJu0YxKaS3HYceH8XZ8udPBiouf/pUzqOrNUip1N0Je4rGcNoWMFw46
 eVkPqmg8yv6pC+cfZRDR/UpMBPgVv5A55tHk+mmfAkNPJVT9U7iwNo5CtmrtKw==
X-Gm-Gg: AZuq6aLPt2WWUSSHImlzfFV9kqfX1dzEBY7wC0VXtBOpYuO9zg/fTSOxtSc6GeQ1p82
 +Oh8p2x2EOrTh/C7KE6Cs7er+2LpUJVZLEqEFbLCLg/t1kF1XCx8sp1CMMam0BGrKr0oyuQLoT9
 jz/Wd490kKWb4wTm01o4JlKSVBbgZY24bwa+KTRVCW0GwnPWkeIoypK7mZUyLQdM5WzRvu40jhP
 d51E27Kkf7cMi4q+vY0IsKbhRDrr0nFibh50y/4LgML0+1c+d9xYpX3BqhHkbkwVEP5v7yVgHtO
 LZEz5lAtvv/+uDp++rocxvz2SCMyTNf341RdiEAL5XqFsUBVaOudsOgQF/Zb/lz8q0TLFZTvmM4
 Lgm4N939ddgHadvWb574Ljv1oVZKcGnDdeFUnf05FQ47hYudTtEgiaBSWU7Zc4es9Fkjp88ga6R
 O0N5HTpap7Gdchddz3dUdzHIqQ6RAbM3an+20=
X-Received: by 2002:ad4:5948:0:b0:896:8501:471 with SMTP id
 6a1803df08f44-89685010b9amr119155916d6.41.1770684264035; 
 Mon, 09 Feb 2026 16:44:24 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:23 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 6/8] Revert "INSTALL: Add note that the GNU Autoconf
 Archive may be needed"
Date: Mon,  9 Feb 2026 19:43:34 -0500
Message-ID: <a0fe6d0a8d82c021627d4e7ab234fd1504ce4faa.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

VGhpcyByZXZlcnRzIGNvbW1pdCBhOTBjY2JhYzY3N2RiNjJmYzBjMTk0MGNkYTQzODgzNzBhYzhh
MDRiLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBJTlNUQUxMIHwgMSAtCiAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4IDdhYzFjN2NjOC4uN2U1Mzk3ZjU4IDEw
MDY0NAotLS0gYS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTU2LDcgKzU2LDYgQEAgbmVlZCB0
aGUgZm9sbG93aW5nLgogKiBQeXRob24gMyAoTk9URTogcHl0aG9uIDIuNiBzaG91bGQgc3RpbGwg
d29yaywgYnV0IGl0J3Mgbm90IHRlc3RlZCkKICogQXV0b2NvbmYgMi42NCBvciBsYXRlcgogKiBB
dXRvbWFrZSAxLjE0IG9yIGxhdGVyCi0qIEdOVSBBdXRvY29uZiBBcmNoaXZlIChhdXRvY29uZi1h
cmNoaXZlIG9uIERlYmlhbikKIAogWW91ciBkaXN0cm8gbWF5IHBhY2thZ2UgY3Jvc3MtY29tcGls
aW5nIHRvb2xjaGFpbnMgc3VjaCBhcyB0aGUgZm9sbG93aW5nCiBpbmNvbXBsZXRlIGxpc3Qgb24g
RGViaWFuOiBnY2MtYWFyY2g2NC1saW51eC1nbnUsIGdjYy1hcm0tbGludXgtZ251ZWFiaWhmLAot
LSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
