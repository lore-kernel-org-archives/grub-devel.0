Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22F02CCFA13
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 02:56:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvaz-0001uy-Gz; Sat, 08 Nov 2025 21:56:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvax-0001s9-Cz
 for grub-devel@gnu.org; Sat, 08 Nov 2025 21:55:59 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvav-0004wg-Mo
 for grub-devel@gnu.org; Sat, 08 Nov 2025 21:55:59 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-b5a8184144dso256439466b.1
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 18:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762656956;
 x=1763261756; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=pVMT1fq31hxmhu8Vck1DQFrsTaTxg/Nc01jiJrKn4WM=;
 b=aRbRZRAE8fMFeLX5kLAUhBSQ5VH1nEcCrZAZiY+8Z9O/mhqf8zZsrxPeG+8ymJvIMq
 XG0MOM6jzJO6X8Wux/2+rttpi5M24UO6HYY4qxY89xbKntUaNvYa0NfK5lqVmWKt9lRq
 CgvmZxSRLGuqzElhjtaPPYDJpDVN7tDR8YQGabot4so9AtrYcH7EynqL2TNOa+JhlGaO
 /2J8WFO1cR5aR9naG4xCY2RerhwcTRiQn9w/DBLI+UETJL28k2OWN73OlBJOCPiSHtgm
 ySfj4hfRegXwhxkBf41s8l3yD+tfBPVS4REL/+oCIWRh5jFBkqm/9S6komgIP+L/Lq5H
 f7Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762656956; x=1763261756;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=pVMT1fq31hxmhu8Vck1DQFrsTaTxg/Nc01jiJrKn4WM=;
 b=DyNIyKAi178hzXvgXEal4EZkFzegiZGink+REFg8M2fHvBnOlgNvFb7uOY3FKk/gbJ
 U6kmeuGcOKu02Q9O6UuYiWAlAriWXG2ggAsmcEnvCcVmA3HWMKgxjniu9rQi3PXuZoaV
 TPx1xzFEGcQ4D+nlygl+oxQZjQZ8rJ55QZ8yoZlrShxfG1GZd4B0JXFx58AXr/50olqP
 YcGY5PJyF/MgDcnIW9AbqkG5fmw7iTqvUIHkK4sgFbyqQJ0ZDGi7mIavTNa2ompoN8ZH
 Qanxy1vBqNOu4zoNCX4Urhn0M2ItzJwHmRtBCp+XsuN3lo+h2QZOCVJanuemp3VI2Hhy
 zx5g==
X-Gm-Message-State: AOJu0YyTThiQyc1LP8o6xzZQoOgQ73U5eFghIyUqQPCcpfMKNop6Msbq
 SfwKa6nSMpWZvYMFU+Or2nxNj7QSvfmU1uVLYYWSCU+kDHtTl1awBus95PgbS5cw7AJcLuVz9Xe
 FbiY=
X-Gm-Gg: ASbGncsLzI6P1Hq09U4DVsI1wfZru/Eo/wBh4TtCLgfTsp5S8cAKafW4aymivXZfjRn
 3j4UWberIsFQu+ovWPYt4hrkZlGnY4VkwHBsaaTdn37TPiEBdIYDRbxVzhYLtQGoHdzm1HMTH2/
 CJoWluNNvdYz2tcZin8uNyJkAbZDsEmf2YQekMlip+0NeFvv5nrzV7Eoh6742oNIcmmOAw+gv2V
 WMA4d1C8cU82reYeTwiG72ohJhDaAz+taAlEUuppoBnsWQOJYnPyX67LOaYVZFfD2elNuFugW3N
 /rD4iNGnxR/9voqoPfNHWz+PtJ4FdPvn7u2Sv1FpyHn4n3WbZEruJbFBydwyU4GaFqiKXQZ2eOS
 JR5AmR2C1rT2X+8AS+5TESDn2zQaPN/qjtejmX3mx8CQi0+ED65J1mS5alaLe+408CLkyWEbVVH
 a/WzgjyMsgnYYtmWev7js=
X-Google-Smtp-Source: AGHT+IH9zaxOxylB6GbZCLe7R1kuIbrCVjq2sb2gbD99zCS1oU3G3D+TXhboL1MhVbtEMLK7taubaA==
X-Received: by 2002:a17:907:2d28:b0:b3c:a161:684c with SMTP id
 a640c23a62f3a-b72e02b306amr383569466b.2.1762656955964; 
 Sat, 08 Nov 2025 18:55:55 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbc9656sm695489366b.7.2025.11.08.18.55.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 18:55:55 -0800 (PST)
