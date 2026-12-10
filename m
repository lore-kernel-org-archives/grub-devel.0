Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB88606A32F
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgjFBd95
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1o-0007Bc-Jz; Thu, 10 Dec 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm8-0004n1-QL
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:16 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm7-0002VF-9U
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:16 -0500
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-8644ba86a4bso77419a34.3
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892314; cv=none;
 d=google.com; s=arc-20260327;
 b=eKCYOoDUFoZVT4XWLQrzzNvIGKn6AmELXBmGZcmEaYK01BIubQkWp1zs/MvqFta2jO
 p40eTrUfyfIA4QcdJZ6E5Satol9UEWoJ2V7LRAmo3yTnYXOeVif3meK/6qz0bT7pGoW1
 rgoi+CqZbOi9s2xcL42adgZgq5/i9ebuyhUJiQXZwxqB03VvYgXD380TIZHeZT2cZOhu
 k0g0g8TjminJy2mMZCIUIcu63UnwrrnWzN/ZeO8YRKe+iAnxdwRYLrcbPPARzzpv8JLG
 STDemH68ELphyJjEtFM8Kb5ox4vPw7pohPL9DbmQi6ms7JFpVcWoCoMfqq6qGC2GzjD7
 G7pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=pymlYAdTzQfMFZY3sZhUzC85rgWzr/dgoZzL5vDsJOU=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=PWil/bFzv5DBC5D2577L0DNvQrTClP5IQeg5SDSG29XtCxdJtsBlPFGMF8Q8Byz/2y
 5YzHLxLHrZWtkMDvbZOaQO99m6829KF/ItJ5Ssbs/OcS0RaqJXDuVpTndCarpuITFK8i
 XwBB0vtY8Eftzy2XOHDmstaJQb+ZJKpARcjupcM9POAzaf/HDhKAmHUtexzGghq+VBmn
 ppmFmJomQT9OT7y27iXcP7RLW1PPGCRaW6o/vsLu1e708IW/n3Y4TP9tqIJwsCD78Bat
 RWUxZE7+doW+abuZZDUSE/btjJoKFbRnGKrBAXMJjaGSixeVosp0Fpab1+ANKR8JeXWy
 9Tjw==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892314; x=1797497114; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pymlYAdTzQfMFZY3sZhUzC85rgWzr/dgoZzL5vDsJOU=;
 b=rgjFBd95JLFRDO5nUNW4M3xJTIUYORPYBsux9n+ycob36/gNs6uwNTGwXFRDc52CvQ
 LNKglUaOa+/7LF7/uoFzQYPmvCRI9bq/Ty/TN0WvFzc5+0Zk+tZnFOFz/NnhHEfhB7Mn
 eSiGdSrM9Y4k3fYW/mJ+lJbVrSrkamr7wkaBuRFl1zwCl7kd+u6LxUG+KFoO7jPikSfQ
 4K6dwHzJRsCghY+Qb1DwBrFwqm/jvU5NWG4Ewu8++Uz36qTfOTw6Vg1v1Z/kjGtMi7ZA
 VjLvWKJEeEHcR+n9QmJYQU3Le79iZCHdQ3PuEZXzu6PsaTqqx2HR/WTZs8kTDHJdIi/9
 gWzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892314; x=1797497114;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pymlYAdTzQfMFZY3sZhUzC85rgWzr/dgoZzL5vDsJOU=;
 b=afm+N/Zjq3giGUxOhAd/CZmeqJLroSu2JgaJUnrr2rDDcieuPaUXJ6VUXtuUdMrDRL
 2MC0brwoueWaf5C3tdXI/x9ROGTp9BXJZhe481NeeaWLZcPtdpkYgu46yTvqGwnP1dLy
 7/TFolVIojKmMPt4iROGzeVROadA/b2hjGhB03Cc0YZjGMElwM6LQVE+LHEeHnCzBBOu
 5+USLK+VdQODr3HoiW+lNLMuI3gzXhqZPRxkc5tv9pz9jCdpa4SXI9YmVrhluD8HSxgQ
 LUUsIK6MYqwCcMcGAkeK7Vll4WJ3PmyYI9uOC3lTyhVqOPDCFjSHt4Hmq3yG+6QiISFP
 La6g==
X-Gm-Message-State: APuU4Z9tLl2EKpvY5Rj/DCx60k2w0GYKmzsN9lfEyOnPgLebpeuday+6
 wb+xI10SkDoZ+pjCWvHTVckIeW2DPej4WnkvEhZ8ymSfj4oRbSn8ucpo52+XhL1iJf2up+H2qYu
 LJJLSuykbC1u3nfsKbKeoTLcaJ5qh2FRqJsVg
