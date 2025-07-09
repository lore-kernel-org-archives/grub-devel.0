Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDF5BC8303C
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 02:04:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZKAa-0001Cx-MH; Tue, 08 Jul 2025 22:04:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZKAO-000149-2y
 for grub-devel@gnu.org; Tue, 08 Jul 2025 22:04:12 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZKAL-0003XG-LZ
 for grub-devel@gnu.org; Tue, 08 Jul 2025 22:04:11 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3a5123c1533so2420924f8f.2
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 19:04:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752026646; x=1752631446; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Po9uaKjLoLPgQhCFum7dHxF758auTmwZ8PhHWND7w+k=;
 b=AeTW41XgGERf6qxTkuqmeIYRW7gIcgXYYTS2AM7yvgKEttzHPPsvKkWdULzLGjpQLq
 A035/JSlS06UmisDzBjr+P0C6c5m3gAm8pGhVU6A0vsAj+K4wFQzyz2dD5IgmjGQOdcB
 iLg+RrIFGzV6IpriWydydTyXL+dp7OmcB1Yhvahvz9sN3vw0gbM0/irevyTrlOJJ4K65
 Qu/+XZDTUBu0Th+M7O7tDMGiBBkJdmLolwrhFWqGuhcapQtDhF7AhAmz+SfwhDsXF9td
 6JJxUX62ZhPjZNzyJxKPVhCrEEttBHlKaYl/5AGg3y2iM+xD1CjxuAgtav/WvQP/ZU2Q
 4B9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752026646; x=1752631446;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Po9uaKjLoLPgQhCFum7dHxF758auTmwZ8PhHWND7w+k=;
 b=ScxaY/TVXyCxV36lwMQvJS9ljyiiXrdi+aobNJxTYp5E3C6ZVX9gKY4vdDUpNlFB4X
 EOv5A+NeccYXNunmc919ksfXlc+y6rYfkQrmFpmWd15AS7emMpJQL+aUEOBMat+rCb4Z
 j2c7Z7SFgFoLXeRWBLS3Wc7e38JC4Z+OUyZ82TQPwv4MHomOU1nOJ+4bldPNjy0NzkOD
 FyxmTgxN7CRoj3qC9Py3cLK+NyAqZ5U2fsTIA+d0PTagPtxhJ9EejKz+9FAyQhv2+dYQ
 egm8ebIho6z9RlIGSW78cSZQx5Z/h/m8rW8rA0/kuEm7GGzUX5za+FU7ZWfrF8PsncHW
 duVw==
X-Gm-Message-State: AOJu0YyOhS68yW0NJUVqrGXZ+DaaxxwjNPPm2aEEI5KMznUfOs4iMXh5
 qjAp4v0wK4bzuh6mHHajIRM8BbKhN3G+6jX16g4mgwGmQ9267O1AAixcQD654+2cowY=
X-Gm-Gg: ASbGncs7jXCVJc++i6WuJO4SHRRTZp9ejRWeYBxgPMYReVK4vmXRgMhkyPtPr1TsnIU
 r6f3IrOCovomytHwiWrVKIchb8KJQHMmsfOUovQcGU1AENq7ExCFX9fOQ6ECn/WftzDNH4wHTmV
 JdvOQAWX+5WjjS5pODXHIs63bPQ2CjG+7CfT2fqnYYrnJwPMtJyAk9DYw6AdF3qAS1+o8g/0uDX
 O4PmqoLim1W0VaUKgnrCRGHju99dbDdtNULrwakGgBGCuM1A8wCCQTa8WYX97mgNlzQl89GBcSY
 yekMkyMudZIa783MJzA6x2LZM8KtfRuCNMvwJe3GZeYAKo14iFRDdaRJp3XdnDM9iptJyyyXGOa
 KYReuGjDh6WXUj6Y8MA==
