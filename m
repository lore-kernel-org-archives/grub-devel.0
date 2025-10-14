Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4671DCCD184
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 04:34:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8WjN-00012C-Rq; Tue, 14 Oct 2025 00:33:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WjM-00011j-Cz
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:33:48 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WjJ-0007xy-P3
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:33:48 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-426edfffc66so247233f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 21:33:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760416422; x=1761021222; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=K4EsCgazo5+Bm38yS2nple0gKfzgb9PdkRkWC/5J2/E=;
 b=XdK3dSlIY/hml6m8av1dH7iiyIyCC7kZlv0jEyg8M6fUmY7WvYL888FVNMdNjF/3g8
 CdRVdzGEj/tr4Sw4yBFNmxJ4AjQ3Z9F0fHXW2KCil1IraOtmBLnKHWcPRuQd6Ovhvyss
 irfD9kEyF9+uBXeXGJgOSsxROGeXFCB2b257dkmHrYLYQWeyWwht9XjtTARGEOX2TLVv
 L8hJIkfkHXZ6W1jgjBLH6CYnZ+MJRcoY560laP0CX1jQxogT8dlP2N6uQZcq4yNmcHCZ
 cU4Jold3LKhchoc60eoLV6xOWnCdK/ioqAn0B6KAmf/i65uF0HErgiH9V8vM7cFZRIIV
 6Erg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760416422; x=1761021222;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=K4EsCgazo5+Bm38yS2nple0gKfzgb9PdkRkWC/5J2/E=;
 b=rzGkK8Spj6vyUWhxv3dhWynuwC8q5masf2NZCgPfsim3pFIG+yUiO6+8GT1iLVUFgg
 8PmaNVktlsVA8W5De1faIiCplPYAkOd+ygtgiPg6LZFDR5vmMXhItky9CUGv3zQ091Ck
 Hi9nfoTBzdBNFwwzj2eG1N+CfIX0jL3BgHXwwXlYGstOcvOwga5CjGCIDYHBNT2X1ejm
 S6Cl4seJfDDb23VAqt9oDHtxWdnK9y+/sDAfxuKvUM92G5ZC/NTI/xq1uBuQXOhfT65E
 kXGOliZ8kKjbnrVoOSbVx4AxbiQXLs0TGXWB7T0HdJQ6fmPgM1wXPX9/fRK91nKc7MPi
 qVmQ==
X-Gm-Message-State: AOJu0YzhPhY9N11pWIX8j0wiqIX3qbQ5lN2UZrzyc9zuYp7E34RIXUbK
 RxeXzprg7XcrYEF8RJD3E5lUCkQ7jxPO7kn6pNn6T+AEu9EEKgqZpePU77n2boCJBR8=
X-Gm-Gg: ASbGncuvyFpJbOACXQlT7kqNVRKfK4i11pv6qkZphZPPXwI8Gq4XO6ClFFIGkBbdej0
 i7wscqLSRS803SnU8M3y9Vb1uzWuSR1KFgDPECcLzd+jCD1BATHhJptun1zScriypjnI3d5rLkI
 s+Z5DS+8KLSoBPQUkFfRQN/kSazU4Ih6KonVnNFCBgPbh4WzE752snXX+yTX2ctwUYC4WR0GojD
 3rKoPJQTjHl0+Rvr2EcHjepsvlK88+KhKBqHRauuB9wIL8E6J9fSNQ9xzz/KaOi32z6Wg9oleeM
 A9cXJfkCvn1R7jD2wY1L+19+RTJ1qDfl+HTMwzqtwv/KJkz8IsdUQITNRvokc4QVUqtvFJfI/Kw
 LfOuQSpF9tctORism/4IzMDYy2jgXFt9IJXCZklhxhuD3P62oVLZWJJaWZubGKNGGzNzpwUKbMb
 cARunA1slP1y4LqYU6ZCrai4t+blxJO5QsMVoNBcQC7guF
X-Google-Smtp-Source: AGHT+IH3l2s4nTDpbb4LTGI13A6b1oFSqUjpCVFI/037YXgMwupjclLxcAU4wgzQf1stC54kuq1bvg==
X-Received: by 2002:a5d:6a4c:0:b0:425:6fb5:2add with SMTP id
 ffacd0b85a97d-425829e7940mr12621247f8f.19.1760416421936; 
 Mon, 13 Oct 2025 21:33:41 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-33b61aab6c1sm14302238a91.13.2025.10.13.21.33.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 21:33:41 -0700 (PDT)
Date: Tue, 14 Oct 2025 12:33:39 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 04/12] util/grub-editenv: add basic structures and
 probe call for external envblk
