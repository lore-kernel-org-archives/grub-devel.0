Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71480C83F2C
	for <grub-devel@archiver.kernel.org>; Mon,  4 Sep 2023 19:24:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qdFBU-0007u2-S3; Mon, 04 Sep 2023 15:24:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFBS-0007s0-TN
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:24:26 -0400
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFBQ-00051e-AM
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:24:26 -0400
Received: by mail-vs1-xe2c.google.com with SMTP id
 ada2fe7eead31-44e86f3e4b6so371345137.0
 for <grub-devel@gnu.org>; Mon, 04 Sep 2023 12:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693855463;
 x=1694460263; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=9jCVgcdaO/VEZVQtT1+HHXacyL1mn5UydbZdSUpZAiA=;
 b=eqjM0SJyMMNdrHqOBMeyGgAsSSnQm37t7rh97c+QckmPyrrKBcM/d9MBVE0f4nnm/p
 0k1XI8jVuFk0Vh5tWJUs6J3qfMfU6e+GkcEnYjfZQQ55qeKO3TL8ziJ/0v9ERqSIj9QT
 OzS54tL4wBX+t210BLQDGRjygKIZ8PRozf7bk0St7JRDygtJaOYEmOc2bd/PuMa5naeB
 CtPgQqflmoS9v8U2BAU+LhrlTCcI6hkAnjr4oR1tbfsJ+MfXL3HGo1mFmuNHYSaay5AE
 6+NtC+vqnF8lXkVtauUo0cZbOtt4gpIhPfU2LwoOEFnnyh9vl/xXGapQXL4cCl+8LfbU
 F2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693855463; x=1694460263;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9jCVgcdaO/VEZVQtT1+HHXacyL1mn5UydbZdSUpZAiA=;
 b=P0mQSrUJMgAt9NJ5wHH3UVpVqNEMeSR3DyJg/0o4H7KHBNhK+8wqgaAgjQie62KU0V
 4JEfh6NpXEC+7O16leo9EXUcBbrhsDfwvIo9eNo0IQUwaTqCqLmsPtUB6bqN6997+wDs
 cpPGCDH1LtEGNL1rnfmfALCQTQ3fSJ1VgSrlNRW6sVrJN8HJ7NFe3LRLb2as+mIK6Ray
 jeZ8PvvI9s11RI7tqrNNXi8F+pP/gSiISEcMZTjz6Z6ntQ4VqQOwCCYM1M8kymyEj62C
 7oIxSqJFpqDvhvLNosepw91yxWJpcwfB8yjK2J6xDgRmiq90Ko0b89TGQ30zhZ3GJ+Q1
 JKmg==
X-Gm-Message-State: AOJu0YxPKWmdGTjMg+HffwdbClZdQRb7iNrl1h7tVQkuAb5ic34VCVhP
 Mk09NA++68KmviFjXZWT4mVbKcvjJg9x3sAM1Go=
X-Google-Smtp-Source: AGHT+IGd8IxWD8WLovsO+dUh+Y7kO1hl4JloTZkfKHBw1rBSJHtuE3H2WAB11gan1mogaDl3ZXy0qw==
X-Received: by 2002:a05:6102:11e2:b0:44e:828d:ce7f with SMTP id
 e2-20020a05610211e200b0044e828dce7fmr5646362vsg.21.1693855462769; 
 Mon, 04 Sep 2023 12:24:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o7-20020ab05447000000b007949e5163f2sm1827007uaa.23.2023.09.04.12.24.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Sep 2023 12:24:22 -0700 (PDT)
Date: Mon, 4 Sep 2023 14:24:16 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-shell: Enable RNG device to better test
 stack smashing
Message-ID: <20230904142416.06e1f7b6@crass-HP-ZBook-15-G2>
In-Reply-To: <20230902182816.7lw6zvyv6xouo3t4@tomti.i.net-space.pl>
References: <20230901045056.3461179-1-development@efficientek.com>
 <20230902182816.7lw6zvyv6xouo3t4@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2c;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2c.google.com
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

