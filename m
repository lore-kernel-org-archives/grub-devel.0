Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E0FEC61CE8
	for <grub-devel@archiver.kernel.org>; Sun,  8 Jun 2025 07:22:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOALW-0006Ro-VF; Sun, 08 Jun 2025 03:21:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uOALU-0006RL-SM
 for grub-devel@gnu.org; Sun, 08 Jun 2025 03:21:32 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uOALT-0002Ln-3A
 for grub-devel@gnu.org; Sun, 08 Jun 2025 03:21:32 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-45300c82c1cso2322465e9.3
 for <grub-devel@gnu.org>; Sun, 08 Jun 2025 00:21:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749367289; x=1749972089; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=xgVVjPOE1Z9jw587ch/xTBrSOw1IPD/akohWY1joEts=;
 b=Bga/s3kHAUmDx3lMPZoCSauPMeSimsT/4lLxJSKo77RxbW07pw4eFK3iafws+DihJD
 Jj0ORZIP1KfqROkRxQbvXL7EvXb5FdfNarvQ2qL97Ljz1WMKAAlfrkQSfqFyOk3Vh9qf
 CtRIgUiCcTPRqPj5aMjEUTFLQYcO+Cmvb/Wh8XVbXbKhcKZZQOKXPfWJmztd93hG2HoB
 ZCp6TAqmaKKl8jUncmM6zavyPrLNCWSCAgFFdGdfkoX6s/NCBx86YxH63fxFD2SF7dUH
 TOIgLs+CvmtQN4Xqz66i74QUg24t40WfrJRE1IlHAl+nPSj/l5PB42lvbeKUAopVrqzY
 O/BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749367289; x=1749972089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xgVVjPOE1Z9jw587ch/xTBrSOw1IPD/akohWY1joEts=;
 b=F5X7KwV09NvYBglSgBSvYfuDRCSRrlft3bW7RUquZAkcbO0fFdgRNqxXolk1+XWE/G
 jxc5m53PgJowtjH28Ghvh5ypj4RalhWDVJd5uAvL7sHds+1swSagDJ/G/pOMSBL6qGd2
 Gz7Tague1pond1hYNEWBPFp0TPFeHOAWx/dALGDlbIAfG5O/PqABE6laVwqRlFnnVdj4
 aYi1+vKjLrDTZDblKq7aEmaBA3yPSfJO5tzhhrBEPwHukTtR8/x8L/eW/EXbdbLvC3Vy
 MKJlCIUGthrZuF4qBDQWQQ0jzTtNNOM/4fmbmlrHCyZiDVjnuwKqjmxkcW6kIQgPt32W
 Ztjg==
X-Gm-Message-State: AOJu0YxS7Ue3jOEtvrzLhjnGDlOI+k5NQBmChaPOrXY0pKUrri9ghLn8
 yY40fwAdM/h4EQ4P5XVDQzGVVlQEw/DFzEX8JL+iueNGbplNPTPaM8e7JUU11Q==
X-Gm-Gg: ASbGncsik0sWemdrxFDIUh8Hec1Awb9hgAf0tWo6j+89M2pJtwprktNF0f9eDVzBMjw
 82sun+T2p2UvJbjaiVZ05wEyIJ4mzVzdDD1DrDHLA24ug6DAWY9B/z0+G6ucfhZLZPFYH0/Mggi
 60Q2E3e4VjP1Ef7+2KF2mt+8WuN7E+Nknr3OO+rYlyU1LNnuslVbtha4Ns1Om6VYx5f5XoCMh6T
 5wKXyNa2ZEPdXwE1knIhldOol865NWG2NVP/XlwXrBZCVUB2FdElGeu+hHaqrh5GOUMLl6+90L8
 AdNjv9sjClpGFFykMwBAmBGZ5tcCTJqTG61fHO7HnwQQief7c5SrCyet9mJpKzUgZIgcPpWM659
 C
X-Google-Smtp-Source: AGHT+IELrAGR3suU0axhfZgsHtgG12zYAZD0IBhfBRr9D3fFcJqeCfj9eAxpJzd6FKUFEMY4ZTrMQQ==
X-Received: by 2002:a05:600c:3e06:b0:43c:ea1a:720a with SMTP id
 5b1f17b1804b1-452013683c7mr83954105e9.1.1749367288601; 
 Sun, 08 Jun 2025 00:21:28 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-452730d1636sm73293565e9.38.2025.06.08.00.21.27
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 08 Jun 2025 00:21:28 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Subject: Re: QEMU and Grub.
Date: Sun,  8 Jun 2025 07:20:11 +0000
Message-ID: <20250608072029.28745-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <eme45c44a9&#45; e1b9&#45; 432c&#45; 8a50&#45;
 88237cc7aa9f@1f37d83a.com>
References: <eme45c44a9&#45; e1b9&#45; 432c&#45; 8a50&#45;
 88237cc7aa9f@1f37d83a.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x335.google.com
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