X-Google-Smtp-Source: AGHT+IGLy7J0k4ZMoE2Au93qvYXMW41yRIeUuaAnhxcSR6vvmC2i7BsDvJaS1qtwR1hu4Tv4PluhwA==
X-Received: by 2002:a05:6000:2204:b0:3a3:6a9a:5ebf with SMTP id
 ffacd0b85a97d-3b5e453039emr324223f8f.20.1752026646515; 
 Tue, 08 Jul 2025 19:04:06 -0700 (PDT)
Received: from GaryLaptop (111-240-155-114.dynamic-ip.hinet.net.
 [111.240.155.114]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-31c30040070sm472007a91.6.2025.07.08.19.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 19:04:06 -0700 (PDT)
Date: Wed, 9 Jul 2025 10:04:01 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH 3/7] tss2: Implement grub_tcg2_cap_pcr() for EFI
Message-ID: <op4foeifrwsgsa3y6nw6x3u6dhc5ll2gocrrejuwljldyrrelq@ksqikuza22f2>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-4-glin@suse.com>
 <844c274c-9d8b-46b9-b15e-0fb993f4ecb5@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <844c274c-9d8b-46b9-b15e-0fb993f4ecb5@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgMDgsIDIwMjUgYXQgMTI6Mjc6MDlQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBUaGlz
