Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4EE7C001B0
	for <grub-devel@archiver.kernel.org>; Tue,  8 Aug 2023 19:52:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qTSjt-0005Ny-Hb; Tue, 08 Aug 2023 15:51:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <skachukattu@contractor.linuxfoundation.org>)
 id 1qTPko-0004qL-PV
 for grub-devel@gnu.org; Tue, 08 Aug 2023 12:40:18 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1)
 (envelope-from <skachukattu@contractor.linuxfoundation.org>)
 id 1qTPkm-000526-KZ
 for grub-devel@gnu.org; Tue, 08 Aug 2023 12:40:18 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2b9db1de50cso90557241fa.3
 for <grub-devel@gnu.org>; Tue, 08 Aug 2023 09:40:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=contractor.linuxfoundation.org; s=google; t=1691512814; x=1692117614;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ogjYvrUCwlmCceTmf/iL1pSKxqK1ExAdD6JBA5zu/j4=;
 b=sL6mCucqRgT+rO2rW3ggjdxlxcObe/2YOVXH145PgZ5HYhsYmGnQBDnRHmwv+pzHE0
 CSUOkQHgK3Tyo1Hy+MNuy8FYhkaSttowQqa9nq3Wx9bnqWsWq8EPwmbaRYGidsW/UYnh
 qUfJkE6WNNoRJV/4OqjfF+0k/F+dWHskR5ivxtJrcVZ1b0AckbPcMu+kc+7KU4ZFLWb6
 5ph1mBNBz8PHCQjM6T1OdgkMbWST5sSA3hwFG2CAXOybAgd6InO4v0fG/k6wa9ic1OrG
 uhfriGppsTmpgL4cR6lp3zuggTzrVxzUZQWdFcPqs1chAZBGUtC5KtpWs2MLxzg/VRz+
 fyLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691512814; x=1692117614;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ogjYvrUCwlmCceTmf/iL1pSKxqK1ExAdD6JBA5zu/j4=;
 b=P9PQTxhAXxd/rqaXrTxx5YNRgMvbQkisPLTvs+V64X3ewXlK4qT6PDNit4fbRZC67i
 AaYxnAHSIOcIgTdzcEZG7Q6Me6R30kmrrFACN7hdOH50jX5/PhtOqyz8XSCD4kpnDVb8
 iEBQozHWohTfsCcO1mtpEccSpZEGspax+IKJGYANsdwuzNBpb3+N2AVcb/Xlq/vF8puo
 zHf9nnb0Joyj+y0rYy69gCH7Ibu9MgcT93JwHdXtQP1/N695bBXSjMXuY4q/mLla2Uth
 gUOVFmwI/ZKrJt2yu3pa8M1mPLKDqWketEMmd2fGKrFsWF9ixhA3mDmPxwvvoKBIUu3e
 cQhg==
X-Gm-Message-State: AOJu0Yxr3bub3KFmgeVprMFT4OSOuMDU51Dt0PPV/O8Lv3R53m/+sXad
 28JunBjho5qY/LC8yPdaQj85d9QpK/67FnJL4NorEw==
X-Google-Smtp-Source: AGHT+IGF5NtJV+igB51igSmmG3EwJSvfj0WKrWujJpv54NBrcRCiqB3l+jBtk63T3v34Sy65uP8JZHof3mYKS16GfsY=
X-Received: by 2002:a2e:9602:0:b0:2b9:eb9d:cc53 with SMTP id
 v2-20020a2e9602000000b002b9eb9dcc53mr19527ljh.42.1691512814053; Tue, 08 Aug
 2023 09:40:14 -0700 (PDT)
MIME-Version: 1.0
References: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
 <ZMxwz5EbwMtWnRXa@dj3ntoo>
In-Reply-To: <ZMxwz5EbwMtWnRXa@dj3ntoo>
From: Shyam Kumar <skachukattu@contractor.linuxfoundation.org>
Date: Tue, 8 Aug 2023 22:10:02 +0530
Message-ID: <CAH=dH991R6JEJ8ZWtiNAObdXAsyuUVP63Onn-twJqHcN5V+EGg@mail.gmail.com>
Subject: Re: Adding grub-devel@gnu.org to lore.kernel.org
To: Glenn Washburn <development@efficientek.com>, helpdesk@kernel.org,
 grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=skachukattu@contractor.linuxfoundation.org;
 helo=mail-lj1-x234.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Aug 2023 15:51:30 -0400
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

SGVsbG8KClRoZSBhcmNoaXZlIGhhcyBiZWVuIGNyZWF0ZWQgb24gbG9yZS5rZXJuZWwub3JnL2dy
dWItZGV2ZWwuCgpUaGFua3MKU2h5YW0KCk9uIEZyaSwgQXVnIDQsIDIwMjMgYXQgOTowMOKAr0FN
IE9za2FyaSBQaXJob25lbiA8eHhjM25jb3JlZHh4QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBX
ZWQsIEF1ZyAwMiwgMjAyMyBhdCAyMTo1OToyOSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6
Cj4gPiBJdCB3b3VsZCBiZSBncmVhdCB0byBoYXZlIGdydWItZGV2ZWxAZ251Lm9yZyBhZGRlZCB0
byBsb3JlLmtlcm5lbC5vcmcuCj4KPiBZZXMgcGxlYXNlIQo+Cj4gVmlld2luZyB0aHJlYWRzIG9u
IGxvcmUgaXMgYSBtdWNoIGJldHRlciBleHBlcmllbmNlIHRoYW4gdGhlIGN1cnJlbnQKPiBtYWls
bWFuIHdlYiBhcmNoaXZlLgo+Cj4gLSBPc2thcmkKCgoKLS0gClJlZ2FyZHMKU2h5YW0gS3VtYXIK
VGhlIExpbnV4IEZvdW5kYXRpb24gQ29yZSBQcm9qZWN0cwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
