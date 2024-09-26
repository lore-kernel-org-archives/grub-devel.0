Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34496CDE03D
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 22:21:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stwrN-0005UD-3s; Thu, 26 Sep 2024 18:21:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1stwrL-0005Tx-Oz
 for grub-devel@gnu.org; Thu, 26 Sep 2024 18:21:15 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1stwrJ-0007bZ-L8
 for grub-devel@gnu.org; Thu, 26 Sep 2024 18:21:15 -0400
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-4581e0ed0f2so21250571cf.1
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 15:21:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727389272;
 x=1727994072; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=UExp175xQXd8clhGKyRp9Kf0if6i82kfZhBgp8vBQVA=;
 b=oGgsbsXyDGfh/Op8T8uqhr5USwwoYKvqEpE8tZepyz4Y0qrHjbAxrgo2vhQDYDyCBb
 o7d323wIJ/P2i90UbX58n+8QyW0+jIlo5NavaH2TmUtwxzOm9AVqkwQvpc+C6pXTUpC1
 hYhX04DnVvOVDG/Wrp8epZwg/IxdrSW/buCa9H/3W6+jTo48f3a2NIaJFhN9p6ILWg01
 hyrA9m5qiLjqgpGGk4MLvNnqy2xyVukcaZZTbYInQeVjzqyVNKCS8UfGKv1NZboX+fjW
 NtRC1pHUQiQ+Ne2XIYCtEMGqnhAxiIOlUIwQuRBJKtR3bREewPQPb3Kcagy9As9HBGhm
 2zLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727389272; x=1727994072;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=UExp175xQXd8clhGKyRp9Kf0if6i82kfZhBgp8vBQVA=;
 b=bk/07LLOfAn99wATZA4AaOYbyi6hLQM5ewe7LO67si2R8K2EzUJw0b8UUkzAdS9mgW
 KWiJ0JOhZqXulJkiTbyCYERHLLeE3c7/stlmud6NxDgzgu8L1BZ/zPxExGUgNONLL03Z
 76b1RVPCgWBdp2h6QpOp2xM9T13MRQVZlaA8pscbf2xT4ChWPcPPB9rbr6zdgNPG0tpQ
 q5rhKJ4/LNoVBJpnX+sJiSzwccJT+RVOGoumQXCBxZh4xXBKKdp45LpWxam9MZ8IPQhE
 rxG3zpkGknPt+/jvlqXvQqOeEjnIa+1TZWkmS7GntC5hi0L76eB9E4WBPCoE2NxQAHVi
 YC+g==
X-Gm-Message-State: AOJu0YywjJ681xGSCoWHex5SPFqHwNuIJEYzf+QFI5PtRxNNt6EeIDq4
 4oDLmTVMnSjJ8viFc64bYO1PiQmwiOCE7Pmu8FEbzzjbZekiPwt7vGW2/dDPYg==
X-Google-Smtp-Source: AGHT+IF5gcAhn9chpTWNjvccOI69URSgtjG5Kb9v8CmK1Z16edQI/NOBx8SNBlhzDEJN8X09oy0xmg==
X-Received: by 2002:a05:622a:64f:b0:458:2222:a7a2 with SMTP id
 d75a77b69052e-45c9ec76549mr24875041cf.6.1727389272225; 
 Thu, 26 Sep 2024 15:21:12 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-45c9f364c70sm2569171cf.97.2024.09.26.15.21.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Sep 2024 15:21:11 -0700 (PDT)
Date: Thu, 26 Sep 2024 17:21:05 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
Message-ID: <20240926172105.6e769fdd@crass-HP-ZBook-15-G2>
In-Reply-To: <311030729333650288@scdbackup.webframe.org>
References: <20240926141926.53dd7ae0@crass-HP-ZBook-15-G2>
 <311030729333650288@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001,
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