Message-ID: <34ff3pi6mvwqqrubjlfku7catn5c5kyljpca6pl5wb6o42t4jm@q4laqo2zwjzs>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-5-mchang@suse.com>
 <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDE6Mzk6MzdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDA5LCAyMDI1IGF0IDAzOjE4OjM3UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIHByZXBhcmVzIGZvciB1
c2luZyBhbiBlbnZpcm9ubWVudCBibG9jayBzdG9yZWQgaW4gYSByZXNlcnZlZAo+ID4gYXJlYSBv
ZiB0aGUgZmlsZXN5c3RlbS4gSXQgdXNlcyBjb25zdGFudCBHUlVCX0VOVl9CVFJGU19PRkZTRVQg
YXQgMjU2Cj4gPiBLaUIgaW4gdGhlIEJ0cmZzIGhlYWRlci4gSXQgYWxzbyBpbnRyb2R1Y2VzIHRo
ZSBmc19lbnZibGtfc3BlYyBhbmQKPiA+IGZzX2VudmJsayBzdHJ1Y3R1cmVzIHRvZ2V0aGVyIHdp
dGggdGhlIHByb2JlX2ZzX2VudmJsayBmdW5jdGlvbiB0bwo+ID4gaWRlbnRpZnkgdGhlIHJvb3Qg
ZmlsZXN5c3RlbSBhbmQgdG8gYXZvaWQgY29uZmlndXJhdGlvbnMgdGhhdCBpbnZvbHZlCj4gPiBk
aXNrZmlsdGVyIG9yIGNyeXB0b2Rpc2suCj4gPgo+ID4gVGhlIHByb2JlIGlzIG9ubHkgaW52b2tl
ZCB3aGVuIGdydWItZWRpdGVudiBpcyB3b3JraW5nIG9uIHRoZSBkZWZhdWx0Cj4gPiBlbnZpcm9u
bWVudCBmaWxlIHBhdGguIFRoaXMgcmVzdHJpY3Rpb24gZW5zdXJlcyB0aGF0IHByb2JpbmcgYW5k
Cj4gPiBwb3NzaWJsZSByYXcgZGV2aWNlIGFjY2VzcyBhcmUgbm90IHRyaWdnZXJlZCBmb3IgYXJi
aXRyYXJ5IHVzZXIgc3VwcGxpZWQKPiA+IHBhdGhzLCBidXQgb25seSBmb3IgdGhlIHN0YW5kYXJk
IGdydWJlbnYgZmlsZS4gSW4gdGhhdCBjYXNlIHRoZSBjb2RlCj4gPiBjaGVja3MgaWYgdGhlIGZp
bGVuYW1lIGVxdWFscyBERUZBVUxUX0VOVkJMS19QQVRIIGFuZCB0aGVuIGNhbGxzCj4gPiBwcm9i
ZV9mc19lbnZibGsgd2l0aCBmc19lbnZibGtfc3BlYy4gVGhlIHJlc3VsdCBpcyBzdG9yZWQgaW4g
dGhlIGdsb2JhbAo+ID4gZnNfZW52YmxrIGhhbmRsZS4gQXQgdGhpcyBzdGFnZSB0aGUgZXh0ZXJu
YWwgZW52aXJvbm1lbnQgYmxvY2sgaXMgb25seQo+ID4gZGV0ZWN0ZWQgYW5kIHJlY29yZGVkLCBh
bmQgdGhlIGJlaGF2aW9yIG9mIGdydWItZWRpdGVudiBpcyB1bmNoYW5nZWQuCj4gPgo+ID4gU2ln
bmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQt
Ynk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBBdm5p
c2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gPiAtLS0KPiA+ICB1dGlsL2dydWIt
ZWRpdGVudi5jIHwgMTY0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDE2MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
Cj4gPgo+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWItZWRp
dGVudi5jCj4gPiBpbmRleCBkYjZmMTg3Y2MuLmU2NTBjYmNkMCAxMDA2NDQKPiA+IC0tLSBhL3V0
aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+IEBAIC0y
Myw4ICsyMywxMSBAQAo+ID4gICNpbmNsdWRlIDxncnViL3V0aWwvbWlzYy5oPgo+ID4gICNpbmNs
dWRlIDxncnViL2xpYi9lbnZibGsuaD4KPiA+ICAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+Cj4gPiAt
I2luY2x1ZGUgPGdydWIvZW11L2hvc3RmaWxlLmg+Cj4gPiArI2luY2x1ZGUgPGdydWIvZW11L2hv
c3RkaXNrLmg+Cj4gPiAgI2luY2x1ZGUgPGdydWIvdXRpbC9pbnN0YWxsLmg+Cj4gPiArI2luY2x1
ZGUgPGdydWIvZW11L2dldHJvb3QuaD4KPiA+ICsjaW5jbHVkZSA8Z3J1Yi9mcy5oPgo+ID4gKyNp
bmNsdWRlIDxncnViL2NyeXB0by5oPgo+ID4KPiA+ICAjaW5jbHVkZSA8c3RkaW8uaD4KPiA+ICAj
aW5jbHVkZSA8dW5pc3RkLmg+Cj4gPiBAQCAtMTIwLDYgKzEyMywzNiBAQCBibG9jaywgdXNlIGBy
bSAlcycuIiksCj4gPiAgICBOVUxMLCBoZWxwX2ZpbHRlciwgTlVMTAo+ID4gIH07Cj4gPgo+ID4g
K3N0cnVjdCBmc19lbnZibGtfc3BlYyB7Cj4gPiArICBjb25zdCBjaGFyICpmc19uYW1lOwo+ID4g
KyAgb2ZmX3Qgb2Zmc2V0Owo+ID4gKyAgc2l6ZV90IHNpemU7Cj4gPiArfTsKPiA+ICt0eXBlZGVm
IHN0cnVjdCBmc19lbnZibGtfc3BlYyBmc19lbnZibGtfc3BlY190Owo+ID4gKwo+ID4gK3N0cnVj
dCBmc19lbnZibGsgewo+ID4gKyAgZnNfZW52YmxrX3NwZWNfdCAqc3BlYzsKPiA+ICsgIGNvbnN0
IGNoYXIgKmRldjsKPiA+ICt9Owo+ID4gK3R5cGVkZWYgc3RydWN0IGZzX2VudmJsayAqZnNfZW52
YmxrX3Q7Cj4gPiArCj4gPiArLyoKPiA+ICsgKiBmc19lbnZibGtfc3BlYyBkZXNjcmliZXMgdGhl
IGZpbGUtc3lzdGVtIHNwZWNpZmljIGxheW91dCBvZiByZXNlcnZlZCByYXcKPiA+ICsgKiBibG9j
a3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9ja3MuIEF0IHByZXNlbnQgb25seSBCdHJmcyBpcyBz
dXBwb3J0ZWQuIE90aGVyCj4gPiArICogZmlsZS1zeXN0ZW1zIG1heSBiZSBhZGRlZCBpZiB0aGV5
IHByb3ZpZGUgYSBzaW1pbGFyIGZhY2lsaXR5IGFuZCBhdm9pZCB0aGUKPiA+ICsgKiBsaW1pdGF0
aW9uIG9mIHdyaXRpbmcgdG8gQ09XLgo+ID4gKyAqCj4gPiArICogTm90ZTogSWYgdGhpcyB0YWJs
ZSBpcyBtb2RpZmllZCwgYWxzbyB1cGRhdGUKPiA+ICsgKiBncnViLWNvcmUvZnMvYnRyZnMuYzo6
YnRyZnNfaGVhZCwgd2hpY2ggZGVmaW5lcyB0aGUgbGF5b3V0IGluIHRoZSBCdHJmcwo+ID4gKyAq
IGhlYWRlciBhbmQgZXhwb3J0cyBHUlVCX0VOVl9CVFJGU19PRkZTRVQsIHNvIHRoYXQgYm90aCBz
dGF5IGNvbnNpc3RlbnQuCj4gPiArICovCj4gPiArc3RhdGljIGZzX2VudmJsa19zcGVjX3QgZnNf
ZW52YmxrX3NwZWNbXSA9IHsKPiA+ICsgIHsgImJ0cmZzIiwgR1JVQl9FTlZfQlRSRlNfT0ZGU0VU
LCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUgfSwKPiAKPiBBZ2FpbiwgdGhpcyBjaGFuZ2UgZG9lcyBu
b3QgYmVsb25nIHRvIHRoaXMgcGF0Y2guIEl0IHNob3VsZCBiZSBtZXJnZWQKPiB3aXRoIHBhdGNo
ICMzLiBUaGVuIHRoZW4gcGF0Y2ggIzMgc2hvdWxkIGJlIG1vdmVkIGJlaGluZCBwYXRjaCAjOS4K
Ck9LLiBJIHdpbGwgbWVyZ2UgdGhlIHN0cnVjdHMgaGVyZSBpbnRvIHBhdGNoICMzLCB3aGljaCBk
ZWZpbmVzIHRoZQplbnZpcm9ubWVudCBibG9jayBpbiB0aGUgQnRyZnMgcmVzZXJ2ZWQgYXJlYSwg
YW5kIG1vdmUgdGhlIHJlbWFpbmluZwpjaGFuZ2VzIHRvIHBhdGNoICM5LgoKPiAKPiBPdGhlcndp
c2UgcGF0Y2ggTEdUTS4uLgoKVGhhbmtzIGEgbG90IGZvciB0aGUgcmV2aWV3LgoKTWljaGFlbAoK
PiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
