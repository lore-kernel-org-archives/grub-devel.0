Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8769CEACF9
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 23:20:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK35I-0002og-LI; Fri, 14 Nov 2025 18:20:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK351-0002ja-Gt
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:19:53 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK34z-0008FM-L8
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:19:47 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b73545723ebso413548766b.1
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 15:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763162383; x=1763767183; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Aa5qDXTZb5n4LXw7bOyoR1a/7GA/Pkf/+EHNyj+ybcs=;
 b=mvmJ5uxvhYowkezFIFRIh9ZuB1K54PMahhEuhLcpAsMEZ8gzDq0QV3iIT4ZygZGdtO
 90p8B2Fl3czKDG7tnIs03IiyQpNpprr1ZTzAF0/oBbHRZ3OSd59iC3Vh/O3W51penA7/
 fpCQ6w8YCDav8/6PJFxuT+ybtAv7kYXZPPqaCx8IyUc1UtR3wCN44QtyQA9h7FLwRPem
 zP1bH3V60Zsm7qoDc+x5xpLcsIdQDhAmxYb5xpnH0oZH7Bxi9KzxeGjgLkCbRsThINOJ
 bA3HiBsLtGCU2py8OELJhoIt2S9LHTh3IVPfFLCNTs+2GYrIKXWuZVqTwO/4QKRKgvVt
 9r7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763162383; x=1763767183;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Aa5qDXTZb5n4LXw7bOyoR1a/7GA/Pkf/+EHNyj+ybcs=;
 b=eNWetQJB+B72d+OWVYcIwnyNQBE/WKxZAmmszH9C80ZhhY5j8x2lDuU9MP1TxPA/H0
 YA2gHBmPPxeRivmM1vS2kJ7G/iflAfRbCNtlMWkNQhth4JmBIxIfbzUuSYsp8SNAyGd/
 g6au7UhF41XRAJ1dKBxvMTgbCUlxziIbjRvR17IdF0ZkHBo+vsWZckFjW/C4Yea0vOb2
 nh9MHi9u47eOIwOizZ5TXHE1tyN124oF5AJE6PyO/l9AG6Jvxh1n9tmUlmBFM4wImOnn
 e7Pd6O/37c3vhvlTEjTgMUuEQpg9NtWjxBD5LQSMQd5xbScupqadhcp4y+zU9wjuBHqD
 uSHA==
X-Gm-Message-State: AOJu0YwhXbhWq4EXFAqA6t6YKuLEVj/oxRbz7IzFYN7B1Ln8Fgpgaa3n
 VV9x87Q9AIQmHgDhI0+qT3VBC8vzTaFS7x6+Ske04anWPeSedCuZVJTVfyP9/mxV9J6t1A2nMef
 6vsFbGgHIog7RGYBLQpvtrRK+7ABMY7Q=
X-Gm-Gg: ASbGncvWa3CCST6pij52nLhehS1GtpMJ4M9fCMat8WgHIeP1PsrTJ0CVSq7VxnwkJdk
 Y0aWUuTlzlQOoqAZDqZUPHIvSP3WhOvSnLijdt0d+1fnZbOvbQB83VfdBe9iDamBe4MwKsTcU3K
 1QYs15nEezlYZyUt9aF9dA6NkhI5DviYO0/4kjKFAhd3cDMoIrW/l5g6ketUcE8QhZ6XW5fPnes
 ABULeB48QbRj7UVnjvEmlE80LFIY4Zt0wbeBvTZZpsL8p37Ficg3UaySM6k/44=
X-Google-Smtp-Source: AGHT+IETwvlAo1Bt/OSb3ehrIX6qf+RWn5K+cRpw8KJkKzbzHiazhH1SMNb9ZI2/pv+TH4s85+djk7efFuw6jyMN7CQ=
X-Received: by 2002:a17:906:dc8c:b0:b3b:b839:577b with SMTP id
 a640c23a62f3a-b7367869db2mr509536766b.12.1763162382915; Fri, 14 Nov 2025
 15:19:42 -0800 (PST)
MIME-Version: 1.0
References: <20251114010808.105002-1-adhamilt@gmail.com>
 <20251114010808.105002-2-adhamilt@gmail.com>
 <20251113233210.6afb597c@crass-HP-ZBook-15-G2>
