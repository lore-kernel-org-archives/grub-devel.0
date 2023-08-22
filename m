Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C86FEE49AB
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 18:27:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYW5l-000784-NR; Tue, 22 Aug 2023 14:27:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5g-0006uO-E9
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:57 -0400
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5b-00045L-NF
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:55 -0400
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-4106eb44e64so21525031cf.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 11:26:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692728810;
 x=1693333610; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sXgxJNFprqwIPew3J/pkHrKSSLe0agW8yJdJofxS2Uw=;
 b=ucfK+BZKZMt1d9396i7yVwz6pZfvNIVRyDC47JFREw2LqeVOahPz9rup5ch5ebDLPF
 AUjGHZBma9nKk9ThIGF3dYHIxruwXXJ3WEzxfhouDX04wq2hYQY99CLSwykxyrawobJI
 vEX133tO9Pec/GOt/LfVLN4gxIhuvs46d+l4/PVdCJMFhQwxXC6K6Se3yddphe0s2wyB
 +jHOVrwh4Bs+9jJ4g0IPW5ojADQAFhYFSxfldDmH2xtVPBBr770DxPL5Xst5K9AS0dF/
 HvXDilPFV6lzXZ3ZQdiqffgqkI4EgyRBgbVu/JbWiCPLKwMmu4Qa/3Ot7EC1Jl1Er/3q
 1xEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692728810; x=1693333610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sXgxJNFprqwIPew3J/pkHrKSSLe0agW8yJdJofxS2Uw=;
 b=M42NvaaDSDV5Dhf1AS7Bib0Od2ZTsz5/I7wkEcyknWRkWm7G7cjk522EGFF8l8IrBN
 Rv0R3AGZ2r8RbqxS7Ik6AiIseh10VE98ePbJlE1rTvL3by427BEm0dVZEBfPp590HGTn
 lxT9wcnv4iXfpGQNEm72/wBK5L7W9vdETztIWw7rNTuMd534s9y2mhXNZET3ew4oWuoJ
 FYuz0ye6Foe1SaKDuyEGx+A4r5wuqFJxn6O/TiqQ3DXgY8tJHTsS+MMxWjcA+/Fu6z6e
 SKOxtL61CWkhMXfTfbNu8BkWqeG9Z8keY9KgyN2WH6auiCWdvLaGQdTwZeqGief77jNJ
 W4eQ==
X-Gm-Message-State: AOJu0Yx5fu8SQPRLSmIzWo3DDQYHAKz9DMpcLlr1n1xoSOnleHUDnjdp
 E0EG3sDYnlud7Td0fsxofyjBq1xK0nvwo+4R5Mw=
X-Google-Smtp-Source: AGHT+IH67olfUlyZeuqpwdEojE+U7/4VHVWeNk/+tjJ9DLiOpruYqy9nT9ohebvXzhYBXFh6nxRZWA==
X-Received: by 2002:a05:622a:14d3:b0:403:a7a0:c85f with SMTP id
 u19-20020a05622a14d300b00403a7a0c85fmr17126909qtx.26.1692728809861; 
 Tue, 22 Aug 2023 11:26:49 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cf24-20020a05622a401800b00405447ee5e8sm3212694qtb.55.2023.08.22.11.26.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Aug 2023 11:26:49 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/2] docs: Add menu to prevent older makeinfo versions from
 failing
Date: Tue, 22 Aug 2023 13:26:29 -0500
Message-Id: <de20b4cddba8d55216bc592205d0b282637fb152.1692728553.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692728553.git.development@efficientek.com>
References: <cover.1692728553.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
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

SXQgaGFzIGJlZW4gcmVwb3J0ZWQgdGhhdCBtYWtlaW5mbyB2ZXJzaW9uIDQuMTNhIGNvbXBsYWlu
cyBhbmQgcmV0dXJucwplcnJvciB3aGVuIG1lbnVzIGZvciBjaGFwdGVyIHN0cnVjdHVyaW5nIGNv
bW1hbmRzIGFyZSBub3QgcHJlc2VudC4gSXQKaXMgYWxzbyBrbm93biB0aGF0IG5ld2VyIG1ha2Vp
bmZvcywgc3VjaCBhcyB2ZXJzaW9uIDYuNywgd2lsbCBjcmVhdGUKZGVmYXVsdCBtZW51cyB3aGVu
IG5lZWRlZC4gU2luY2UgdGhlIG1lbnUgd2lsbCBiZSBjcmVhdGVkIHJlZ2FyZGxlc3MsCmV4cGxp
Y2l0bHkgY3JlYXRlIGl0IHRvIHN1cHBvcnQgb2xkZXIgbWFrZWluZm8gdmVyc2lvbnMuIFRoaXMg
YWxzbwplbmFibGVzIGJ1aWxkaW5nIHRvIGJlIHN1Y2Nlc3NmdWwgd2hlbiBhbiBvbGRlciBtYWtl
aW5mbyBpcyBpbnN0YWxsZWQKYmVjYXVzZSBpbiB0aGF0IGNhc2UgaW5mbyBmaWxlcyBhcmUgYXR0
ZW1wdGVkIHRvIGJlIGdlbmVyYXRlZCB3aXRoIHRoZQoiYWxsIiB0YXJnZXQuCgpSZXBvcnRlZC1i
eTogT2xhZiBIZXJpbmcgPG9sYWZAYWVwZmxlLmRlPgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGRvY3MvZ3J1Yi1kZXYudGV4
aSB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9kb2NzL2dydWItZGV2LnRleGkgYi9kb2NzL2dydWItZGV2LnRleGkKaW5kZXggYTY5NWIwMmYw
NmRmLi4xMjc2YzU5MzAyYWYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi1kZXYudGV4aQorKysgYi9k
b2NzL2dydWItZGV2LnRleGkKQEAgLTc4OCw2ICs3ODgsMTEgQEAgb3V0IG9mIGl0cyB3YXkgdG8g
YXZvaWQgdXNpbmcgaGFyZHdhcmUgYnJlYWtwb2ludHMgaW50ZXJuYWxseSBhbmQgdXNlcyB0aGVt
IGFzCiBicmllZmx5IGFzIHBvc3NpYmxlIHdoZW4gbmVlZGVkLCB0aHVzIGFsbG93aW5nIHRoZSB1
c2VyIHRvIGhhdmUgYSBtYXhpbWFsCiBudW1iZXIgYXQgdGhlaXIgZGlzcG9zYWwuCiAKK0BtZW51
CisqIE9WTUYgZGVidWcgbG9nOjoKKyogVXNpbmcgdGhlIGdkYmluZm8gY29tbWFuZDo6CitAZW5k
IG1lbnUKKwogQG5vZGUgT1ZNRiBkZWJ1ZyBsb2cKIEBzdWJzZWN0aW9uIE9WTUYgZGVidWcgbG9n
CiAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
