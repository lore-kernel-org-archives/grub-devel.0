Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 221F1C282D1
	for <grub-devel@archiver.kernel.org>; Thu,  6 Mar 2025 06:49:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tq51w-0002Kq-Jb; Thu, 06 Mar 2025 01:48:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tq51t-0002K5-UO
 for grub-devel@gnu.org; Thu, 06 Mar 2025 01:48:26 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tq51r-0006m8-Nc
 for grub-devel@gnu.org; Thu, 06 Mar 2025 01:48:25 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-7c0e135e953so29398885a.2
 for <grub-devel@gnu.org>; Wed, 05 Mar 2025 22:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1741243701;
 x=1741848501; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=wy8LUi5fIMSkCsW0TPQKkcLW9K1cJanXeowlboH6DwY=;
 b=LRpITz1/EhZWHCF4Bq0ZrRe00DG/3mHJ0TLWU41yJAeCVKzKEXBpMi6SgP2RINo2cS
 h2WFouU+rjiuygAc7U+WhonfiMm8CyAHj9oMAxRUsY9IIZrCAzXHNWMJmo6sokLFjDIL
 7+XpipwfGqhgO7F27/K0njLEoq8B5hKWNZ/w447JlIYGFOey6jFXgy8u6DGFk9uoxGm5
 Q8xqaiq9izpemM/rT3AHJ5qsfoF142ud/E7GQdxjbMfWXLbNVf9yeF4DWlqFrG5CUXrH
 6RPZ3ciZBI3bGQ3AnY20TPgkuArDfSFxdEXJXzylJAZGy3iNd5XygKBTDJHrGcoXH/fT
 w9YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741243701; x=1741848501;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wy8LUi5fIMSkCsW0TPQKkcLW9K1cJanXeowlboH6DwY=;
 b=AU2pLsCD9Pn4yzG9L2A8fdqs7R3Rmjz/ABWHlbEMuSNwXeDU6wN4E/KgMlyBjm8yYV
 QcxhtC9GP/UFP6kolVi2LTRCKqAzdncgN5n34DzB/qLeRFczxjVYP4g2h0xyLreGRDGC
 KfljgBpT3HTtetwZf2IPs5GW7yfBBsqHeYiVuUPbRnZZ8aFLa6+26MTk+AiF+V+ok5+i
 slyNvjVzr+yKvvs8OlzvNDbzRa4Hro3wVf0l7RqdPA3/YAPJMAXcbN1e/Z38sdR8LbGU
 ZaIEUH3OE1+QXnbRiMBHgbbtoYrizLPUzFbrLQUt7RvmTXBqAaSy5PeDRNir7NBccwAp
 rjBQ==
X-Gm-Message-State: AOJu0Ywdg6gdtle24M+s5Fx31kBAvHmCVUQptkmzRPx8fmb6QykjGMke
 KM9udaWbkuyjnJSlTMEXTDoCB+ecF+4anjBD2Qfx3frX8SIdi0scaBl/ksFDAr6w1bwYi9mi1nc
 =
X-Gm-Gg: ASbGncuzay8dLLhykR5qCKogmovL2R6IwamkKtwKvM+iQQZC777Iu0p88h/QVTThBnH
 C4cjEyJCEo65jsCPqA4xnpH8UCwPrmiHRiRDKU26cr1cOLaI8Ptrw5WOF1AnA5DDTwzDmklakQh
 OtxnHTqbYtVVD6+WO1MzhjIDfDkAGMpxSrXrnMmo9mgqfZrt9UOHt7F6YvMJD2kuAlHgo0Bq+YS
 zZta7s0m+L6v+QaryRBxwqmHeocAVZC+P+MhTMgDIlXBemrJcq0qXUargognnN/+c5Q1QN6JPjf
 5htH9h5ddZbHHcPzRgU5nNY0JnqEs+8h4uPOx0r+e/J4WouVLjagITY13DfiMCDTKg==
