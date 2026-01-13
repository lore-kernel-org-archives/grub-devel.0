Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7920AD29DC1
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 02:54:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfUXs-00079j-4b; Mon, 12 Jan 2026 21:54:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfUXq-000799-RJ
 for grub-devel@gnu.org; Mon, 12 Jan 2026 21:54:10 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mitchell.augustin@canonical.com>)
 id 1vfUXo-0004rr-SU
 for grub-devel@gnu.org; Mon, 12 Jan 2026 21:54:10 -0500
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6888C3F6FC
 for <grub-devel@gnu.org>; Tue, 13 Jan 2026 02:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1768272846;
 bh=Evdm+QTWVw/nsKZgMPHDRajGj/ra2jGNyYs8Pj08YiU=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=OANl9j1WD7q4SqaNnSLU+5r3TClZGEwsIgPoXOXUbq5D4HXcUkwbugBnpiAJUjVu5
 ozaSxPCS9e1QsaMLlH1qMCm7lH4e8HLskJlQHRGCs4xnMHEr+mFBPuqzht7wKSgV4o
 1Yf9rFaazNO2LHcouHmMAUj/nP9I+QgVsj2g8gw0iWkkl8ZtFziYfeb7s0ATPjySbF
 O8ZBbE+WjIFzhLbMMIMY5r6R6ADB3WroVCMi4G0TSC0k32EyqCKRB9XRnHx2h02E1s
 SlKI81ycKx5qOBF0zBq7w9cK0lpouKBAhZKTWLxP6BxGtFDZHoibdyLsDtKhnb/pWE
 CLL7Q52ZfMwOHiP3B/AqEAmp7DpGT/lwCE1lKSFfXy2NMfMZLZpGk+JIOdc1Ey7LO3
 Yjs6rbg0RUDlfjGwSjmdb92QYUvR/p6WJuV6/cm19MugZkyGtzT4hlDjjZufI4LA0F
 i9FH0vPp4AlsZJ1elSNNM1qNEJ7lh9jTB1gYU4d40dvWSYGIhmo1c/tk29nXOOhdYz
 TipQvwVPl3vmvr2jNzeG2qX2Z1PT4MVSDozR2dpKvctPcSfe08TTLZy9jkgVzaztvP
 X1jYhIVgQXvkM9klhiMcSXGVOmtpRrmsiLP6yp/4K/LjTvrECecE4hZhdzxcd13gam
 mFlsivzalnf+VDBDkd23uTGI=
Received: by mail-oo1-f69.google.com with SMTP id
 006d021491bc7-65746235dd4so6549582eaf.3
 for <grub-devel@gnu.org>; Mon, 12 Jan 2026 18:54:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768272845; x=1768877645;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Evdm+QTWVw/nsKZgMPHDRajGj/ra2jGNyYs8Pj08YiU=;
 b=TXLYrdLInvqlqQCs3rc63StswpD7gFT9jaCdcs4YG2cCPBitrSeN/XVVW97lsHw3RL
 j052OSOAKDd9XG7eBXXrRCP/rG7zxWa2D55KcazMZumfLeQuifa3qr9PudrEYJyKHC06
 JVs+GaWGJBoab7aJ5FtDK6PqgyS2XIo4SQHv8ypFpPMpCVwr59wLHb/3u0p53cdKQRIx
 DAM7PH+3sFq3IDfWvbJh3WiD+FJP58FN4GvVUZJM2wbb7TWiB/6CmUtsPi1V1csfV6GQ
 6MGBrd6qIrgOPnx5PfpYruCnHyHsiSlkqJcas4nUOOO8/7bKhrj0L8H5PeoAdRS9M6r7
 Sp5A==
X-Gm-Message-State: AOJu0YwfXWqhHuqHHWC8cY0233xWrefsNv2IX/DL1QxzNiHFofgJj1pN
 5EppUUxkUGjDS4efXXi+SfgM8Ie3aw+QgwTLhcravD1SLtrbIgjxQUMS+dicdSaJIb93JVr6ElX
 Ieyk0NMMb+p8FxohGNAJzbtQ1EKBc8PxJiAAcsMDZIxjf7LiRbpFG2x53UTT7hb+7mG8IHhTZ0H
 xOdvLfXPvbp1Pgqi/iwiyIvkIB7gKilDJ4rBr2YbmVxQT5G9eFdVU7Vg==
X-Gm-Gg: AY/fxX4Gw0cH8Rgo95XlX3czCsOsNQ4LJOgwiBbjaavjy0Jy9TqE/mMAHu+Xus/+41c
 YTvAQZ9TQOOiSen/bAJsXpuARnd/XTMvFKf3bNabqSmDagBKPvNiAKr4FMcTxWuqjlV2z884Cdr
 xtjLXChfNftfj1R5t/fXGduV/+sqo81cYQ30Qkp03HtN6MFsXC6JCt+7YAArr3FkL1cOQlQyxJo
 JV9GrupFR2YESg5TPaReVNajJhf