PiBJJ3ZlIGFza2VkIHRoaXMgcXVlc3Rpb24gaW4gdGhlIHBhc3QgYW5kIGp1c3QgaGF2bid0IGJl
ZW4gYWJsZSB0byBnZXQgYW4gYW5zd2VyIHdpdGggYSBzb2x1dGlvbiwgb3IgaWYgSSBjYW4gZXZl
biBkbyB3aGF0IEkgd2FudCB0byBkbyBzbyBJJ20gZ29pbmcgdG8gdGhyb3cgaXQgb3V0IGhlcmUg
YWdhaW4uCj4KPiBJIGhhdmUgYSBRRU1VL0tWTSBlbnZpcm9ubWVudCB3aXRoIGZsYXQgZGlzayBp
bWFnZXMsIG5vIHBhcnRpdGlvbmluZywgbm8gTUJSLCBqdXN0IGEgZXh0IGZpbGVzeXN0ZW0uIFRo
ZXNlIGluc3RhbmNlcyBhcmUgbm90IGFsbCB0aGUgc2FtZSBhbmQgYXJlIHJ1bm5pbmcgZGlmZmVy
ZW50IE9TJ3MgKFJIRUwsIFVidW50dSwgZXQ+IGMpLiBJJ20gd2FudGluZyB0byBib290IHRoZXNl
IGluc3RhbmNlcyB1c2luZyBncnViLCBpdCdzIGNvbmZpZ3MsIGFuZCBtb2R1bGVzIGZyb20gdGhl
IGRpc2sganVzdCB0aGUgd2F5IGl0IHdvdWxkIGlmIGdydWIgd2FzIGluc3RhbGxlZCBvbnRvIHRo
ZSBkaXNrLiBTbyBmYXIgSSd2ZSBiZWVuIGJ1aWxkaW5nIGdydWIgaW1hZz4gZXMgdXNpbmcgZ3J1
Yi1ta2ltYWdlIC1PIGkzODYtcGMgLW8gZ3J1Yi5pbWcgYmlvc2Rpc2sgZXh0MiBub3JtYWwgLXAg
JyhoZDApL2Jvb3QvZ3J1YicgYW5kIHVzaW5nIHRoZSAta2VybmVsIG9wdGlvbiB3aXRoIFFFTVUu
ICBUaGlzIGRvZXMgd29yayBidXQgbm90IGFsd2F5cy4gVGhlcmUgYXJlIHNvbWUgc2l0dWF0aW9u
cyB3PiBoZXJlIGknbSBzZWVpbmcgZXJyb3JzIGxpa2UgdGhpcy4KPgo+IHVuYWxpZ25lZCBwb2lu
dGVyIDB4Njg0MzU1YWYKPiBBYm9ydGVkLiBQcmVzcyBhbnkga2V5IHRvIGV4aXQuCj4KPiBUaGUg
cmVhc29uIEkgd2FudCB0byBsb2FkIGdydWIsIGl0J3MgbW9kdWxlcywgYW5kIGNvbmZpZyBmcm9t
IHRoZSBkaXNrIGlzIHRoYXQgZGlzdHJpYnV0aW9ucyBsaWtlIHJlZGhhdCBoYXZlIGRlY2lkZWQg
dG8gY3JlYXRlIG1vZHVsZXMgbGlrZSBibHNjZmcgdGhhdCBhcmUgbm90IHBhcnQgb2YgZ3J1YnMg
Y29yZSBhbmQgSSA+IG5lZWQgbXkgZ3J1YiBpbWFnZSB0byBsb2FkIHRob3NlIGZyb20gdGhlIGRp
c2sgc28gdGhhdCB0aGUgaW5zdGFuY2UgYm9vdHMgY29ycmVjdGx5Lgo+Cj4gQ2FuIEkgZG8gd2hh
dCBJJ20gd2FudGluZyB0byBkbz8gSWYgc28sIGhvdz8gIEkgZG9uJ3Qgd2FudCB0byBoYXZlIHRv
IGJ1aWxkIGEgYnVuY2ggb2YgZ3J1YiB2ZXJzaW9ucyB0byBtYXRjaCBlYWNoIE9TLgo+Cj4gLS0K
PiBTaGF1biBSZWl0YW4KCkkgdGhpbmsgd2hhdCBpIHVuZGVyc3Rvb2QgZnJvbSB5b3UgaXMgdHdv
IHBvaW50czoKCiogWW91IGFyZSB0cnlpbmcgdG8gbWFrZSBncnViIGJvb3QgeW91ciB2aXJ0dWFs
IG1hY2hpbmVzLiAKRmlyc3QgeW91IG11c3QgdW5kZXJzdGFuZCBncnViIGlzIGp1c3QgYSBib290
bG9hZGVyIGl0IGhhcyBub3RoaW5nIHRvIGRvIHdpdGggVk1zLiBWaXJ0dWFsIG1hY2hpbmVzIGFy
ZSBtYW5hZ2VkIGJ5IHRoZSBrZXJuZWwsIHFlbXUgYWxzbyBpcyBqdXN0IGhlbHBlci4KCiogWW91
IGFyZSB0cnlpbmcgdG8gbG9hZCBleHRlcm5hbCBHcnViIG1vZHVsZSB0aGF0IGlzbid0IGNvbXBp
bGVkIHdpdGggdGhlIG9uZSBib290aW5nLgpJZiB0aGF0IGlzIHRoZSBjYXNlIHRoZW4gdGhpcyBp
cyB1bmZvcnR1bmV0bHkgbm90IHBvc3NpYmxlIGFzIGkga25vdywgZXZlbiBpZiBpdCBkb2VzIG5v
dCBzdGFibGUgKHlvdSBhbHJlYWR5IHNhdyBtaXNhbGlnbWVudCBpc3N1ZSkuIFRoZSBiZXN0IHdh
eSBpcyB0byBjb21waWxlIG1vZHVsZXMgd2l0aCBhdCBsZWFzdCBncnViIHNvdXJjZSBjb21waWxl
ZC4gClRob3NlIGRpc3RyaWJ1dGlvbnMgbWF5YmUgaGF2ZSB0aGVyZSBvd24gZm9yayBhbmQgZG8g
dGhlIHNhbWUsIHdoaWNoIGlzIGNvbXBpbGluZyB3aXRoIGl0IGFuZCBzaGlwIEdydWIgd2l0aCB0
aGVyZSBtb2R1bGVzLgoKS2hhbGlkIEFsaQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
