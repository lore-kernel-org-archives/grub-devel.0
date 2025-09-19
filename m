Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DBEBCAC59A
	for <grub-devel@archiver.kernel.org>; Fri, 19 Sep 2025 17:58:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uzfND-0000X1-48; Fri, 19 Sep 2025 13:58:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uzfNB-0000WR-B5
 for grub-devel@gnu.org; Fri, 19 Sep 2025 13:58:17 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uzfN8-0000CJ-Bi
 for grub-devel@gnu.org; Fri, 19 Sep 2025 13:58:17 -0400
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-b03fa5c5a89so251454266b.2
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 10:58:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758304691; x=1758909491; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2rXd81EKl774KL7VHtaQYSxa3HZLd32fDCZCtPFwwFc=;
 b=aVKIIwD+yC92AfKpPWLz/tcDI2fQSX0X+lE/k9EgheOhHrytom084S9KljZ2yZ0rGn
 T5tmT98syg0u9dQ5V6gYRoknNmLOaB4TstFL1JAw/Pcsp046zVfav8XPNuAL4wmkUpfh
 ATHAMNhfG5TUrlQ2mFTpEiCiNt/pJ0O2L3BkfX7pu8m9JncSOrJML6iF/lKwylOpmawW
 d+zb86bCNdkqIsqTx2W1qhLFzU6yBX6et1vdZdD2URj3kJtjWfbzbdzCJSwWtdm0oyza
 lyev3L/ef0pnwreRtGFcr/Sbg520O9UyGGxJCXzvpMPWldbG1eF/qZy+xKK+ArTP8w/A
 FPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758304691; x=1758909491;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2rXd81EKl774KL7VHtaQYSxa3HZLd32fDCZCtPFwwFc=;
 b=VvkQeBn3ecfA5dMCK2DVVoI4t0X1Q3GNh47DoIIUBhS8oZrt/w3/VC0qlCC5ZjBvcr
 tx995eN2jdx1jySc/Dl5G9oV5gzHgcLiB5SWdVf5vuTzcNHq9t+YHkh+sCLquh+9awWQ
 9KseXPVf8j4yG1ycrsWNCJsV+J9V7smZdwnYTPCfuXKbGvwmze9fSzWAKJmCubyOJonl
 j7gg48o9NxQwaLbVMXePrBhDuy2DvEPKjmg9S/Ruw+ug2i5GKgFeTNMFUESgI9JFOV7B
 1AmqAILbD3+wGMc7m0nRofgGlhECBH3KToX6TbA2CIzCyBGgI0hW4fGaSp25x5K/YNn8
 Onpw==
X-Gm-Message-State: AOJu0YwN9tHVMAt34ZbyA+nWbVoR10Y4qeR4TJWOLNxDsUPab7lJ79Xv
 W4Lqr1SNSfC5y8ddjH70A+X+aVfAfLQeC9qihrECoKCkVbe+s8krg68wL19CzFfappmoW5V+Jyj
 PZLPSdqTqHj12ustkvhpVlD3xUj38XDTASPo5
X-Gm-Gg: ASbGncu71MnmyEK+X+ENOuORIzEZUfj4Qd1HcDl1MuX3uAlPEbs+IqpVqNDrkBil0Ik
 Oq3G6t1rshEQ2LLEvSyM/qCEyb5n1gU7sq78a2pHtbkqIpFTt6nqxTatyCSA2c/44atAb4gikD0
 08dSb1mZZ3G2JQ9hseltowRjwIBQ1ngdGqMC041unO+ts9rC0pNpwd/apHihRAPj2HdSugyd+hu
 FAuGPXUcqcZoIDZrw==
X-Google-Smtp-Source: AGHT+IHIGLVXZYdcj7OB3/TyrRAqw/wJMBmZYxa6Rbq6GwjmNXwfunXU+ewWVNHVxumo7uMobUxVS7pokSCIy1YOtFI=
X-Received: by 2002:a17:907:6ea5:b0:b04:76ed:3ff5 with SMTP id
 a640c23a62f3a-b24f50a98cfmr389437266b.40.1758304690820; Fri, 19 Sep 2025
 10:58:10 -0700 (PDT)
MIME-Version: 1.0
References: <CACF7NTjPq90Uh=rH2HruU2-Q9yrT6fukPPLa6yH=Jj_qnXPBEw@mail.gmail.com>
In-Reply-To: <CACF7NTjPq90Uh=rH2HruU2-Q9yrT6fukPPLa6yH=Jj_qnXPBEw@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 19 Sep 2025 12:57:58 -0500
X-Gm-Features: AS18NWBJ-8rp-WRgzSBd8ckWG-hXF9e5galrA4Iw4tUoy6tGNrsmzUit-XrrBjA
Message-ID: <CA+04=DaXfiySbRYbfXA5BOLdP+e07=+ERt+MHuJ8bmzS+JA2=A@mail.gmail.com>
Subject: Re: make check: error on erofs_test
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62b.google.com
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

