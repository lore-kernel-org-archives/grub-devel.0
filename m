Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0572EC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:40:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWDq-0004IW-PZ; Sun, 10 Dec 2023 21:40:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWDj-0004F9-Mi
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:40:36 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWDi-0005zC-5g
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:40:35 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-28648be0811so2779689a91.0
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262432; x=1702867232; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=68PgI1efULxwZGWh/efUZh6Nuo+ZIEpseiJN32dqPM8=;
 b=GbqaGT0cYYpG9c/LCkpMusADY30fqHm1lFBKMD3bUmumw6f70Eru8dV/3pbaUyt5oB
 x39d+cdlGDg5oTz8eU7Ahnqr6fgcoDpWF9SzesBgzRFsldudyxHIehZ6hiFqd52VNfD9
 ciYeIti5g8KVKDfQNyZhIHl1cMugU9gIen23AliiedFNpuhhX9RvmdEXCxnNFyH4JFuJ
 CzhrfokespuK3YeUIkKAKDoM44rXXkja/neiD6O6bqjytxGvt7YZeaLleBAzogRM5xzJ
 8tsEjFizLZSuBx0YnYZVHlEukEyU8hSBeCFrL6BIVmVDFgzDgWKFefIqlTgPoOc7326h
 VK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262432; x=1702867232;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=68PgI1efULxwZGWh/efUZh6Nuo+ZIEpseiJN32dqPM8=;
 b=NkxAlGvmlSxca75dDm/ko+//UUfCQY7ijet2Alouj0KvvioExfDW2ZKhb8OnQNp4Vw
 fLOPeDIkWctlChrx+kf+rOvjmZcpMYvfb/anCC7Le2++dUi2Veuz6Rq5fT3OIYZMSNmC
 HnBCkJnT7prcPQytz9pjD4PNLUKblAANmMW179Ak3OmSblZBYkb2wDfOUo4JoofBh6ny
 UVv3jyhRAsVWelMu/31Xq2OHGHLt4NGV7WgTMo3rbZVYwFZ9fq0fHAMoMPcB9xdEp91t
 xfXWFuxYJIQrWzojuoMAOemVWGAax9TTFjH4vYw0EX1hrJfyL4fbxWaAYhNMrpaSeAYU
 UVCg==
X-Gm-Message-State: AOJu0YzwbTBzbA67+1ja/LfV41wk3AgHlxEo4pcIMDzYTYWEcnO23/Aq
 bioCi3+CpZq/MMfyvvS0Ezp5wYLt8JqALWM+sLb6rmvm6NVPyA==
X-Google-Smtp-Source: AGHT+IGJkIzT8Fjc6hxnFCuXjsucnjOxAcM/jg3pNob+ldyG2YNoLIrfUg27mxf1avB9qat1/dN08WpxV9Fg3WGd4Aw=
X-Received: by 2002:a17:90a:ce14:b0:286:6f15:4bec with SMTP id
 f20-20020a17090ace1400b002866f154becmr1601528pju.54.1702262432122; Sun, 10
 Dec 2023 18:40:32 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:40:19 +0100
Message-ID: <CAEaD8JMH+tt7NUsimEwH2wOqrPe0etaBWPQU085PhDoP9eA8Ww@mail.gmail.com>
Subject: [PATCH 05/14] bootstrap: Don't check gettext version
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000094e82e060c32dbad"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000094e82e060c32dbad
Content-Type: text/plain; charset="UTF-8"

NetBSD gettext is older than the check but we don't actually need 0.18.3,
older works fine.

This is needed to make bootstrap work on NetBSD

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--00000000000094e82e060c32dbad
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0005-bootstrap-Don-t-check-gettext-version.patch"
Content-Disposition: attachment; 
	filename="0005-bootstrap-Don-t-check-gettext-version.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b3b9h0>
X-Attachment-Id: f_lq0b3b9h0

RnJvbSA0MmZkODIyYzQ2MDZjY2QxM2M4YjRhYzU4YjNiMDdkYmVlNTVkN2RhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMTo0Nzo1MCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDUvMTRdIGJvb3RzdHJhcDogRG9uJ3QgY2hlY2sgZ2V0dGV4dCB2ZXJzaW9uCgpOZXRCU0QgZ2V0
dGV4dCBpcyBvbGRlciB0aGFuIHRoZSBjaGVjayBidXQgd2UgZG9uJ3QgYWN0dWFsbHkgbmVlZCAw
LjE4LjMsCm9sZGVyIHdvcmtzIGZpbmUuCgpUaGlzIGlzIG5lZWRlZCB0byBtYWtlIGJvb3RzdHJh
cCB3b3JrIG9uIE5ldEJTRAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+Ci0tLQogYm9vdHN0cmFwLmNvbmYgfCAyICstCiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ib290c3RyYXAu
Y29uZiBiL2Jvb3RzdHJhcC5jb25mCmluZGV4IDY0ZWE5YmNiNS4uN2E3ODEzZDI4IDEwMDY0NAot
LS0gYS9ib290c3RyYXAuY29uZgorKysgYi9ib290c3RyYXAuY29uZgpAQCAtNjgsNyArNjgsNyBA
QCBTS0lQX1BPPXQKIGJ1aWxkcmVxPSJcCiBhdXRvY29uZiAgIDIuNjQKIGF1dG9tYWtlICAgMS4x
NAotZ2V0dGV4dCAgICAwLjE4LjMKK2dldHRleHQgICAgLQogZ2l0ICAgICAgICAxLjUuNQogcGF0
Y2ggICAgICAtCiB0YXIgICAgICAgIC0KLS0gCjIuMzkuMgoK
--00000000000094e82e060c32dbad
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000094e82e060c32dbad--