In-Reply-To: <20251113233210.6afb597c@crass-HP-ZBook-15-G2>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 14 Nov 2025 17:19:31 -0600
X-Gm-Features: AWmQ_bkfqZmKtZgW4wYE-vFArm8140qyTXdzipGb2tmMOd-pKvIbHaRRk7utQNI
Message-ID: <CA+04=DasjCF37y3A_GSEoCB9AbOE9Uv79-QDhhw0jBx98y8cGw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] tests: Split ZFS ZSTD Test Into New File
To: development@efficientek.com
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, lsandova@redhat.com
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x631.google.com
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

T24gVGh1LCBOb3YgMTMsIDIwMjUgYXQgMTE6MzLigK9QTSBHbGVubiBXYXNoYnVybgo8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPgo+IE9uIFRodSwgMTMgTm92IDIwMjUgMTk6
MDg6MDQgLTA2MDAKPiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4gd3JvdGU6
Cj4KPiA+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3duIHRlc3Qgc2NyaXB0LiBBZGQg
YSBjaGVjawo+ID4gdG8gdGhlIG5ldyB0ZXN0IHNjcmlwdCB0byBzZWUgaWYgdGhlIHpmcyB1dGls
aXR5IGluc3RhbGxlZAo+ID4gb24gdGhlIGhvc3Qgc3VwcG9ydHMgInpzdGQiIGNvbXByZXNzaW9u
IGJlZm9yZSBydW5uaW5nIHRoZQo+ID4gdGVzdCBhbmQgZmFpbCB0aGUgdGVzdCBpZiBub3QuIEl0
IHNlZW1zIGF0IGxlYXN0IHNvbWUKPiA+IHpmcy1mdXNlIGJpbmFyaWVzIGRvIG5vdCBzdXBwb3J0
IHpzdGQgY29tcHJlc3Npb24gYW5kIHRoZSBjdXJyZW50Cj4gPiB0ZXN0IHdpbGwgZmFpbCBpbiB0
aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEgbmV3IGZpbGUgd2lsbCBhdm9pZAo+ID4gbWFza2lu
ZyBvdGhlciB0ZXN0IGZhaWx1cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4KPiA+Cj4g
PiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KPiA+
IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4g
LS0tCj4gPiAgLmdpdGlnbm9yZSAgICAgICAgICAgICB8ICAxICsKPiA+ICBNYWtlZmlsZS51dGls
LmRlZiAgICAgIHwgIDYgKysrKysrCj4gPiAgdGVzdHMvemZzX3Rlc3QuaW4gICAgICB8ICAxIC0K
PiA+ICB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrCj4gPiAgNCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCj4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rlc3QuaW4KPiA+Cj4g
PiBkaWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKPiA+IGluZGV4IDUyNGYyZTZk
MC4uNjdhZDJkMjZkIDEwMDY0NAo+ID4gLS0tIGEvLmdpdGlnbm9yZQo+ID4gKysrIGIvLmdpdGln
bm9yZQo+ID4gQEAgLTI4MywzICsyODMsNCBAQCB3aWR0aHNwZWMuYmluCj4gPiAgL3hmc190ZXN0
Cj4gPiAgL3h6Y29tcHJlc3NfdGVzdAo+ID4gIC96ZnNfdGVzdAo+ID4gKy96ZnNfenN0ZF90ZXN0
Cj4gPiBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9NYWtlZmlsZS51dGlsLmRlZgo+
ID4gaW5kZXggOTE3MjBlNjI3Li43YjkxYzBiNjEgMTAwNjQ0Cj4gPiAtLS0gYS9NYWtlZmlsZS51
dGlsLmRlZgo+ID4gKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKPiA+IEBAIC05MTQsNiArOTE0LDEy
IEBAIHNjcmlwdCA9IHsKPiA+ICAgIGNvbW1vbiA9IHRlc3RzL3pmc190ZXN0LmluOwo+ID4gIH07
Cj4gPgo+ID4gK3NjcmlwdCA9IHsKPiA+ICsgIHRlc3RjYXNlID0gbmF0aXZlOwo+ID4gKyAgbmFt
ZSA9IHpmc196c3RkX3Rlc3Q7Cj4gPiArICBjb21tb24gPSB0ZXN0cy96ZnNfenN0ZF90ZXN0Lmlu
Owo+ID4gK307Cj4gPiArCj4gPiAgc2NyaXB0ID0gewo+ID4gICAgdGVzdGNhc2UgPSBuYXRpdmU7
Cj4gPiAgICBuYW1lID0gY3Bpb190ZXN0Owo+ID4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc190ZXN0
LmluIGIvdGVzdHMvemZzX3Rlc3QuaW4KPiA+IGluZGV4IGUxY2I3NjZhNS4uY2Q1NDdiNGQyIDEw
MDY0NAo+ID4gLS0tIGEvdGVzdHMvemZzX3Rlc3QuaW4KPiA+ICsrKyBiL3Rlc3RzL3pmc190ZXN0
LmluCj4gPiBAQCAtMTksNyArMTksNiBAQCBmaQo+ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVz
dGVyIiB6ZnNfbHpqYgo+ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAo+
ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfemxlCj4gPiAtIkBidWlsZGRpckAv
Z3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCj4gPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIi
IHpmc19yYWlkejMKPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Mgo+
ID4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfcmFpZHoKPiA+IGRpZmYgLS1naXQg
YS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5pbgo+ID4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQKPiA+IGluZGV4IDAwMDAwMDAwMC4uZDU2NTRkNzYwCj4gPiAtLS0g
L2Rldi9udWxsCj4gPiArKysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4gPiBAQCAtMCwwICsx
LDMwIEBACj4gPiArIyFAQlVJTERfU0hFQkFOR0AKPiA+ICsKPiA+ICtzZXQgLWUKPiA+ICsKPiA+
ICtpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCj4gPiArICBFVUlEPWBpZCAtdWAKPiA+ICtm
aQo+ID4gKwo+ID4gK2lmIFsgIiRFVUlEIiAhPSAwIF0gOyB0aGVuCj4gPiArICAgZXhpdCA5OQo+
ID4gK2ZpCj4gPiArCj4gPiAraWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4K
PiA+ICsgICBlY2hvICJ6cG9vbCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ID4g
KyAgIGV4aXQgOTkKPiA+ICtmaQo+ID4gKwo+ID4gK2lmICEgd2hpY2ggemZzID4vZGV2L251bGwg
Mj4mMTsgdGhlbgo+ID4gKyAgIGVjaG8gInpmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6
ZnMuIgo+ID4gKyAgIGV4aXQgOTkKPiA+ICtmaQo+ID4gKwo+ID4gKyMgSWYgWkZTIFpTVEQgY29t
cHJlc3Npb24gaXMgbm90IHN1cHBvcnRlZCAoYXMgaXMgdGhlIGNhc2Ugd2l0aCB6ZnMtZnVzZQo+
ID4gKyMgZm9yIGV4YW1wbGUgYXQgdGhlIHRpbWUgb2Ygd3JpdGluZykgdGhlbiBmYWlsIGVhcmx5
IHRoZSBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCj4gPiAraWYgISB6ZnMgZ2V0IDI+JjEgfCBn
cmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgo+Cj4gVGhlIGxhc3Qg
Z3JlcCBzaG91bGQgaGF2ZSAtcSBvcHRpb24uIEFuZCB3aGlsZSB5b3UncmUgYXQgaXQgeW91IGNh
bgo+IGNvbWJpbmUgdGhlIHR3byBncmVwcyBpbnRvIG9uZSwgbGlrZSBncmVwIC1xIC1GIC1lIGNv
bXByZXNzaW9uIC1lIHpzdGQuCkknbGwgYWRkIHRoZSAiLXEiIG9wdGlvbiBpbiB2Ny4gSSB0aGlu
ayBjb21iaW5pbmcgdHdvICctZScgZXhwcmVzc2lvbnMKaXMgYW4gIm9yIiBjb25kaXRpb24sIGJ1
dCBJIHdpbGwgY2hhbmdlIGl0IHRvIHVzZSBhIHNpbmdsZSBncmVwIHdpdGgKcmVndWxhciBleHBy
ZXNzaW9uIHRvIGFjaGlldmUgdGhlICJhbmQiIHdpdGhvdXQgYSBwaXBlIG9wZXJhdGlvbi4KCj4K
PiA+ICsgICBlY2hvICJ6ZnMgenN0ZCBjb21wcmVzc2lvbiBub3Qgc3VwcG9ydGVkOyBjYW5ub3Qg
dGVzdCB6ZnMgenN0ZC4iCj4gPiArICAgZXhpdCA5OQo+ID4gK2ZpCj4gPiArCj4gPiArIkBidWls
ZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCj4KPiBUaGFua3MgZm9yIGNoYW5naW5nIHRo
ZXNlIGJhY2sgdG8gOTkuCj4KPiBHbGVubgoKVGhhbmtzLApBbmRyZXcKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
