Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49918C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0uj-0006W8-ER; Mon, 03 Mar 2025 03:12:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0ub-0006Kn-K2
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:29 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uZ-0006P3-NZ
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:29 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7c3bf231660so58167385a.0
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989546;
 x=1741594346; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tRAIj4Q23UWEk3LtT5vjr0jUqh0v/xvvcl6hrQFaQfs=;
 b=ACeZNChmVBA6QUm9Fi64uCjbqLKouZB//EHGMIZ3HseJHsoDjL3yz0y3NzLALkNxk3
 +okdnYAtFuINvkzArLWQTj3dfV1+KqTcTk8v47Pcei6GPiH7+YENW3XQCHE+0JW5nthf
 11arCJb008rtYHZbd8pQljL76WPQ3EYiUveJM/JS/FaSFjveiAt5sqksAorBEb1gF8rE
 MkyvYG/ybvf9gvY67KJDFTQfF4LbKG/sZX8sQFRwrCceWAjMwy3YZAbKzWSOfl4V8a6w
 2zRvRih9WGFg5NeuH2BJ4SreauRB68yN1mniaLsMHGVZETUfOLBUDKuOBwH8HwvhS4Wu
 j6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989546; x=1741594346;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tRAIj4Q23UWEk3LtT5vjr0jUqh0v/xvvcl6hrQFaQfs=;
 b=pEMOH0VVYiQfmKTgsEjJWRk3RSm213M724kxRLweBwEDaZBlJ+UE8CghnRy++/jrOH
 ii7kVcZ0pIe2scRl6MIWqRuvKWdohcdwTPungKcOQYGxlOPVEtMjD8RRVYFfwoSLMsuO
 HcDdhqKP7vLZXePfzsXqGPX2dzu9Hm5UMwDBX2+/HaQlt3+8U+55Kyajb20k8QTkXsdD
 FRf3E+sQjVozEJmrfgspwNlA6B9Buf5AYU8w6Z7iPhsDLGgKQFD9nuNAgteNc3ZsqGw9
 n2QvGEJJF3YNMeTZz8i1jsy88N35YslCuMMDqJ2cyUkVlTm166GexcMDPkz2BZ45w/H1
 gYTw==
X-Gm-Message-State: AOJu0YzI03om8/NcQKUfWkE/DflHazN287Ih4FEdjRECgOR4B6PYRgzd
 HmtI48xkqC+upoS3pMkugKFAE6TQafWeYPaLBdPoo7Rn1nQ2TzmQ4inDqySKqfERKLBuDgKOtkk
 =
X-Gm-Gg: ASbGncuhx83WN9MTpY0zMP50i1dDvw0FT6n5mIxisA7tekSB4827IoY7X7CITVWtEhU
 NmBzSETBbXQP1gLfYmTl/lqBvB6XbqQfem0URFNQpgNzLSHyZdK/K3Ef8aNnv/117P9rc2bxnfl
 B+yPm6ph0u5WAq5ysaPK/3kDHw/DcLE3shKiSTYbOhRc4FPye+3PjVHW9Pj1oRDcc+EvEfkaIzN
 BDst45sMkBHcjhVyDknOOoo1WF+hvO6bUZJ67hNMCSHwLkfGiFZJsnrpuywQvlmIM0pZjD2/NBh
 i0T66NLvyHNImiCh3voVTi4XOBm+74l3cYcIKHVTjfU1AGWNwexct7QOGK3/KG8b9Q==
X-Google-Smtp-Source: AGHT+IHg5GW/VVe+Tb7Ok7SHmDcZNok8g7EoPqEBERg1jlLbIZHWEh7sirLoGRnGjHA4yUS13lba7w==
X-Received: by 2002:a05:620a:450f:b0:7c0:c7c3:b877 with SMTP id
 af79cd13be357-7c39c66394fmr1892909185a.40.1740989546206; 
 Mon, 03 Mar 2025 00:12:26 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:25 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/6] tests/util/grub-shell-luks-tester: Add missing line to
 create RET variable in cleanup
Date: Mon,  3 Mar 2025 02:12:01 -0600
Message-Id: <e686c1848ab1dd0067da6b5123bc32050d294df9.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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

U2V0IHRoZSBSRVQgdmFyaWFibGUgdG8gdGhlIGV4aXQgc3RhdHVzIG9mIHRoZSBzY3JpcHQsIGFz
IHdhcyBhc3N1bWVkIGluIHRoZQpjbGVhbnVwKCkgZnVuY3Rpb24uCgpSZXBvcnRlZC1ieTogVGhv
bWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1z
aGVsbC1sdWtzLXRlc3Rlci5pbiB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluIGIvdGVz
dHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCmluZGV4IGIyYThhOTFiNDFmMi4uODU1
YWQzOWMxOWMzIDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIu
aW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCkBAIC0xNDMsNiAr
MTQzLDcgQEAgZmkKIAogIyBNYWtlIHN1cmUgdGhhdCB0aGUgZG0tY3J5cHRvIGRldmljZSBpcyBz
aHV0ZG93bgogY2xlYW51cCgpIHsKKyAgICBSRVQ9JD8KICAgICBpZiBbIC1lICIkbHVrc2RldiIg
XTsgdGhlbgogICAgICAgICBjcnlwdHNldHVwIGNsb3NlICIkbHVrc2RldiIKICAgICBmaQotLSAK
Mi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