IGNvbW1pdCBpbXBsZW1lbnRzIGdydWJfdGNnMl9jYXBfcGNyKCkgZm9yIEVGSSBieSB1c2luZyB0
aGUgVUVGSQo+ID4gVENHMiBwcm90b2NvbCwgSGFzaExvZ0V4dGVuZEV2ZW50LCB0byBleHRlbmQg
dGhlIHNwZWNpZmllZCBQQ1Igd2l0aCBhCj4gPiBTRVBBUkFUT1IgZXZlbnQgYW5kIGVuc3VyZSB0
aGUgZXZlbnQgd2lsbCBiZSByZWNvcmRlZCBwcm9wZXJseSBpbiB0aGUKPiAKPiBFVl9TRVBBUkFU
T1IgPwpIbW1tIEkgc2hvdWxkIHVzZSBFVl9TRVBBUkFUT1IgaW4gdGhlIHdob2xlIHBhdGNoIHNl
dC4gSSdsbCB1cGRhdGUgb3RoZXIKcGF0Y2hlcyB0byB1c2UgRVZfU0VQQVJBVE9SLgoKPiAKPiA+
IFRQTSBldmVudCBsb2cuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1
c2UuY29tPgo+ID4gLS0tCj4gPiAgIGdydWItY29yZS9saWIvZWZpL3RjZzIuYyB8IDQxICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiA+ICAgMSBmaWxlIGNoYW5nZWQs
IDQxIGluc2VydGlvbnMoKykKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvZWZp
L3RjZzIuYyBiL2dydWItY29yZS9saWIvZWZpL3RjZzIuYwo+ID4gaW5kZXggODQxYmY1MGJiLi44
MWY1ZGVhMjQgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbGliL2VmaS90Y2cyLmMKPiA+ICsr
KyBiL2dydWItY29yZS9saWIvZWZpL3RjZzIuYwo+ID4gQEAgLTIyLDYgKzIyLDcgQEAKPiA+ICAg
I2luY2x1ZGUgPGdydWIvZWZpL3RwbS5oPgo+ID4gICAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgo+ID4g
KyNpbmNsdWRlIDx0c3MyX3R5cGVzLmg+Cj4gPiAgICNpbmNsdWRlIDx0Y2cyLmg+Cj4gPiAgIHN0
YXRpYyBncnViX2Vycl90Cj4gPiBAQCAtMTQxLDMgKzE0Miw0MyBAQCBncnViX3RjZzJfc3VibWl0
X2NvbW1hbmQgKGdydWJfc2l6ZV90IGlucHV0X3NpemUsCj4gPiAgICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7Cj4gPiAgIH0KPiA+ICsKPiA+ICtncnViX2Vycl90Cj4gPiArZ3J1Yl90Y2cyX2NhcF9w
Y3IgKGdydWJfdWludDhfdCBwY3IpCj4gPiArewo+ID4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gPiAr
ICBncnViX2VmaV9zdGF0dXNfdCBzdGF0dXM7Cj4gPiArICBncnViX2VmaV90cG0yX3Byb3RvY29s
X3QgKnByb3RvY29sOwo+ID4gKyAgRUZJX1RDRzJfRVZFTlQgKmV2ZW50Owo+ID4gKyAgZ3J1Yl91
aW50OF90IHNlcGFyYXRvcls0XSA9IHswfTsKPiA+ICsKPiA+ICsgIGlmIChwY3IgPj0gVFBNX01B
WF9QQ1JTKQo+ID4gKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0FSR1VNRU5UOwo+ID4gKwo+ID4g
KyAgZXJyID0gdGNnMl9nZXRfcHJvdG9jb2wgKCZwcm90b2NvbCk7Cj4gPiArICBpZiAoZXJyICE9
IEdSVUJfRVJSX05PTkUpCj4gPiArICAgIHJldHVybiBlcnI7Cj4gPiArCj4gPiArICBldmVudCA9
IGdydWJfemFsbG9jIChzaXplb2YgKEVGSV9UQ0cyX0VWRU5UKSArIHNpemVvZiAoc2VwYXJhdG9y
KSk7Cj4gPiArICBpZiAoIWV2ZW50KQo+ID4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfT1VUX09GX01FTU9SWSwKPiA+ICsJCSAgICAgICBOXygiY2Fubm90IGFsbG9jYXRlIFRQTSBl
dmVudCBidWZmZXIiKSk7Cj4gPiArCj4gPiArICBldmVudC0+SGVhZGVyLkhlYWRlclNpemUgPSBz
aXplb2YgKEVGSV9UQ0cyX0VWRU5UX0hFQURFUik7Cj4gPiArICBldmVudC0+SGVhZGVyLkhlYWRl
clZlcnNpb24gPSAxOwo+ID4gKyAgZXZlbnQtPkhlYWRlci5QQ1JJbmRleCA9IHBjcjsKPiA+ICsg
IGV2ZW50LT5IZWFkZXIuRXZlbnRUeXBlID0gRVZfU0VQQVJBVE9SOwo+ID4gKyAgZXZlbnQtPlNp
emUgPSBzaXplb2YgKCpldmVudCkgLSBzaXplb2YgKGV2ZW50LT5FdmVudCkgKyBzaXplb2YgKHNl
cGFyYXRvcik7Cj4gPiArICBncnViX21lbWNweSAoZXZlbnQtPkV2ZW50LCBzZXBhcmF0b3IsIHNp
emVvZiAoc2VwYXJhdG9yKSk7Cj4gPiArCj4gPiArCj4gCj4gT25lIHRvbyBtYW55IGVtcHR5IGxp
bmVzLgo+IApXaWxsIGZpeCBpdCBpbiB2Mi4KCj4gPiArICBzdGF0dXMgPSBwcm90b2NvbC0+aGFz
aF9sb2dfZXh0ZW5kX2V2ZW50IChwcm90b2NvbCwgMCwKPiA+ICsJCQkJCSAgICAoZ3J1Yl9hZGRy
X3QpIHNlcGFyYXRvciwKPiA+ICsJCQkJCSAgICBzaXplb2YgKHNlcGFyYXRvciksIGV2ZW50KTsK
PiA+ICsgIGdydWJfZnJlZSAoZXZlbnQpOwo+ID4gKwo+ID4gKyAgaWYgKHN0YXR1cyAhPSBHUlVC
X0VGSV9TVUNDRVNTKQo+ID4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RF
VklDRSwgTl8oImNhbm5vdCBjYXAgUENSICV1IiksIHBjcik7Cj4gPiArCj4gPiArICByZXR1cm4g
R1JVQl9FUlJfTk9ORTsKPiA+ICt9Cj4gCj4gV2l0aCBuaXQgZml4ZWQ6Cj4gCj4gUmV2aWV3ZWQt
Ynk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiAKVGhhbmtzIQoKR2Fy
eSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