X-Received: by 2002:a05:6820:c31c:b0:65f:6601:b367 with SMTP id
 006d021491bc7-65f6601cb2dmr4136683eaf.74.1768272844946; 
 Mon, 12 Jan 2026 18:54:04 -0800 (PST)
X-Google-Smtp-Source: AGHT+IF5A0CjkE0W5Z83t6ZZyr1I7d7H/3Sdshvd2qJKb06xWV8p+5Q11LZsENgy/LparAIvx0Xdi9D9IItiEozDJeI=
X-Received: by 2002:a05:6820:c31c:b0:65f:6601:b367 with SMTP id
 006d021491bc7-65f6601cb2dmr4136676eaf.74.1768272844608; Mon, 12 Jan 2026
 18:54:04 -0800 (PST)
MIME-Version: 1.0
References: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
In-Reply-To: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
Date: Mon, 12 Jan 2026 20:53:53 -0600
X-Gm-Features: AZwV_Qg-IXUgYdlqwFZQJUvhtw0k1O117m3SavKXq2V7mCj5JREd1HjfPmYJbec
Message-ID: <CAHTA-uZkzXh4tWFyNSy7fertfm_Ct8tXX7p8VpWynTNqRxT7ZQ@mail.gmail.com>
Subject: Re: [RFC] Feature proposal: EFI variable check to enter grub menu
To: grub-devel@gnu.org
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mitchell.augustin@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Mitchell Augustin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mitchell Augustin <mitchell.augustin@canonical.com>,
 Scott Fudally <sfudally@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIFNjb3R0IEZ1ZGFsbHkgPHNmdWRhbGx5QG52aWRpYS5jb20+IHRvIHRoaXMgdGhyZWFk
