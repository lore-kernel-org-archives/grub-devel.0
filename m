Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29B4EC021B8
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 07:51:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toHcw-0002r9-QG; Sat, 01 Mar 2025 02:51:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHcs-0002qQ-7R
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:10 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toHcq-00073S-Ib
 for grub-devel@gnu.org; Sat, 01 Mar 2025 02:51:09 -0500
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-472003f8c47so26299631cf.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 23:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740815467;
 x=1741420267; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0UN3J3faFg4iZ1lScPqWlQSf3KqDC+if8oQWHE+2eYk=;
 b=eA/kFfM1XsWU7gFwXC8iNYy+ceKQLFBjHNDwH4HzJ0GSSUySg1OxAxIJK6CpLqPo5y
 Q36t7wWuRnYVfU2nrD4bNnKTkU2/U96YPBoB2YueyHMthNwwwNMUrnbo7hdZEbl23wEs
 yIOk2x3vaPcxfVPXxh64sh3NSK/48cYcfNbTVnPZ1/kDYkd2zgqj9K4nIc1JYBteGTAz
 1IA8f/ZBfn0bMgKmlWhWFIu3usLxDEhS2uYeCbqcwxBRlG193Qn54JInUmotCN9J7FWJ
 KvBib9D2oRmQls13y82aZvMjwNiOCamGA2qMAwsKK1qz8Gj5NW87tkmtP+NregkZQ9nl
 cH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740815467; x=1741420267;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0UN3J3faFg4iZ1lScPqWlQSf3KqDC+if8oQWHE+2eYk=;
 b=mMIUU5exIo+/fNSS+WC+Nl+GsLAdHkxS/n+W9KKye4AIBC/JZ4X6VPTN2K5XkGCKRI
 +x2XGngI2RzKidV/NFcQ9rd8rFvfF8AFv79jp2Iqk4ZxSMSJnC7SQRHd13ihe1I5nGA6
 MgwqtJFBln4ZvKeeLt7GQqhlp4BaiUsFTUzOAFDTTWI4BDCl0CEyuMRct6XJKG3LVoEh
 y7viD7oNjAfZ6nk+VlcwsaxWf3IvAVgZZgpf9bAu6FjsSj2HXuYOnogb0TCjtvUW0MQ0
 Y7vvjXPHt2wYT3pn9UNw0qNsancKpUBTwgYW/5xqL6/bHBFPz7JDtR946ImyYCjCuRrF
 vNFg==
X-Gm-Message-State: AOJu0YzhY7wldbBRk/U12nQosRgo9dtA3bzXGMaRtX+pDWl2hYk4fszy
 lFthHV4s8DasC/tyeutgJjTbyWP4kBguS9JZAKKJcRdbs0urz62JJ9TMvefEVlrSGTSl4oDT3Zk
 =
X-Gm-Gg: ASbGncts4xcXH0lI/thVTA99icqrBuFrQqs5wVuNIFLEUOL569fai9ymCuXg0Fp6wGn
 HJ/lYmo+nySMmalDVR7D1ftycsQplHSz5aFCX9rYY0jHdPZiM9WBy5jxbhFvTBzmQHVIUWvKvWU
 F5uIsBGmpkR3MapBJfLCB/8J9gRaUI552oj4pceDswmg7rbTKW+SZYax39kr2pgeS6HYwNP8XUA
 JvE7I4ELsW/6WtkDzN6wHKgbGAHWKSjbi1P1uiBe3nQXUtAL5ZXrJkk/o6+9NwhLmLBdktRus/C
 wRSBnr/NW0stFRjD+2vuZVnIllySbs7eqw+dX5iDJ61DBoYb5w9qKdmW8MGHje6cPA==
X-Google-Smtp-Source: AGHT+IHDN+HznPncrlEr4QWOfYu1vdYtlQ6hxe3jCfB8ycW6JT3dnAF902pobmUliGtwy7TfId3vpQ==
X-Received: by 2002:a05:622a:6103:b0:474:bc32:41e7 with SMTP id
 d75a77b69052e-474bc324255mr77545101cf.1.1740815466684; 
 Fri, 28 Feb 2025 23:51:06 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-47472409a9fsm33666181cf.56.2025.02.28.23.51.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 23:51:05 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 1/6] commands/ls: Return proper GRUB_ERR_* for functions
 returning type grub_err_t
Date: Sat,  1 Mar 2025 01:50:19 -0600
Message-Id: <b89e1b3736940d1a9af59bbc188d0660a4d4e43d.1740814921.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740814921.git.development@efficientek.com>
References: <cover.1740814921.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