X-Google-Smtp-Source: AGHT+IGeWjSgBaqsDqIjj1qzQVbRitSceTJ1Ghm8LJbC94D41VCk5MQUz6UhRglm6P9wczD9iE4MeA==
X-Received: by 2002:a05:620a:8908:b0:7c3:d45b:c0bc with SMTP id
 af79cd13be357-7c3d8ee1838mr1138239385a.36.1741243701387; 
 Wed, 05 Mar 2025 22:48:21 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3e5339df1sm52811785a.4.2025.03.05.22.48.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Mar 2025 22:48:20 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell: Default qemuopts to envvar
 $GRUB_QEMU_OPTS
Date: Thu,  6 Mar 2025 00:48:13 -0600
Message-Id: <20250306064813.3407223-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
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

Rml4IGEgcmVncmVzc2lvbiB3aGVyZSBxZW11b3B0cyB3YXMgbWlzdGFrZW5seSBkZWZhdWx0ZWQg
dG8gdGhlIGVtcHR5CnN0cmluZy4gVGhpcyBwcmV2ZW50cyB0aGUgc2VuZGluZyBvZiBhcmJpdHJh
cnkgUUVNVSBvcHRpb25zIHRvIHRlc3RzLAp3aGljaCBtYXkgYmUgZGVzaXJhYmxlIGZvciBvdmVy
cmlkaW5nIHRoZSBtYWNoaW5lIHR5cGUuIFRoZXJlIHdhcyBhCmNvbmNlcm4gdGhhdCBhbGxvd2lu
ZyB0aGUgdGVzdGVyIHRvIGFjY2VwdCBhcmJpdHJhcnkgb3B0aW9ucyB3b3VsZCBhZGQKaGVhZGFj
aGVzIGZvciBhbm90aGVyIGRldmVvcGVyIHRyeWluZyB0byBkaWFnbm9zZSB3aHkgYSB0ZXN0IGZh
aWxlZCBvbgp0aGUgdGVzdGVycyBtYWNoaW5lIGJlY2F1c2UgaGUgY291bGQgbm90IGJlIHN1cmUg
aWYgYW55IGFkZGl0aW9uYWwKb3B0aW9ucyB3ZXJlIHBhc3NlZCB0byBtYWtlIHRoZSB0ZXN0IGZh
aWwuIEhvd2V2ZXIsIGFsbCB0aGUgb3B0aW9ucyBhcmUKcmVjb3JkZWQgaW4gdGhlIHJ1bi5zaCBn
ZW5lcmF0ZWQgc2NyaXB0LCBzbyB0aGlzIGNvbmNlcm4gaXMgdW53YXJyYW50ZWQuCgpGaXhlczog
NmQ3MjljZWQ3MCAodGVzdHMvdXRpbC9ncnViLXNoZWxsOiBBZGQgJEdSVUJfUUVNVV9PUFRTIHRv
IHJ1bi5zaCB0byBlYXNpbHkgc2VlIHVub2ZmaWNpYWwgUUVNVSBhcmd1bWVudHMpClNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQog
dGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxs
LmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCmluZGV4IDQ4NjdiNjc4Njg5NS4uMjI4OTM5
YTM0ZDE2IDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KKysrIGIvdGVzdHMv
dXRpbC9ncnViLXNoZWxsLmluCkBAIC03NCw3ICs3NCw3IEBAIGV4ZWNfc2hvd19lcnJvciAoKSB7
CiB3b3JrX2RpcmVjdG9yeT0ke1dPUktESVI6LWBta3RlbXAgLWQgIiR7VE1QRElSOi0vdG1wfS9n
cnViLXNoZWxsLlhYWFhYWFhYWFgiYH0gfHwgZXhpdCAxCiAKIC4gIiR7YnVpbGRkaXJ9L2dydWIt
Y29yZS9tb2RpbmZvLnNoIgotcWVtdW9wdHM9CitxZW11b3B0cz0ke0dSVUJfUUVNVV9PUFRTfQog
ZW11b3B0cz0KIHNlcmlhbF9wb3J0PWNvbTAKIHNlcmlhbF9udWxsPQotLSAKMi4zNC4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