T24gVGh1LCAyNiBTZXAgMjAyNCAyMjo0NDoyMCArMDIwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IGkgd3JvdGU6Cj4gPiA+IEkgbWVhbndo
aWxlIGZvcmdvdCB3aHkgaSBwcm9wb3NlZAo+ID4gPiA+ICsgICAgdW5zZXQgVE1QRElSCj4gPiA+
IGJ1dCB0aGVyZSB3YXMgc29tZSB0aGVvcmV0aWNhbCByZWFzb24gZm9yIHRoaXMgLi4uCj4gCj4g
R2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiBNeSBndWVzcyB3YXMgdGhhdCB5b3Ugd2FudGVkIHRv
IHVuZXhwb3J0IFRNUERJUi4KPiAKPiBZZXMuIFRoZSByZWFzb24gd2FzIHRoYXQgaSB3YW50ZWQg
dG8gbGltaXQgdGhlIGVmZmVjdCBvZiBleHBvcnRpbmcgdG8KPiB0aGUgcnVuIG9mIGdydWItc2hl
bGwtbHVrcy10ZXN0ZXIsIGp1c3QgaW4gY2FzZSB0aGF0IGFueSBmdXJ0aGVyIGNvZGUKPiBkb2Vz
IG5vdCBleHBlY3QgZXhwb3J0ZWQgVE1QRElSLgoKSSB0aGluayBpdHMgZmluZSBpbiB0aGlzIGNh
c2UuIEJ1dCBtaWdodCBiZSBnb29kIGZvciBmdXR1cmUgcHJvb2ZpbmcuCkknbGwgdGhpbmsgYWJv
dXQgaXQuCgo+IAo+IAo+ID4gPiAgIExVS1MyIHRlc3Qgd2l0aCBhcmdvbjIgcGJrZGY6IFhGQUlM
Cj4gCj4gPiBYRkFJTCBtZWFucyAiZXhwZWN0ZWQgZmFpbCIsIHNvIGl0cyBva2F5Lgo+IAo+IEJ1
dCB3aHkgZG9lc24ndCBpdCBjbGVhbiB1cCB0aGVuID8KClRoaXMgd2FzIGFuIG92ZXJzaWdodC4g
U28gZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBjbGVhbnMgdXAgYWZ0ZXIKaXRzZWxmLCBpZiBpdCBy
ZXR1cm5zIHN1Y2Nlc3MuIGdydWJfY21kX2NyeXB0b21vdW50IGhhcyBhIHRlc3QgdGhhdApleHBl
Y3RzIGZhaWx1cmUuIEJ1dCBncnViLXNoZWxsLWx1a3MtdGVzdGVyIGRvZXNuJ3Qga25vdyB0aGF0
IHRoaXMgaXMKYW4gZXhwZWN0ZWQgZmFpbHVyZSBhbmQgc2hvdWxkIGNsZWFudXAgYW5kIGdydWJf
Y21kX2NyeXB0b21vdW50IGRvZXNuJ3QKZXZlciBjbGVhbnVwIGFmdGVyIGdydWItc2hlbGwtbHVr
cy10ZXN0ZXIuIFBlcmhhcHMKZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBzaG91bGQgYmUgcGFzc2Vk
IGEgcGFyYW1ldGVyIHRvIGluZGljYXRlCmV4cGVjdGVkIGZhaWx1cmUgKGVnLiAtLXhmYWlsKS4g
SGF2ZSBhbnkgb3RoZXIgaWRlYXM/CgpHbGVubgoKPiBUaGlzIHBhcnRpY3VsYXIgc3ViLXRlc3Qg
bGVhdmVzIG5vdCBvbmx5IHRoZSBlbXB0eSAuL21udCBmaXJlY3RvcnkgYnV0Cj4gYWxzbyBhIDIw
IE1CIGRldmljZSBpbWFnZSAoPykgYW5kIHNvbWUgc21hbGwgZGF0YSBmaWxlcy4KPiAKPiBBbGwg
b3RoZXIgc3ViLXRlc3RzIG9mIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50IGxlYXZlIGEgbmVh
dGx5IGVtcHR5Cj4gZGlyZWN0b3J5IHdoaWNoIGdydWJfY21kX2NyeXB0b21vdW50IGNhbiBybWRp
ciBhZnRlciB0aGUgc3ViLXRlc3QgaXMgZG9uZS4KPiAKPiAKPiBIYXZlIGEgbmljZSBkYXkgOikK
PiAKPiBUaG9tYXMKPiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