SGVsbG8sCgpJIHNlbnQgYSBwYXRjaCBmb3IgdGhpcyBwYXJ0aWN1bGFyIGZhaWx1cmUgaW4gdGhp
cyB0aHJlYWQgbGFzdCBtb250aDoKaHR0cHM6Ly9saXN0cy5ub25nbnUub3JnL2FyY2hpdmUvaHRt
bC9ncnViLWRldmVsLzIwMjUtMDgvbXNnMDAyNTEuaHRtbAoKSW4gdGhlIHBhcmVudCB0aHJlYWQs
IEkgaGF2ZSBhIGNvdXBsZSBvdGhlciBmaXhlcyBmb3IgdGVzdCBmYWlsdXJlcwoob25lIHRvIGV4
dDIzNF90ZXN0IGFuZCBhIHBhcnRpYWwgZml4IGZvciBhIHpmc190ZXN0IGZhaWx1cmUgd2l0aG91
dAp6c3RkIHN1cHBvcnQgaW4gdGhlIHRlc3QgdXRpbGl0eSk6Cmh0dHBzOi8vbGlzdHMubm9uZ251
Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA4L21zZzAwMjQ5Lmh0bWwKCkl0IGxv
b2tzIGxpa2UgaXQgaGFzIG5vdCBiZWVuIG1lcmdlZCB0byBtYXN0ZXIgeWV0LCBJJ20gbm90IHN1
cmUgaWYKaXQncyBvbiB0aGUgcmFkYXIgc3RpbGwuCgoKVGhhbmsgeW91LApBbmRyZXcKCk9uIEZy
aSwgU2VwIDE5LCAyMDI1IGF0IDEyOjEy4oCvUE0gTGVvIFNhbmRvdmFsIHZpYSBHcnViLWRldmVs
CjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gSSB0cnlpbmcgdG8gcGFzcyBhbGwgKG1h
a2UpIGNoZWNrcyBvbiBhIEZlZG9yYSBmNDIgVk0gYnV0IEkgb2JzZXJ2aW5nIHRoaXMgZXJyb3Ig
KGFuZCBzZXZlcmFsIG1vcmUgdGhhdCBJIHdpbGwgc2VuZCBzZXBhcmF0ZWx5KSB3aGljaCBpcyBs
b2cgb24gdGhlIGVyb2ZzX3Rlc3QubG9nIGFmdGVyIHJ1bm5pbmcgJ21ha2UgY2hlY2snCj4KPiAr
IC4vZ3J1Yi1mcy10ZXN0ZXIgZXJvZnNfY29tcGFjdAo+IDEwMjQrMCByZWNvcmRzIGluCj4gMTAy
NCswIHJlY29yZHMgb3V0Cj4gMTA0ODU3NiBieXRlcyAoMS4wIE1CLCAxLjAgTWlCKSBjb3BpZWQs
IDAuMDAwNjk5MzE2IHMsIDEuNSBHQi9zCj4gbWtmcy5lcm9mcyAtTCAiZzsvw6nRgiDwr6ab8J+Y
gSIgLUVmb3JjZS1pbm9kZS1jb21wYWN0IC90bXAvZ3J1Yi1mcy10ZXN0ZXIuMjAyNTA5MTkxODUz
MDI3MjY0NTc1OTAuZXJvZnNfY29tcGFjdC5DRzQvZXJvZnNfY29tcGFjdF81MTJfNDA5Nl8xXzAu
aW1nIC90bXAvZ3J1Yi1mcy10ZXN0ZXIuMjAyNTA5MTkxODUzMDI3MjY0NTc1OTAuZXJvZnNfY29t
cGFjdC5DRzQvbWFzdGVyCj4gPEU+IGVyb2ZzOiBpbnZhbGlkIHZvbHVtZSBsYWJlbAo+IFRyeSAn
bWtmcy5lcm9mcyAtLWhlbHAnIGZvciBtb3JlIGluZm9ybWF0aW9uLgo+IG1rZnMuZXJvZnMgMS44
LjEwCj4gRkFJTCBlcm9mc190ZXN0IChleGl0IHN0YXR1czogMSkKPgo+Cj4KPiB3aGljaCBhcyBl
cnJvciBpbmRpY2F0ZXMsIHRoZXJlIGlzIHNvbWV0aGluZyB3cm9uZyB3aXRoIHRoZSBsYWJlbC4g
TGFiZWwgaXMgbm90IEFTQ0lJIHdoaWNoIGlzIHBlcmhhcHMgaW50ZW5kZWQuCj4KPiBJcyB0aGlz
IGEga25vd24gaXNzdWU/Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
