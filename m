Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1328AC27C7B
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:14:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHPgF-000362-8k; Wed, 12 Jun 2024 11:14:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPgD-00035Q-4M
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:14:29 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPgB-0000IH-DR
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:14:28 -0400
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 0CEF73F197
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718205265;
 bh=yOoUQ2LwTXa5Rjz0BoOgjcHg8rHOEcbtnWDgcIn4tiI=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=EVaqt7W15BEBwqiSYmA0mhzWAUhYoAWteMoZjGU9oNmftj05wTnw2u5lTv0Jv0EPE
 EyHnlzrhmZtxjqjiCp6YWE5V3cwIQyfhjJCp4pc3+4+HtfRUKGxHsgeW4NIzVemEpr
 wb68zly7yX6mG2hEMbENfa0GDS7AEyuvBniN4f+kBsNu/o6rz4zMC3Km0VBFXq72e8
 1HK/L52BcRTnUVnnL1QtrHHlBESgNytHGgJG0DuVlgD/STG5rAFnIy641/9pQv/l91
 7RB79nvi1KFmGuwzr3sWn3uiDYbRoRzEsVIumKBHSk+xC/9JicPLB3HtyrQ5tkcTGM
 jDkwDDqRNNKiA==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2ebea49680fso22216031fa.0
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:14:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718205264; x=1718810064;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yOoUQ2LwTXa5Rjz0BoOgjcHg8rHOEcbtnWDgcIn4tiI=;
 b=hXEQR6JJjXmDnP/0QHOmbdzfLTmRQO4KKPAvkZdnNDNZHA1QpdKJ49CBKbPZSivoxq
 XJFEE9o+a8u+PLSxxt7Y0iO0tgJgFmD4/72ZDemZriGHVqMpW8GAZDMAw2I4c9UuNexG
 DbLuNNCIO+oTwvvtmloyt5l+3BBlMNLAIDPlHws1Uy43atZ1+8k+OC7nLVld+cCZRNd9
 pyCm8zir14DlM6krIWJc+QDXV8C5iZzywF2JUEcFRENoLLAOsapiB7w/1hnIKVKCmGW0
 KzaU+h4NdnCt3xoxGGqjgTdtCk76T0NMjkPdFsMgMu+8bLqJTZftQWECdjXnp6N6Rqd+
 zqfg==
X-Gm-Message-State: AOJu0YwrdunxW4XfUgM0ts2IhUF4UyR7Dn/vnCtAhe644VsWzQyD4aLG
 iNjUjG1NA8cXTBRdLfK4KqtsN/uA1i/Wi3Vk/jvrncRnK6/v25N+zN6z51WXd1LrcP7xRg7Qcs7
 HzO2kZKy89oXgGGl+08yNslxV2HXDfd4XaoX2S8sVJydLYA5oIYs8/gleSNbOgBuxdOdlBAqu
X-Received: by 2002:a2e:b6ce:0:b0:2eb:daae:65dc with SMTP id
 38308e7fff4ca-2ebfc99f5eemr18611441fa.48.1718205264405; 
 Wed, 12 Jun 2024 08:14:24 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGu5XtJRLIirv+VFH3IkEzxBHn8KyUqVk6kMmBaF3vKegcUK125OFY0o+8TGKNdut35OE+SGg==
X-Received: by 2002:a2e:b6ce:0:b0:2eb:daae:65dc with SMTP id
 38308e7fff4ca-2ebfc99f5eemr18611301fa.48.1718205264008; 
 Wed, 12 Jun 2024 08:14:24 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-422874de607sm30217345e9.34.2024.06.12.08.14.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:14:23 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 3/3] kern/efi/mm: Detect calls to grub_efi_drop_alloc() with
 wrong page counts
Date: Wed, 12 Jun 2024 16:14:21 +0100
Message-Id: <20240612151421.1899178-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

U2lsZW50bHkga2VlcGluZyBlbnRyaWVzIGluIHRoZSBsaXN0IGlmIHRoZSBhZGRyZXNzIG1hdGNo
ZXMsIGJ1dCB0aGUKcGFnZSBjb3VudCBkb2Vzbid0IGlzIGEgYmFkIGlkZWEsIGFuZCBjYW4gbGVh
ZCB0byBkb3VibGUgZnJlZXMuCgpncnViX2VmaV9mcmVlX3BhZ2VzKCkgaGF2ZSBhbHJlYWR5IGZy
ZWVkIHBhcnRzIG9mIHRoaXMgYmxvY2sgYnkgdGhpcwpwb2ludCwgYW5kIHRodXMga2VlcGluZyB0
aGUgd2hvbGUgYmxvY2sgaW4gdGhlIGxpc3QgYW5kIGZyZWVpbmcgaXQgYWdhaW4KYXQgZXhpdCBj
YW4gbGVhZCB0byBkb3VibGUgZnJlZXMuCgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRl
Lmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgfCA2ICsr
KystLQogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9t
bS5jCmluZGV4IDY2MTMxOTE5NC4uZDQ1ZDBlMmFjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vy
bi9lZmkvbW0uYworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwpAQCAtOTUsOCArOTUsMTAg
QEAgZ3J1Yl9lZmlfZHJvcF9hbGxvYyAoZ3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190IGFkZHJl
c3MsCiAKICAgZm9yIChlYXAgPSBOVUxMLCBlYSA9IGVmaV9hbGxvY2F0ZWRfbWVtb3J5OyBlYTsg
ZWFwID0gZWEsIGVhID0gZWEtPm5leHQpCiAgICAgewotICAgICAgaWYgKGVhLT5hZGRyZXNzICE9
IGFkZHJlc3MgfHwgZWEtPnBhZ2VzICE9IHBhZ2VzKQotICAgICAgICAgY29udGludWU7CisgICAg
ICBpZiAoZWEtPmFkZHJlc3MgIT0gYWRkcmVzcykKKwljb250aW51ZTsKKyAgICAgIGlmIChlYS0+
cGFnZXMgIT0gcGFnZXMpCisJZ3J1Yl9mYXRhbCAoImdydWJfZWZpX2Ryb3BfYWxsb2MoKSBjYWxs
ZWQgd2l0aCB3cm9uZyBwYWdlIGNvdW50Iik7CiAKICAgICAgIC8qIFJlbW92ZSB0aGUgY3VycmVu
dCBlbnRyeSBmcm9tIHRoZSBsaXN0LiAqLwogICAgICAgaWYgKGVhcCkKLS0gCjIuMzkuMgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
