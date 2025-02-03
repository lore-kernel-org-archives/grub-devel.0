Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 23043C0218A
	for <grub-devel@archiver.kernel.org>; Mon,  3 Feb 2025 04:57:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1teoVq-0001p3-TP; Sun, 02 Feb 2025 23:56:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1teoVi-0001oF-Q0
 for grub-devel@gnu.org; Sun, 02 Feb 2025 23:56:39 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1teoVf-0003WU-Qc
 for grub-devel@gnu.org; Sun, 02 Feb 2025 23:56:37 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3862b40a6e0so2332785f8f.0
 for <grub-devel@gnu.org>; Sun, 02 Feb 2025 20:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1738558591; x=1739163391; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cjG9k3J8H4xpYgqJRMlCjgD+inXNWo92olLvNTnrY0E=;
 b=eZv6BzmdR+DJqEea37g5sC0S/TH2uoXfbj2qRlTbNoSvt/tOvUKQcFDYJbCg0EXfeW
 T0FuqKSnwpoM5i0Be5rHAIqDaM+XfQKZaPKw1c5Wjb/uwfiOA9M2b/uZPHleGvS8q4s1
 Wg4Xr8B/RIl7pfYm/HJh6vpP8US2vMmelplld1SqU7WQ5C/LwukgtIKZ6p2hR5I51Yj3
 tC+MrQQZR5RGiNM0D1MS5cdJA6IymPjSFJw+CWOU5FsW28SQDCVOxtP9CwoKLmeOv6ya
 w6awAeS08GPmxJrwT8mGG6YnY7SeGP4uHEvKeIZnLb92wY2f+JP20oUO6A7UAWEl5brA
 eZRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1738558591; x=1739163391;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=cjG9k3J8H4xpYgqJRMlCjgD+inXNWo92olLvNTnrY0E=;
 b=D2gRe0MhezrDd8XumPYAte/S+FqzvNd3GpWexUGcL/B7fvTpHGL09fX1PWVx4nGWAh
 mDRsEGKSEibtmTf+VhjDeeF0SEn7eQRUTyfpaBE++KyNdCQUTq2wrVnZXeWSCQ8kcZbB
 RMgL/9euJ6cTvlcQgIn91jpjZGfXpOpLz1BEuwzyu7BbnT7qN1FznYEvSjODOxKJbrvd
 TndlObMUAHZ/svuGtOg2aw6pa3aQd0x0lubQrYts+TEP00u464RXx2qlp87uzO4ovaRf
 lGcaKSoyNp7w3RW5w/NCD74bnFyeeO+SZ6ZJeWgfoaXeNsCntk0CyCki8ePcf0Tr/hOA
 dOaQ==
X-Gm-Message-State: AOJu0YwtLDzhh0dyf6GC/3f5zyd6JaBQWfWHyuA22rAtCwkb8My89ITn
 pyzF30Qmqon+eD1vZKGrsN+JfYX/4qfCrlGGJ14jjdwk92S8LmE9mCOTsr9vyLu4J+3m3xdcUZv
 NEPxPUxUnmeyMcEiSIe26z/e7W8WIvQ==
X-Gm-Gg: ASbGncufxpPGU2FHZMIbQ8q1Bu5WUKVSSEhhQnb2JXrYai1cwhzeInCV8FU7URDXYip
 O42H1Eh21eXWbUSiW7N+GILLQk3CnQloSUd+ZxtzDjbOk4bB0ZVkl5WOHYTtMq4fGwrdkCOeFyP
 4IOCGYp/gnh5c6E3aWRc5XrS3XqJg=
X-Google-Smtp-Source: AGHT+IHvkGsVrjxcKP3/dEVVBVgTQo1NnsT9+co6wSZU7iVDsrO5M3dVwI/TkkQp1VeZN6bXrJKDpecxlZUDrNExgPM=
X-Received: by 2002:adf:cc87:0:b0:385:f7a3:fed1 with SMTP id
 ffacd0b85a97d-38c51e94c37mr15423973f8f.44.1738558591027; Sun, 02 Feb 2025
 20:56:31 -0800 (PST)
MIME-Version: 1.0
References: <8e73pjlorgcr0mn444qo6qmfadtp2ntsko@sonic.net>
In-Reply-To: <8e73pjlorgcr0mn444qo6qmfadtp2ntsko@sonic.net>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sun, 2 Feb 2025 23:56:19 -0500
X-Gm-Features: AWEUYZnubQDw5GSTFPR0Fv1vU7MOW9B1zJuX9_6q1tU6XGl_94VnOrkYIzkmFKM
Message-ID: <CAOCpoWfuLMDRACVjeAiLkKuZhGQ-M_H-bTosQSD+hbTm4sOFmA@mail.gmail.com>
Subject: Re: Is a 2.13 release planned in the next few months?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

WWVzLCBJIHdvdWxkIGFsc28gbGlrZSB0byBrbm93IGlmIHRoZSBwYXRjaGVzIHRoYXQgSSBvcmln
aW5hbGx5CnN1Ym1pdHRlZCBvdmVyIGEgeWVhciBhZ28gd2lsbCBtYWtlIGl0IGludG8gRGViaWFu
IDEzLCB0b28uCgpQYXRyaWNrCgpPbiBXZWQsIEphbiAyMiwgMjAyNSBhdCA4OjQ24oCvUE0gRm9y
ZXN0IDxmb3Jlc3RpeEBub20ub25lPiB3cm90ZToKPgo+IEhpLCBmb2xrcy4KPgo+IEFyZSB0aGVy
ZSBhbnkgcGxhbnMgZm9yIGEgR1JVQiAyLjEzIHJlbGVhc2Ugc29vbmlzaD8gSSBhc2sgYmVjYXVz
ZSBJJ20KPiBjdXJpb3VzIGFib3V0IHRoZSBjaGFuY2VzIG9mIHRoZSBwYXNzcGhyYXNlIHJldHJ5
IGZlYXR1cmUgdGhhdCBJIGNvbnRyaWJ1dGVkCj4gbGFzdCB5ZWFyIGVuZGluZyB1cCBpbiBEZWJp
YW4gMTMgKFRyaXhpZSksIHRoZSB0aW1lbGluZSBvZiB3aGljaCB3YXMganVzdAo+IGFubm91bmNl
ZDoKPgo+IGh0dHBzOi8vbGlzdHMuZGViaWFuLm9yZy9kZWJpYW4tZGV2ZWwtYW5ub3VuY2UvMjAy
NS8wMS9tc2cwMDAwNC5odG1sCj4KPgo+IENoZWVycywKPgo+IEZvcmVzdAo+Cj4gX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