X-Gm-Gg: AZFdTZdikHFA1BeUdpCSVdeBuUXT6LvLUphG777ppGKCSPyuHtBaCH46PjDoIRfmqCr
 50Et93sl8RFxuMXJLdzj5DAo67wbnnROZjPREXBvQyvGMNhbOimrybR2DC1gppEd0wpbJnnBfyl
 9MXTemINVwUvVEzrTGjjkFJEZPLI05MgPWKwThTgaHDXzAHi4YoE+cu/7ctVSz9hmXMi0KLjeiT
 DwN8uBT6yYzvBXSf8UOKQgfd2Mwp83dVGOrIog4gsA7krAJci5wGCXC9HPitYRdF8Ks+dsPG3Cm
 6GVsxXaBiFQzZsYQMHAPGDGBwhxI4R+7VNhxGu+DsIVqgAXSuTfEwJoYmw4px9U1Xu0yWyvWuz6
 r0E1qjdz9XaaZ/tHLykh9Bt2dJ2GhGm4alw==
X-Received: by 2002:a9d:6511:0:b0:862:7464:69db with SMTP id
 46e09a7af769-8643c442cc4mr5425052a34.2.1796892314233; Thu, 10 Dec 2026
 00:45:14 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:12 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:12 -0800
X-Gm-Features: Aa3M54pQxyYN9YDdPNCLvT9Y2U7TNQfsXJwP55cLi3DEofb1wdOW_HA7IJY-Ujc
Message-ID: <CAPbPpgNeLdyT-yAuWOcMYzwnZj1WKRN1kjHoTYFAhKd2EfFQRw@mail.gmail.com>
Subject: [PATCH 3/7] fs/bfs: Fix off-by-one in double-indirect extent bounds
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:41 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gcmVhZF9iZnNfZmlsZSgpLCBsMW4gPiBubDFfZW50cmllcyBhbmQgbDJuID4gbmwyX2VudHJp
ZXMgYWxsb3dlZCBhbgppbmRleCBlcXVhbCB0byB0aGUgZW50cnkgY291bnQgKGluY2x1ZGluZyBp
bmRleCAwIHdoZW4gdGhlIGNvdW50IGlzCjApLCByZWFkaW5nIG9uZSBleHRlbnQgcGFzdCB0aGUg
YWxsb2NhdGVkIGwxX2VudHJpZXMgb3IgbDJfZW50cmllcwphcnJheS4KCkNoYW5nZSBib3RoIGJv
dW5kcyBjaGVja3MgZnJvbSA+IHRvID49LgoKQXNzaXN0ZWQtYnk6IE11c2UgQUksIEdvb2dsZSBB
bnRpZ3Jhdml0eQpTaWduZWQtb2ZmLWJ5OiBBbnlhc2ggUHJhc2FkIDxhbnlhc2hwcmFzYWQud29y
a0BnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2Jmcy5jIHwgNCArKy0tCiAxIGZpbGUgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9mcy9iZnMuYyBiL2dydWItY29yZS9mcy9iZnMuYwppbmRleCA5M2ZiMmY4Li4wMTM1MmU1
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYmZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2Jmcy5j
CkBAIC0zNjMsNyArMzYzLDcgQEAgcmVhZF9iZnNfZmlsZSAoZ3J1Yl9kaXNrX3QgZGlzaywKIAkg
IChkb3VibGVfaW5kaXJlY3Rfb2Zmc2V0ID4+CiAJICAgKDIgKiBncnViX2Jmc190b19jcHUzMiAo
c2ItPmxvZzJfYnNpemUpIC0gTE9HX0VYVEVOVF9TSVpFICsKIAkgICAgMiAqIERPVUJMRV9JTkRJ
UkVDVF9TSElGVCkpOwotCWlmIChsMW4gPiBubDFfZW50cmllcykKKwlpZiAobDFuID49IG5sMV9l
bnRyaWVzKQogCSAgewogCSAgICBncnViX2ZyZWUgKGwxX2VudHJpZXMpOwogCSAgICBncnViX2Zy
ZWUgKGwyX2VudHJpZXMpOwpAQCAtMzkxLDcgKzM5MSw3IEBAIHJlYWRfYmZzX2ZpbGUgKGdydWJf
ZGlza190IGRpc2ssCiAJICAgICAgfQogCSAgICBsYXN0X2wxbiA9IGwxbjsKIAkgIH0KLQlpZiAo
bDJuID4gbmwyX2VudHJpZXMpCisJaWYgKGwybiA+PSBubDJfZW50cmllcykKIAkgIHsKIAkgICAg
Z3J1Yl9mcmVlIChsMV9lbnRyaWVzKTsKIAkgICAgZ3J1Yl9mcmVlIChsMl9lbnRyaWVzKTsKLS0g
CjIuNTYuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
