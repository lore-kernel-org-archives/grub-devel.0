Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 605C6CD4F49
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 05:33:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJmQE-0002u8-RU; Fri, 14 Nov 2025 00:32:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJmQ1-0002od-Dj
 for grub-devel@gnu.org; Fri, 14 Nov 2025 00:32:25 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJmPz-00073Z-Pa
 for grub-devel@gnu.org; Fri, 14 Nov 2025 00:32:21 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-b713c7096f9so196885966b.3
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 21:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763098338;
 x=1763703138; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=OQV0h+/DOF+N09HEcCj+tc8weDr2Ms2NL87leY3hnL8=;
 b=3FfBJhsPHH9uTNahIZywmL5y8uY+yFDfWbhHJOcZx7a/f3hQTbCNQkwf53mMPuoyBi
 OevZ6yisFrNRrWAG2Q0WeROaw4n7sCHfxCI/Eh0af5QGkpLFpis6sIviDFdZ4jYqsV8l
 OViUL/aD0Y3JQYGkVxzU0iFIETUGEh4RXYCQ9VS8Fl4iocyB+upG3XX2w54OWC4B6kYZ
 eetYAEM8Aeg3sDD0RkHyFJaL40PcTFT9mT48T7mBigvQAwEXQbov6haSdHrPMW7XDi2G
 xqZ1VUB3oQimTAWz1+naBVswoFFtkLNQ7LultjzSNwVgjuuZ2K7Unr07wAx3XgoeTnjH
 R+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763098338; x=1763703138;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OQV0h+/DOF+N09HEcCj+tc8weDr2Ms2NL87leY3hnL8=;
 b=HMsyLkKZMsZ6XcIKzRpYzLJjz0pDoK1m8kDXZjkJeVoeHjqIqrs+J8jkvtiWovffqA
 wvYJpmYo+RG0vlTlvylgPVeypI3WEilkjAnnq26VqV8YZ/ro7D7l2MozvhV0Wk0Gzw9i
 5mo5LfGvqcEbm48gTaN5y3IPUARCosF9BaU2/XLfPOQaqAJ+7dbtqmG9Y1dG9hiWDQvZ
 nTHOGvinz9M8mM2C/Pc+p+BqkUURC4tU24Qde6dezvPGOmd3MVFHaJULHS6hOkWw85RP
 syy/CbDME9juas8dS7cMPfjA3E5yMqbjwxoGeu2nyTztvUOAZVnM3lfQHOmgtd7k21NO
 uGHA==
X-Gm-Message-State: AOJu0YzQbwViuS2WcHV5PUvsTBcUFhjcIb/vDaOMCRVxVs+b25e7FxgR
 u01sywVNS39+I9PYYqp0Z55c9vLnvTHz4Nl2OoUjOzZ/jbK4z/MaI6al+D+kBMXgqQ==
X-Gm-Gg: ASbGncvEPUPQBgxbkZFMycWX/Z4dAd5hdscwWgNN2zuL1F3ujVK5nXCUe0IdjJsVxNh
 niZCPmKkhXgcFs6Iy6NckCqQ4PjLSO3BCP4lAnLRbeDmHP1potcFgjYQWfqzs/3bBR5rBWFfjgc
 ChPZjb/b60E8u0B3lUokCmHZ649XqpEh2fh4STyaHDphjtMtzmTe1qlaDOXo4GdXBhJZivudHiU
 vVjkSV2+am+ZpDpLikYE6tJ3PirzHPqrKRo6GFWMR2WWB/zKCuQ9U/k15tyQ8G8os/urjs36s4H
 bja7VIHfs5esrDrkiwTSSqvsvB+U8YLRf3/O9ctdIpEpMLbMBKyyjvJx5pDwGKohoG36t6Usol5
 4i8/bYLrdZ/52IVxH7XTZh9z1+Ni3OgwnrL3H2yJdcI28y00TOY+FpxSEcUSTXiubE+vOj8k7A+
 Jf2mloCP2vRJem0M2kck5Uj0QYvimHfClTDYKSd80d