LCB3aG8gaXMgYWxzbwppbnRlcmVzdGVkIGluIHRoaXMKCgpPbiBNb24sIEphbiAxMiwgMjAyNiBh
dCAyOjM34oCvUE0gTWl0Y2hlbGwgQXVndXN0aW4KPG1pdGNoZWxsLmF1Z3VzdGluQGNhbm9uaWNh
bC5jb20+IHdyb3RlOgo+Cj4gSGkgYWxsIQo+Cj4gV2UncmUgaW50ZXJlc3RlZCBpbiBpbXBsZW1l
bnRpbmcgYSBzbWFsbCBmZWF0dXJlIHRoYXQgd291bGQgZHJvcCBpbnRvCj4gdGhlIGdydWIgbWVu
dSAoc2FtZSBhcyB3aGVuIHdlIHByZXNzIHNoaWZ0IG9yIGY0KSBpZiBzb21lIG5ldyBFRkkKPiB2
YXJpYWJsZSBpcyBzZXQgYnkgdGhlIGZpcm13YXJlLiBUaGUgbW90aXZhdGlvbiBoZXJlIGlzIHRv
IGVuYWJsZQo+IGZpcm13YXJlIHZlbmRvcnMgdG8gYWRkIG1lbnUgZW50cmllcyB0aGF0IHdpbGwg
c2V0IHRoaXMgbmV3IEVGSQo+IHZhcmlhYmxlIGJlZm9yZSBib290aW5nIGludG8gdGhlIGRldmlj
ZSB3aXRoIEdSVUIsIGVuYWJsaW5nIGFub3RoZXIKPiBtZXRob2QgdGhyb3VnaCB3aGljaCB3ZSBj
YW4gYWNjZXNzIHRoZSBncnViIG1lbnUgb24gc3lzdGVtcyB3aGVyZSBpdAo+IGlzIGhpZGRlbiAv
IHNraXBwZWQgYnkgZGVmYXVsdC4KPgo+IEkgaGF2ZSBub3QgcHJldmlvdXNseSBkb25lIGFueSB1
cHN0cmVhbSBncnViIGRldmVsb3BtZW50LCBzbyBJJ20KPiBpbnRlcmVzdGVkIGluIGhlYXJpbmcg
d2hldGhlciB0aGlzIGlzIHNvbWV0aGluZyB0aGUgZ3J1YiB0ZWFtIHdvdWxkCj4gY29uc2lkZXIs
IG9yIGlmIHRoZXJlIGFyZSBhbnkgdGVjaG5pY2FsIGNvbmNlcm5zLgo+Cj4gTXkgdGhvdWdodCBp
cyB0aGF0IHRoaXMgY291bGQgYmUgaW1wbGVtZW50ZWQgd2l0aGluIG5vcm1hbC9tZW51LmMgaWYK
PiB5b3UnZCBiZSB3aWxsaW5nIHRvIGFkZCBFRkktc3BlY2lmaWMgY29kZSB0aGVyZSwgcGVyaGFw
cyBhbG9uZyB0aGVzZQo+IGxpbmVzIChqdXN0IGFuIGV4YW1wbGUsIGhhdmVuJ3QgYmVlbiBhYmxl
IHRvIHRlc3QgeWV0IHNpbmNlIG5vCj4gZmlybXdhcmUgaW1wbGVtZW50cyB0aGlzIGZlYXR1cmUp
Ogo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvbWVudS5jIGIvZ3J1Yi1jb3JlL25v
cm1hbC9tZW51LmMKPiBpbmRleCBiOTQ2YzgzNGQuLjdmNDZkNzUxNCAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvbm9ybWFsL21lbnUuYwo+ICsrKyBiL2dydWItY29yZS9ub3JtYWwvbWVudS5jCj4g
QEAgLTMzLDYgKzMzLDkgQEAKPiAgI2luY2x1ZGUgPGdydWIvZ2Z4dGVybS5oPgo+ICAjaW5jbHVk
ZSA8Z3J1Yi9kbC5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgo+ICsjaWZkZWYgR1JV
Ql9NQUNISU5FX0VGSQo+ICsjaW5jbHVkZSA8Z3J1Yi9lZmkvZWZpLmg+Cj4gKyNlbmRpZgo+Cj4g
IC8qIFRpbWUgdG8gZGVsYXkgYWZ0ZXIgZGlzcGxheWluZyBhbiBlcnJvciBtZXNzYWdlIGFib3V0
IGEgZGVmYXVsdC9mYWxsYmFjawo+ICAgICBlbnRyeSBmYWlsaW5nIHRvIGJvb3QuICAqLwo+IEBA
IC02MTUsNiArNjE4LDE0IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51LCBpbnQgbmVzdGVk
LCBpbnQKPiAqYXV0b19ib290LCBpbnQgKm5vdGlmeV9ib290KQo+ICAgICAgICAvKiBFbnRlciBp
bnRlcnJ1cHRpYmxlIHNsZWVwIHVudGlsIEVzY2FwZSBvciBhIG1lbnUgaG90a2V5IGlzIHByZXNz
ZWQsCj4gICAgICAgICAgIG9yIHRoZSB0aW1lb3V0IGV4cGlyZXMuICAqLwo+ICAgICAgICBzYXZl
ZF90aW1lID0gZ3J1Yl9nZXRfdGltZV9tcyAoKTsKPiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkK
PiArICAgICAgc3RhdGljIGdydWJfZ3VpZF90IGVmaV92YXJpYWJsZV9ndWlkID0gR1JVQl9FRklf
R0xPQkFMX1ZBUklBQkxFX0dVSUQ7Cj4gKyAgICAgIGdydWJfc2l6ZV90IHNpemUgPSAwOwo+ICsg
ICAgICBncnViX2VmaV9zdGF0dXNfdCBzdGF0dXM7Cj4gKyAgICAgIGdydWJfdWludDhfdCAqZW50
ZXJfZ3J1Yl9tZW51ID0gTlVMTDsKPiArICAgICAgc3RhdHVzID0gZ3J1Yl9lZmlfZ2V0X3Zhcmlh
YmxlICgiRW50ZXJHcnViTWVudSIsICZlZmlfdmFyaWFibGVfZ3VpZCwKPiArICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICZzaXplLCAodm9pZCAqKikgJmVudGVyX2dydWJfbWVudSk7
Cj4gKyNlbmRpZgo+ICAgICAgICB3aGlsZSAoMSkKPiAgIHsKPiAgICAgaW50IGtleTsKPiBAQCAt
NjMyLDYgKzY0MywxNCBAQCBydW5fbWVudSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50IG5lc3RlZCwg
aW50Cj4gKmF1dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKPiAgICAgICAgIGJyZWFrOwo+ICAg
ICAgIH0KPgo+ICsjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQo+ICsgICBpZiAoZW50ZXJfZ3J1Yl9t
ZW51KQo+ICsgICAgIHsKPiArICAgICAgIHRpbWVvdXQgPSAtMTsKPiArICAgICAgIGJyZWFrOwo+
ICsgICAgIH0KPiArI2VuZGlmCj4gKwo+ICAgICBpZiAodGltZW91dCA+IDAgJiYgaGFzX3NlY29u
ZF9lbGFwc2VkICgmc2F2ZWRfdGltZSkpCj4gICAgICAgewo+ICAgICAgICAgdGltZW91dC0tOwo+
IC0tCj4gMi40My4wCj4KPiBUaGFua3MgaW4gYWR2YW5jZSBmb3IgeW91ciBjb21tZW50cywKPiAt
LQo+IE1pdGNoZWxsIEF1Z3VzdGluCj4gU29mdHdhcmUgRW5naW5lZXIgLSBVYnVudHUgUGFydG5l
ciBFbmdpbmVlcmluZwoKCgotLSAKTWl0Y2hlbGwgQXVndXN0aW4KU29mdHdhcmUgRW5naW5lZXIg
LSBVYnVudHUgUGFydG5lciBFbmdpbmVlcmluZwpFbWFpbDptaXRjaGVsbC5hdWd1c3RpbkBjYW5v
bmljYWwuY29tCkxvY2F0aW9uOlVuaXRlZCBTdGF0ZXMgb2YgQW1lcmljYSAoQ2VudHJhbCBUaW1l
KQoKCmNhbm9uaWNhbC5jb20KdWJ1bnR1LmNvbQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
