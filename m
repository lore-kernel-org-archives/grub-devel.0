Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA574C282D0
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 05:17:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tobgI-0001Iq-NZ; Sun, 02 Mar 2025 00:16:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgH-0001Ie-PY
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:01 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tobgG-00020Y-Ag
 for grub-devel@gnu.org; Sun, 02 Mar 2025 00:16:01 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-7c09a30e14dso563441285a.0
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 21:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740892558;
 x=1741497358; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0UN3J3faFg4iZ1lScPqWlQSf3KqDC+if8oQWHE+2eYk=;
 b=ursdpeKFc+VBZs/Iw9em9u2RJiGwyjM29Xnhn9cxu4+BP0/Kjnl3CgvIi0T2a6h+rU
 ed1w1OM42mPfU1U2uBKp4nhv/Z9cV8Qu5+JQIY96AgFdSg9JAWJraekPFhNg8d0jy4tQ
 q66QB+peW76vbquVtZLPxFE3waKvAdMpHM0vGxnSkS3vw3KAPaCgAMkBRsfM97ofDChu
 E2Efi1PqFm4bK8bt0lofkorF2v1ibFaptozFyl+NHaW1ek39egd5sziEKLlPulmCVFUc
 zALhihT/eomFQcrAO99Fe/0AhNGiomTlTNR92n9PBfQEznF/quVERYXD5vsn32uTGAtv
 3RlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740892558; x=1741497358;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0UN3J3faFg4iZ1lScPqWlQSf3KqDC+if8oQWHE+2eYk=;
 b=kLlH7iZdzBUXbibN/yRxMXBmWmE/3sSdgmPj5ajVC9k4eUSCK0AppUK3/sPgAZgkP7
 Iq/PSvPq7leRoiBVF8G10PI5ws7Hbx/1nKFL5JQaPL63T1pAjUegYdZP5SI/aHC2ii6E
 v+1FWMmf0XoyXVOHuhJ5UacvqL8BkNTMDUIcKFpLGgC+8OGIE++smzZAg4kTVpjcc/Tf
 JmQM8OZoZPkr26v6oqjnrF918+TG7pD6WjIP+jUUbyq1q61t0Q2XGQVMMAofOoHFkD6e
 0mmHIuidCIlJhf0Rd5rcLxfV/1cTEaXpAllT5UyYh4dcr50CsOauS5Rx+6bulAua6i1S
 /nPA==
X-Gm-Message-State: AOJu0Ywa9OWFahNSVPp94scnf0otJE2WXP8Z/9d1RrJ1PIu6swFZAD34
 gxaR3luiKW6NCP7uWUZJbT+ytshnGd6YAYPgp2A6d5Mt+y/7lRsaKlYncAS+lXJ3gAK3widkB7k
 =
X-Gm-Gg: ASbGncuhVD0RdcL9yA5DL93WyH6WkRzN2zYBAGXR5bv59hxP6vNWtB9/Q3Pg7Yy958S
 2RxHkzQyp6FCL1YKs2LbJ4+dAGTD4np5rr+H19kFFWz0bnRw6a0CBFJ3eu5f7vl+KxLg2hd8fht
 WhjmdoxPjd55Sj92Nk1EIkHRJ85X2t/nhRlsqXixb0WY6r5SlTT9UVX/wIX1r1VA9AD/+10ameE
 GZl1a43FU20x8R1Yjain9gQC898afoOBwJr94O+7VTN0liYnWfNkM11o4/5CBg5ZcyXUcTN/zM3
 KTwlYz8CC7N2lCIvXieTWz4UxGJylWxD1MuE8vB5y3JJAJ1FSM5ZXjLdCBoszoiN/g==
X-Google-Smtp-Source: AGHT+IGRD6GZP7E4AcOskwOM0ep1Oi0T1IKx1XXIkqr8kTPlFE6iFOxrx2jjQuK/ja/6Z09nXAElhg==
X-Received: by 2002:a05:620a:2945:b0:7c0:b93d:69a6 with SMTP id
 af79cd13be357-7c39c499da4mr1273924485a.9.1740892558371; 
 Sat, 01 Mar 2025 21:15:58 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c395c5376bsm405813085a.37.2025.03.01.21.15.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 21:15:57 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 1/6] commands/ls: Return proper GRUB_ERR_* for functions
 returning type grub_err_t
Date: Sat,  1 Mar 2025 23:15:32 -0600
Message-Id: <f8081dbd262d5ecc5d05de946baef8f17475d68a.1740892196.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740892196.git.development@efficientek.com>
References: <cover.1740892196.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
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

QWxzbywgcmVtb3ZlIHVudXNlZCBjb2RlLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4g
PGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMu
YyB8IDUgKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29t
bWFuZHMvbHMuYwppbmRleCBmNjYwOTQ2YTI0ZTQuLjY1YjE3NzY4YjYwNSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAg
LTI1MCw3ICsyNTAsNiBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBs
b25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCSAgaWYgKGN0eC5kaXJuYW1lID09IE5VTEwp
CiAJICAgIGdvdG8gZmFpbDsKIAotCSAgYWxsID0gMTsKIAkgIGdydWJfbWVtc2V0ICgmaW5mbywg
MCwgc2l6ZW9mIChpbmZvKSk7CiAJICBpZiAobG9uZ2xpc3QpCiAJICAgIHByaW50X2ZpbGVzX2xv
bmcgKHAsICZpbmZvLCAmY3R4KTsKQEAgLTI3Miw3ICsyNzEsNyBAQCBncnViX2xzX2xpc3RfZmls
ZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCiAg
IGdydWJfZnJlZSAoZGV2aWNlX25hbWUpOwogCi0gIHJldHVybiAwOworICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKQEAgLTI4OCw3ICsyODcsNyBAQCBncnVi
X2NtZF9scyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJn
cykKICAgICAgIGdydWJfbHNfbGlzdF9maWxlcyAoYXJnc1tpXSwgc3RhdGVbMF0uc2V0LCBzdGF0
ZVsyXS5zZXQsCiAJCQkgIHN0YXRlWzFdLnNldCk7CiAKLSAgcmV0dXJuIDA7CisgIHJldHVybiBH
UlVCX0VSUl9OT05FOwogfQogCiBzdGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQ7Ci0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