T24gU2F0LCAyIFNlcCAyMDIzIDIwOjI4OjE2ICswMjAwCkRhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cgo+IE9uIFRodSwgQXVnIDMxLCAyMDIzIGF0IDExOjUwOjU2UE0g
LTA1MDAsIEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gSW4gY2VydGFpbiBmaXJtd2FyZXMsIGVn
LiBPVk1GLCB0aGUgUk5HIHByb3RvY29sIGlzIG5vdCBlbmFibGVkIHVubGVzcwo+ID4gdGhlcmUg
aXMgYW4gUk5HIGRldmljZS4gV2hlbiBub3QgZW5hYmxlZCwgR1JVQiBmYWlscyB0byBpbml0aWFs
aXplIHRoZQo+ID4gc3RhY2sgZ3VhcmQgd2l0aCByYW5kb20gYnl0ZXMuIEZvciB0ZXN0aW5nLCB0
aGlzIGlzIG5vdCBhIGJpZyBpc3N1ZSwgYnV0Cj4gPiB0aGVyZSBoYXZlIGJlZW4gYnVncyBmb3Vu
ZCBpbiB0aGUgaW5pdGlhbGl6YXRpb24uIFNvIHR1cm4gdGhpcyBvbiBmb3IgRUZJCj4gPiBwbGF0
Zm9ybXMgdG8gY2F0Y2ggYW55IHJlZ3Jlc3Npb25zLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gCj4gUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gCj4gPiAtLS0KPiA+
IFRoaXMgcGF0Y2ggd2lsbCBwb3RlbnRpYWxseSBjYXVzZSBhIGxvdCBvZiBmYWlsdXJlcyBvbiBF
RkkgcGxhdGZvcm1zCj4gPiBiZWNhdXNlIG9mIGEgYnVnIGluIHN0YWNrIHNtYXNoaW5nIGluaXRp
YWxpemF0aW9uLCB3aGljaCB0aGUgbGlzdCBoYXMKPiA+IGJlZW4gbm90aWZpZWQgb2YuIFRoaXMg
cGF0Y2ggaXMgaW4gcGFydCBtZWFudCB0byBleGVyY2lzZSB0aGF0IGJ1ZyBhbmQKPiA+IGFsbG93
cyBzdWNjZXNzZnVsIHRlc3QgcnVucyB3aGVuIHRoYXQgYnVnIGlzIGZpeGVkLgo+IAo+IEkgd2ls
bCByZXZpZXcgdGhlIHBhdGNoIG1lbnRpb25lZCBhYm92ZSBhbmQgdGhlbiBwdXNoIGJvdGggcGF0
Y2hlcwo+IHRvZ2V0aGVyIHRvIG5vdCBicmVhayB0ZXN0cyBhdCB0aGlzIHBvaW50LgoKU291bmRz
IGdvb2QuIEFsc28ga2VlcCBpbiBtaW5kIHRoYXQgdGhlcmUgc2hvdWxkIHByb2JhYmx5IGJlIHNv
bWUKdGhvdWdodCBnaXZlbiB0byBvdGhlciBpbXBsZW1lbnRhdGlvbnMgb2YgdGhlIHN0YWNrIHNt
YXNoaW5nIGZpeC4gVGhlCm9uZSBwcm9wb3NlZCBqdXN0IGRpc2FibGVzIGl0IGZvciBncnViX2Vm
aV9pbml0KCksIGJ1dCBpdCBzaG91bGQgYmUKY29uc2lkZXJlZCB3aGV0aGVyIHdlIGRvIHdhbnQg
dGhpcyBmdW5jdGlvbiBjb3ZlcmVkIGJ5IHRoZSBwcm90ZWN0aW9uLgoKR2xlbm4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
