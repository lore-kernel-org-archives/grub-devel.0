Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE4E5CA0EFA
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 05:10:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqlwh-0006PL-2U; Tue, 26 Aug 2025 01:10:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uqkP5-0002Pi-7c
 for grub-devel@gnu.org; Mon, 25 Aug 2025 23:31:23 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uqkOv-0005uD-Pm
 for grub-devel@gnu.org; Mon, 25 Aug 2025 23:31:22 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-61c325a4d83so3844574a12.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 20:31:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1756179065;
 x=1756783865; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=2NdKfi2ZAxQae6/RsZj7pCvF7R6C8rnLiayW1JFJfYo=;
 b=u0uH6xphHYsJgfeCD9iOjNSywNIoIINsQNX8et9TFkKwliKk3Reyr+oJp5LAm9G5Yc
 z03i8NQPaBB62BAA8nr4NN7fXRqkVHbGDgP2Dn/Ihzi6U8rymuogiBkZR9i8xYAXYkUV
 mcabD1nczMjUGcmv5DVm6cfiar+OIt0SrYJ+WqlcXEUamaiErSIRXOiGCIwBHEJw9NFi
 /+iBbeT3mPXmJUfcM3Pi5gE2t8Yj7CVo03s1i7Fk+pmbUGO9X/RPLaI5Pw0hnZLUfA+Q
 IJ3o/cIquMLmQU74A84wels872mGLDIMuc09x43tm4vSFfQnFZjX4MBy43GBNUOG4oAK
 G/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756179065; x=1756783865;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2NdKfi2ZAxQae6/RsZj7pCvF7R6C8rnLiayW1JFJfYo=;
 b=ATavtcTEzig+h/hkR2pZLBCGLAKcZHBSxh1sWwKHwMllxIEbaCDMGh24vbSIQa5OMY
 r2ne4w9tGyyyGYBYh5uh1sZi7PfPZokwvCJ0A3tj38b5J4MrEY7joEOqe6wKCM3G2J1E
 Dy64/a+81BeZmIim2u/hIfel453OjzX0vC4A3l4yXeYcJtj1ENUPDTd4BzZPcJuCkB8k
 jbHCWuENi18tRoVVMgQSVGyZ+Co5nPDcDFd18AgwoliolBCEorwY0Z1FjjPkrrX6LCtP
 wHDjFLWrb2Da43Y8b78NP6xexuhJcjwmITJKCbeYFx7LbuXC7cw4I/0e+meJSRjpVWs+
 VcBw==
X-Gm-Message-State: AOJu0Yz5xVeFDmRuHZvWoKmab1/cXBbKN5rvvwfjAfJHM2A2VYm9TW4j
 4xknJ4KHyHoaLLNEbq60fsiA1r1Y2YQv33TRYsv9bo41oNcIicIkoKLmh3I36I6ILA==
X-Gm-Gg: ASbGncsCrPtzXxTZEyoxzUzIHVQW1qApgcvdmVepNzKB/XaCii5dV0daHOymswWrc3i
 gSvLXwwPVZs187RCXjcpEmp76GCBjt8j/cGtzEWzXQeA61DfXG2yUutXGmk9bn4yfgHlSTGdumb
 wfizuPSqLUy69JVJA0TtZeFDxADpm5OyfZ2fHK3B2tET+oLqsd+4c2VUpDrXaKEM6NKquDEKiL5
 SgqUxhC6NS7iWidvg0advKLvneUILtNri6M6tpcruqBALVcTRX0vhogn/uC116ogjsMEIEzE1e/
 uRMmrY3MielvuFA8pxfnOXP3UNwawXSG8OAjDZvVIQvR9lyNxzhnMWoQOXmIxtQ7kNOoKmmr238
 r6Tv+qmaA+lT+N/ArgoWX1OiAznEQHHYaldACsJC4Kg==