X-Google-Smtp-Source: AGHT+IEZipr6ixGmKm7Xs/mHc5+S2ddasjAca7dO4DamO3llHITGW6NF1vY9C43HJgqSUX2uHoEdFA==
X-Received: by 2002:a17:907:6ea8:b0:b73:5cbd:f1c9 with SMTP id
 a640c23a62f3a-b736793dea1mr172731066b.52.1763098337936; 
 Thu, 13 Nov 2025 21:32:17 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fa80cb6sm319841466b.7.2025.11.13.21.32.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 21:32:17 -0800 (PST)
Date: Thu, 13 Nov 2025 23:32:10 -0600
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, lsandova@redhat.com
Subject: Re: [PATCH v6 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251113233210.6afb597c@crass-HP-ZBook-15-G2>
In-Reply-To: <20251114010808.105002-2-adhamilt@gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
 <20251114010808.105002-2-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=development@efficientek.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVGh1LCAxMyBOb3YgMjAyNSAxOTowODowNCAtMDYwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3du
IHRlc3Qgc2NyaXB0LiBBZGQgYSBjaGVjawo+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2Vl
IGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiBvbiB0aGUgaG9zdCBzdXBwb3J0cyAienN0
ZCIgY29tcHJlc3Npb24gYmVmb3JlIHJ1bm5pbmcgdGhlCj4gdGVzdCBhbmQgZmFpbCB0aGUgdGVz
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
Li5kNTY1NGQ3NjAKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5p
bgo+IEBAIC0wLDAgKzEsMzAgQEAKPiArIyFAQlVJTERfU0hFQkFOR0AKPiArCj4gK3NldCAtZQo+
ICsKPiAraWYgWyAieCRFVUlEIiA9ICJ4IiBdIDsgdGhlbgo+ICsgIEVVSUQ9YGlkIC11YAo+ICtm
aQo+ICsKPiAraWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KPiArICAgZXhpdCA5OQo+ICtmaQo+
ICsKPiAraWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiArICAgZWNobyAi
enBvb2wgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKPiArICAgZXhpdCA5OQo+ICtm
aQo+ICsKPiAraWYgISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCj4gKyAgIGVjaG8g
InpmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ICsgICBleGl0IDk5Cj4gK2Zp
Cj4gKwo+ICsjIElmIFpGUyBaU1REIGNvbXByZXNzaW9uIGlzIG5vdCBzdXBwb3J0ZWQgKGFzIGlz
IHRoZSBjYXNlIHdpdGggemZzLWZ1c2UKPiArIyBmb3IgZXhhbXBsZSBhdCB0aGUgdGltZSBvZiB3
cml0aW5nKSB0aGVuIGZhaWwgZWFybHkgdGhlIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4KPiAr
aWYgISB6ZnMgZ2V0IDI+JjEgfCBncmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3Rk
IjsgdGhlbgoKVGhlIGxhc3QgZ3JlcCBzaG91bGQgaGF2ZSAtcSBvcHRpb24uIEFuZCB3aGlsZSB5
b3UncmUgYXQgaXQgeW91IGNhbgpjb21iaW5lIHRoZSB0d28gZ3JlcHMgaW50byBvbmUsIGxpa2Ug
Z3JlcCAtcSAtRiAtZSBjb21wcmVzc2lvbiAtZSB6c3RkLgoKPiArICAgZWNobyAiemZzIHpzdGQg
Y29tcHJlc3Npb24gbm90IHN1cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgo+ICsgICBl
eGl0IDk5Cj4gK2ZpCj4gKwo+ICsiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQK
ClRoYW5rcyBmb3IgY2hhbmdpbmcgdGhlc2UgYmFjayB0byA5OS4KCkdsZW5uCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