Date: Sat, 8 Nov 2025 20:55:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 daniel.kiper@oracle.com, lsandova@redhat.com
Subject: Re: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
In-Reply-To: <20251107034141.578535-2-adhamilt@gmail.com>
References: <20251107034141.578535-1-adhamilt@gmail.com>
 <20251107034141.578535-2-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=development@efficientek.com; helo=mail-ej1-x632.google.com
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

T24gVGh1LCAgNiBOb3YgMjAyNSAyMTo0MTozNyAtMDYwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3du
IHRlc3Qgc2NyaXB0LiBBZGQgYSBjaGVjawo+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2Vl
IGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiBvbiB0aGUgaG9zdCBzdXBwb3J0cyAienN0
ZCIgY29tcHJlc3Npb24gYmVmb3JlIHJ1bm5pbmcgdGhlCj4gdGVzdCBhbmQgc2tpcCB0aGUgdGVz
dCBpZiBub3QuIEl0IHNlZW1zIGF0IGxlYXN0IHNvbWUKPiB6ZnMtZnVzZSBiaW5hcmllcyBkbyBu
b3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3VycmVudAo+IHRlc3Qgd2lsbCBm
YWlsIGluIHRoYXQgY2FzZS4gU3BsaXR0aW5nIGludG8gYSBuZXcgZmlsZSB3aWxsIGF2b2lkCj4g
bWFza2luZyBvdGhlciB0ZXN0IGZhaWx1cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4K
PiAKPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4K
PiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAt
LS0KPiAgLmdpdGlnbm9yZSAgICAgICAgICAgICB8ICAxICsKPiAgTWFrZWZpbGUudXRpbC5kZWYg
ICAgICB8ICA2ICsrKysrKwo+ICB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgIHwgIDEgLQo+ICB0ZXN0
cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4g
IDQgZmlsZXMgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ICBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+IAo+IGRpZmYgLS1naXQgYS8u
Z2l0aWdub3JlIGIvLmdpdGlnbm9yZQo+IGluZGV4IDUyNGYyZTZkMC4uNjdhZDJkMjZkIDEwMDY0
NAo+IC0tLSBhLy5naXRpZ25vcmUKPiArKysgYi8uZ2l0aWdub3JlCj4gQEAgLTI4MywzICsyODMs
NCBAQCB3aWR0aHNwZWMuYmluCj4gIC94ZnNfdGVzdAo+ICAveHpjb21wcmVzc190ZXN0Cj4gIC96
ZnNfdGVzdAo+ICsvemZzX3pzdGRfdGVzdAo+IGRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRl
ZiBiL01ha2VmaWxlLnV0aWwuZGVmCj4gaW5kZXggOTE3MjBlNjI3Li43YjkxYzBiNjEgMTAwNjQ0
Cj4gLS0tIGEvTWFrZWZpbGUudXRpbC5kZWYKPiArKysgYi9NYWtlZmlsZS51dGlsLmRlZgo+IEBA
IC05MTQsNiArOTE0LDEyIEBAIHNjcmlwdCA9IHsKPiAgICBjb21tb24gPSB0ZXN0cy96ZnNfdGVz
dC5pbjsKPiAgfTsKPiAgCj4gK3NjcmlwdCA9IHsKPiArICB0ZXN0Y2FzZSA9IG5hdGl2ZTsKPiAr
ICBuYW1lID0gemZzX3pzdGRfdGVzdDsKPiArICBjb21tb24gPSB0ZXN0cy96ZnNfenN0ZF90ZXN0
LmluOwo+ICt9Owo+ICsKPiAgc2NyaXB0ID0gewo+ICAgIHRlc3RjYXNlID0gbmF0aXZlOwo+ICAg
IG5hbWUgPSBjcGlvX3Rlc3Q7Cj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc190ZXN0LmluIGIvdGVz
dHMvemZzX3Rlc3QuaW4KPiBpbmRleCBlMWNiNzY2YTUuLmNkNTQ3YjRkMiAxMDA2NDQKPiAtLS0g
YS90ZXN0cy96ZnNfdGVzdC5pbgo+ICsrKyBiL3Rlc3RzL3pmc190ZXN0LmluCj4gQEAgLTE5LDcg
KzE5LDYgQEAgZmkKPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCj4gICJA
YnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAo+ICAiQGJ1aWxkZGlyQC9ncnViLWZz
LXRlc3RlciIgemZzX3psZQo+IC0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQK
PiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejMKPiAgIkBidWlsZGRpckAv
Z3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejIKPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIi
IHpmc19yYWlkego+IGRpZmYgLS1naXQgYS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVzdHMv
emZzX3pzdGRfdGVzdC5pbgo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAw
Li4xYjhhMjAyMTIKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5p
bgo+IEBAIC0wLDAgKzEsMzAgQEAKPiArIyFAQlVJTERfU0hFQkFOR0AKPiArCj4gK3NldCAtZQo+
ICsKPiAraWYgWyAieCRFVUlEIiA9ICJ4IiBdIDsgdGhlbgo+ICsgIEVVSUQ9YGlkIC11YAo+ICtm
aQo+ICsKPiAraWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KPiArICAgZXhpdCA5OQo+ICtmaQo+
ICsKPiAraWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiArICAgZWNobyAi
enBvb2wgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiArICAgZXhpdCA3Nwo+ICtm
aQo+ICsKPiAraWYgISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCj4gKyAgIGVjaG8g
InpmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ICsgICBleGl0IDc3Cj4gK2Zp
Cj4gKwo+ICsjIElmIE9wZW5aRlMgaXMgbm90IGluc3RhbGxlZCAob25seSB6ZnMtZnVzZSBmb3Ig
ZXhhbXBsZSkgdGhlbgo+ICsjIHNraXAgWlNURCBjb21wcmVzc2lvbiB0ZXN0aW5nLgoKVGhpcyBp
cyBraW5kIG9mIG1pc2xlYWRpbmcgYXMgYSBjb21tZW50LiBJdHMgcmVhbGx5LCAiSWYgdGhlIFpG
UwppbXBsZW1lbnRhdGlvbiBkb2VzIG5vdCBzdXBwb3J0IFpTVEQgY29tcHJlc3Npb24sIGZvciBl
eGFtcGxlIHpmcy1mdXNlLAp0aGVuIGZhaWwgZWFybHkuIiBPcGVuWkZTIGp1c3QgaGFwcGVucyB0
byBiZSB0aGUgb25seSBaRlMKaW1wbGVtZW50YXRpb24gdGhhdCBjdXJyZW50bHkgc3VwcG9ydHMg
WlNURCBjb21wcmVzc2lvbi4gQW5kIHRoaXMgbWlnaHQKbm90IGV2ZW4gYmUgdHJ1ZSwgZG8gU29s
YXJpcyBpbXBsZW1lbnRhdGlvbnMgc3VwcG9ydCBaU1REPyBBIHF1aWNrCnNlYXJjaCBzdWdnZXN0
cyB5ZXMuIE5vdyBydW5uaW5nIHRlc3RzIGlzIG9ubHkgb2ZmaWNpYWxseSBvbiBEZWJpYW4gKGFz
Cm9mIG5vdyksIGJ1dCBJIGRvbid0IHRoaW5rIHRoaXMgY29tbWVudCBuZWVkcyB0byB0YWtlIHRo
YXQgYXMgYW4KYXNzdW1wdGlvbi4KCj4gK2lmICEgemZzIGdldCAyPiYxIHwgZ3JlcCAtRiAiY29t
cHJlc3Npb24iIHwgZ3JlcCAtRiAienN0ZCI7IHRoZW4KPiArICAgZWNobyAiemZzIHpzdGQgY29t
cHJlc3Npb24gbm90IHN1cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgo+ICsgICBleGl0
IDc3CgpUaGVzZSBzaG91bGQgYmUgcmV2ZXJ0ZWQgdG8gcmV0dXJuIDk5LiBJIGV4cGxhaW5lZCBp
biBhIHJlcGx5IHRvIHRoZSB2NApwYXRjaC4gQXBvbG9naXplIGZvciBub3QgY2F0Y2hpbmcgdGhp
cyBzb29uZXIuCgpHbGVubgoKPiArZmkKPiArCj4gKyJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVy
IiB6ZnNfenN0ZAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