X-Google-Smtp-Source: AGHT+IGT2Nh6/Yi27IekwfZNoEWqHUOu4VylmTklF3BRjxUFdGfIUTmOhIsFIqsEaI3XIbbcsBrh7Q==
X-Received: by 2002:a05:6402:50c7:b0:61c:8728:360 with SMTP id
 4fb4d7f45d1cf-61c87280991mr2284288a12.21.1756179064522; 
 Mon, 25 Aug 2025 20:31:04 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-61c3174f6f6sm5921902a12.51.2025.08.25.20.31.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 20:31:04 -0700 (PDT)
Date: Mon, 25 Aug 2025 22:30:46 -0500
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com
Subject: Re: [PATCH v2 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20250825223046.0d5b4f54@crass-HP-ZBook-15-G2>
In-Reply-To: <20250826002826.51477-2-adhamilt@gmail.com>
References: <20250826002826.51477-1-adhamilt@gmail.com>
 <20250826002826.51477-2-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=development@efficientek.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 26 Aug 2025 01:10:04 -0400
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

T24gTW9uLCAyNSBBdWcgMjAyNSAxOToyODoyNCAtMDUwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3du
IHRlc3Qgc2NyaXB0LiBBZGQgYSBjaGVjawo+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2Vl
IGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiBvbiB0aGUgaG9zdCBzdXBwb3J0cyAienN0
ZCIgY29tcHJlc3Npb24gYmVmb3JlIHJ1bm5pbmcgdGhlCj4gdGVzdCBhbmQgc2tpcCB0aGUgdGVz
dCBpZiBub3QuIEl0IHNlZW1zIGF0IGxlYXN0IHNvbWUgemZzLWZ1c2UKPiBiaW5hcmllcyBkbyBu
b3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3VycmVudCB0ZXN0Cj4gd2lsbCBm
YWlsIGluIHRoYXQgY2FzZS4gU3BsaXR0aW5nIGludG8gYSBuZXcgZmlsZSB3aWxsIGF2b2lkCj4g
bWFza2luZyBvdGhlciB0ZXN0IGZhaWx1cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4K
PiAKPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
PiAtLS0KPiAgLmdpdGlnbm9yZSAgICAgICAgICAgICB8ICAxICsKPiAgTWFrZWZpbGUudXRpbC5k
ZWYgICAgICB8ICA2ICsrKysrKwo+ICB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgIHwgIDEgLQo+ICB0
ZXN0cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Cj4gIDQgZmlsZXMgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ICBj
cmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+IAo+IGRpZmYgLS1naXQg
YS8uZ2l0aWdub3JlIGIvLmdpdGlnbm9yZQo+IGluZGV4IDUyNGYyZTZkMC4uNjdhZDJkMjZkIDEw
MDY0NAo+IC0tLSBhLy5naXRpZ25vcmUKPiArKysgYi8uZ2l0aWdub3JlCj4gQEAgLTI4MywzICsy
ODMsNCBAQCB3aWR0aHNwZWMuYmluCj4gIC94ZnNfdGVzdAo+ICAveHpjb21wcmVzc190ZXN0Cj4g
IC96ZnNfdGVzdAo+ICsvemZzX3pzdGRfdGVzdAo+IGRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGls
LmRlZiBiL01ha2VmaWxlLnV0aWwuZGVmCj4gaW5kZXggMDM4MjUzYjM3Li43MDNlOGMwOGQgMTAw
NjQ0Cj4gLS0tIGEvTWFrZWZpbGUudXRpbC5kZWYKPiArKysgYi9NYWtlZmlsZS51dGlsLmRlZgo+
IEBAIC05MTEsNiArOTExLDEyIEBAIHNjcmlwdCA9IHsKPiAgICBjb21tb24gPSB0ZXN0cy96ZnNf
dGVzdC5pbjsKPiAgfTsKPiAgCj4gK3NjcmlwdCA9IHsKPiArICB0ZXN0Y2FzZSA9IG5hdGl2ZTsK
PiArICBuYW1lID0gemZzX3pzdGRfdGVzdDsKPiArICBjb21tb24gPSB0ZXN0cy96ZnNfenN0ZF90
ZXN0LmluOwo+ICt9Owo+ICsKPiAgc2NyaXB0ID0gewo+ICAgIHRlc3RjYXNlID0gbmF0aXZlOwo+
ICAgIG5hbWUgPSBjcGlvX3Rlc3Q7Cj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc190ZXN0LmluIGIv
dGVzdHMvemZzX3Rlc3QuaW4KPiBpbmRleCAwZDBhNTdmN2QuLjU4Y2MyNWIyMiAxMDA2NDQKPiAt
LS0gYS90ZXN0cy96ZnNfdGVzdC5pbgo+ICsrKyBiL3Rlc3RzL3pmc190ZXN0LmluCj4gQEAgLTE5
LDcgKzE5LDYgQEAgZmkKPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCj4g
ICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAo+ICAiQGJ1aWxkZGlyQC9ncnVi
LWZzLXRlc3RlciIgemZzX3psZQo+IC0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pz
dGQKPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejMKPiAgIkBidWlsZGRp
ckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejIKPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0
ZXIiIHpmc19yYWlkego+IGRpZmYgLS1naXQgYS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVz
dHMvemZzX3pzdGRfdGVzdC5pbgo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAw
MDAwLi4xYjhhMjAyMTIKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvdGVzdHMvemZzX3pzdGRfdGVz
dC5pbgo+IEBAIC0wLDAgKzEsMzAgQEAKPiArIyFAQlVJTERfU0hFQkFOR0AKPiArCj4gK3NldCAt
ZQo+ICsKPiAraWYgWyAieCRFVUlEIiA9ICJ4IiBdIDsgdGhlbgo+ICsgIEVVSUQ9YGlkIC11YAo+
ICtmaQo+ICsKPiAraWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KPiArICAgZXhpdCA5OQo+ICtm
aQo+ICsKPiAraWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KClVzZSBidWls
dGluIGNvbW1hbmQgLXYgaW5zdGVhZCBvZiB3aGljaC4KCj4gKyAgIGVjaG8gInpwb29sIG5vdCBp
bnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCj4gKyAgIGV4aXQgOTkKPiArZmkKPiArCj4gK2lm
ICEgd2hpY2ggemZzID4vZGV2L251bGwgMj4mMTsgdGhlbgo+ICsgICBlY2hvICJ6ZnMgbm90IGlu
c3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiArICAgZXhpdCA5OQo+ICtmaQo+ICsKPiArIyBJ
ZiBPcGVuWkZTIGlzIG5vdCBpbnN0YWxsZWQgKG9ubHkgemZzLWZ1c2UgZm9yIGV4YW1wbGUpIHRo
ZW4KPiArIyBza2lwIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4KPiAraWYgISB6ZnMgZ2V0IDI+
JjEgfCBncmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgo+ICsgICBl
Y2hvICJ6ZnMgenN0ZCBjb21wcmVzc2lvbiBub3Qgc3VwcG9ydGVkOyBjYW5ub3QgdGVzdCB6ZnMg
enN0ZC4iCj4gKyAgIGV4aXQgNzcKClRoaXMgc2hvdWxkIGV4aXQgOTkgZm9yIGhhcmQgZXJyb3Is
IHdoaWNoIG1lYW5zIHRoYXQgdGhlIHRlc3QgZmFpbGVkCmR1ZSB0byBzb21lIHJlYXNvbiB0aGF0
IHdhcyBub3QgYW4gYWN0dWFsIGZhaWx1cmUgKGVnLiBiZWNhdXNlIHRoZSB0ZXN0CmNvdWxkbid0
IGJlIHJ1biBiZWNhdXNlIG9mIHNvbWUgZW52aXJvbm1lbnRhbCByZWFzb24pLgoKR2xlbm4KCj4g
K2ZpCj4gKwo+ICsiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
