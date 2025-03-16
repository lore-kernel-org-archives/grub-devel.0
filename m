Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2A86C282DE
	for <grub-devel@archiver.kernel.org>; Sun, 16 Mar 2025 05:35:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttgeQ-00056c-93; Sun, 16 Mar 2025 01:35:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ttgeO-000545-5Y
 for grub-devel@gnu.org; Sun, 16 Mar 2025 01:35:04 -0400
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ttgeK-0001e6-3O
 for grub-devel@gnu.org; Sun, 16 Mar 2025 01:35:02 -0400
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-4766cb762b6so32702421cf.0
 for <grub-devel@gnu.org>; Sat, 15 Mar 2025 22:34:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1742103298;
 x=1742708098; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=RiLKKCLoSE8qpr0DCqHltOR+GDHuvpFlwK+z9b6EBi8=;
 b=wdtldoTlZoV75Eh/vwOu6ntnEyyO7CyWKn80N2z9imXh/mC7P1+ZSDP8gqX5x9S14Z
 eH5QBFEgv9KOjxyoRaBABxoqXZKtREBGB2IStIcySOB6nhkMGvSuit32pprYusYVEk05
 j+V8hnx4hdQrQLshfB8i5At5Q1MewMtvuICopldOxuZLKDSINmXitz/5IE2KBHd0P9+R
 t7BOZKxrf7rXYB3rlh5VRpAGsVOkVKRMODyxv2NEhgcLYpZPaoRhHHYw33HLeNGRXTKc
 Aa2lF/IwqExtb25l1NG0fOYxS2k9PbPctVytxdYnDCBd23I+MwIZDADijsZZbfm85RQI
 36iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742103298; x=1742708098;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=RiLKKCLoSE8qpr0DCqHltOR+GDHuvpFlwK+z9b6EBi8=;
 b=nuOIlPuKcrTDSkusH5GgOtugj2iRciONxhMblaQ7GZEm8rP5IZvMk2Ab9lmnqaYanT
 GpJokBXqX2ADFWyVYVPjq7vEsD2/c0LOHJwThQZ48OWqrP5AQlAUazeLvpLRW8MossrS
 5M8VyDAq42xupMgruT4n/loEOfi7xzIUcqaTQjCHC3R4xFUueavY37KM9P1COspS8Wli
 QKSm3TAbaTvXU8XO75c79G2EG0xiwOOlbBPMPHSvL8H9/IbZRe8Q5LtUz0bd7FGwQA66
 OM1A5VFmqO4ZIjJoMPc0/2xhNdvTmDNX/H2VhMxDY3oMQI4vkzG+jzXQwi7R3SWhrrGf
 fnXQ==
X-Gm-Message-State: AOJu0Yy9yy+MjJb/BttYbfEvqicaISHw0Ltu8bqx6q9kf1WCjS3UpN7/
 PNA/0gNzCMPkusIgB4TgUAK+cvgTedyLk8shoV86h9M/2M+mw9FqMEC+/eifKJM9Q8ax+jmM3xE
 =
X-Gm-Gg: ASbGnctNQvpel7vkrd2z68TsbAazHcXC50GhqJfYAjQz0ELFz37/qNV86h43sTusGD1
 4lKsayPgL64uYy0t+4A4w9ST/cXTO5PLpky8Oa0GZTwWIBkDJCbwzcex5e1ByAvyp/O4k8IS0++
 O9MnRTSZunY9Y/AgXfSimk9Wp1nXTfIWmkCHnLkbzW8MXQlUAHe1omMKsMiVPkrw+2YW+yALQd8
 pZXxoNJPl67LorBEx39lSvWDtbllRDlIZjtc8du3fd+rd0LpJPOVYYYM7C77zICacfRE3f+IKiH
 QqYgd35+DAMMv0ICjWc3Q/jdUAMSDU8VWJv9jyJY6DZiy6Rm19w0V3Vpta3ZdaWf
X-Google-Smtp-Source: AGHT+IE598DsnHeutCI98CXR8eE4nUg6cIvycDK3JG6gAw2M4WvPj/WofEW4T/6PYSlphpPeF9QqnA==
X-Received: by 2002:ac8:7fd0:0:b0:475:19cc:a81a with SMTP id
 d75a77b69052e-476babce656mr199009381cf.21.1742103298567; 
 Sat, 15 Mar 2025 22:34:58 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-476bb65e9b5sm40993821cf.37.2025.03.15.22.34.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 15 Mar 2025 22:34:57 -0700 (PDT)
Date: Sun, 16 Mar 2025 00:34:52 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/6] Various test fixes proposed by Thomas Schmitt
Message-ID: <20250316003452.6442e95f@crass-HP-ZBook-15-G2>
In-Reply-To: <18811325313795624465@scdbackup.webframe.org>
References: <cover.1740988397.git.development@efficientek.com>
 <18811325313795624465@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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

T24gVHVlLCAwNCBNYXIgMjAyNSAxMDo1NjoxNSArMDEwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IFRlc3RlZC1ieTogVGhvbWFzIFNjaG1p
dHQgPHNjZGJhY2t1cEBnbXgubmV0Pgo+IAo+IHdpdGggcmVtYWluaW5nIHVucmVsYXRlZCBwcm9i
bGVtcy4KPiAKPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+IFRlc3QgZGV0YWlsczoKPiAKPiBUaGUgcGF0Y2gg
c2VyaWVzIGFwcGxpZWQgYnkgImdpdCBhbSIgd2l0aG91dCBwcm9ibGVtcyB0byBhIGJyYW5jaCBj
bG9uZWQKPiBmcm9tIGZyZXNobHkgcHVsbGVkICJtYXN0ZXIiLgo+IAo+ICAgbWFrZSBjaGVjayBU
RVNUUz1ncnViX2NtZF9jcnlwdG9tb3VudAo+IAo+IHByb2R1Y2VzCj4gCj4gICAjIFBBU1M6ICAx
Cj4gCj4gTm8gcmVtYWluaW5nIGZpbGVzIGZyb20gdGhhdCBydW4gYXJlIHRvIHNlZSBpbiAvIGFu
ZCAvdG1wLgo+IER1cmluZyB0aGUgIm1ha2UgY2hlY2siIGkgY291bGQgc2VlIGZpbGVzIGFwcGVh
ciBhbmQgdmFuaXNoIGluIC90bXAuCj4gCj4gCj4gVGhlbiBpIHJhbiB0aGUgZnVsbCAibWFrZSBj
aGVjayIgKHdoaWNoIGxhc3RzIHJlYWxseSBsb25nIG9uIGEgNCBHSHoKPiBYZW9uIHdpdGggInRv
cCIgcmVwb3J0aW5nIHRoZSBzeXN0ZW0gYmVpbmcgbW9zdGx5IGlkbGUpLgo+IAo+IFRoZXNlIGZh
aWx1cmVzIGRpZCBub3QgaGFwcGVuIGluIGp1bmUgMjAyNCwgd2hlbiBpIHJhbiAibWFrZSBjaGVj
ayI6Cj4gCj4gICBGQUlMOiBudGZzX3Rlc3QKClRoaXMgd2FzIGludHJvZHVjZWQgYnkgdGhlIHNl
Y3VyaXR5IGZpeGVzIGFuZCB0aGVyZSdzIGEgcGF0Y2ggb24gdGhlCmxpc3QgdG8gZml4IHRoaXMu
Cgo+ICAgRkFJTDogemZzX3Rlc3QKCkkndmUgbm90IGxvb2tlZCBpbnRvIHRoaXMsIGJ1dCBJJ20g
c2VlaW5nIGl0IGZhaWwgdG9vLgoKPiAKPiBPdGhlciBmYWlsdXJlcyB3aGljaCBpIGFscmVhZHkg
aGFkIGluIDIwMjQgYXJlOgo+IAo+ICAgRkFJTDogaGZzX3Rlc3QKClRoaXMgc2hvdWxkIGZhaWwg
b24gYW55dGhpbmcgYnV0IG5vdyBhbmNpZW50IGRlYmlhbiBzeXN0ZW1zLiBUaGlzIGlzCmR1ZSB0
byB0aGUgcGFja2FnZSBoYXZpbmcgYSBjdXN0b20gcGF0Y2ggdGhhdCBhZGRlZCBmdW5jdGlvbmFs
aXR5IGFuZApub3cgZG9lc24ndCwgSUlSQy4KCj4gICBGQUlMOiBsdWtzMV90ZXN0Cj4gICBGQUlM
OiBsdWtzMl90ZXN0CgpUaGVzZSBzaG91bGQgbm90IGJlIGZhaWxpbmcuCgo+ICAgRkFJTDogZ3J1
Yl9mdW5jX3Rlc3QKClRoaXMgaXMgZXhwZWN0ZWQsIGFuZCB3aWxsIGJlIGZvciB0aGUgZm9yZXNl
ZWFibGUgZnV0dXJlLCB1bmZvcnR1bmF0ZWx5LgoKR2xlbm4KCj4gCj4gU29tZSB0ZXN0cyB3aGlj
aCBmYWlsZWQgaW4gMjAyNCBidXQgZG9uJ3QgYW55IG1vcmU6Cj4gICBQQVNTOiBlcm9mc190ZXN0
Cj4gICBQQVNTOiBleGZhdF90ZXN0Cj4gCj4gKE15IG1haWwgaW4ganVuZSAyMDI0IHdpdGggdGhl
IGxpc3Qgb2YgdGVzdCBmYWlsdXJlcyB3YXMKPiAgRGF0ZTogVGh1LCAyMCBKdW4gMjAyNCAyMjow
NTowMiArMDIwMAo+ICBNZXNzYWdlLUlkOiA8MjAyNDA2MjAyMDA1MDQuNDY2NjgzLTEtc2NkYmFj
a3VwQGdteC5uZXQ+Cj4gUmVncmV0dGFibHkgaHR0cDovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsIGRvZXMgbm90Cj4gd29yayBmb3IgbWUgdG9kYXkuIFNvIGkgY2Fu
bm90IGdpdmUgYSBsaW5rIGludG8gdGhlIGFyY2hpdmUuKQo+IAo+IEZpbGVzIHdoaWNoIHJlbWFp
bmVkIGluIC90bXA6Cj4gCj4gICBncnViLWZzLXRlc3Rlci4yMDI1MDMwNDEwMDI0NDg4MDMyOTMx
MC5udGZzLkpyVwo+ICAgZ3J1Yi1mcy10ZXN0ZXIuMjAyNTAzMDQxMDA3MzI4MDg2Mjc0NDUudmZh
dDEyLkFLaQo+ICAgZ3J1Yi1mcy10ZXN0ZXIuMjAyNTAzMDQxMDIxMTE3NTM5NDYwNDMuemZzX3pz
dGQuSGVJCj4gICBncnViLWZzLXRlc3Rlci4yMDI1MDMwNDEwMjEzMjU2MDM2MjkzNy5sdWtzMS5z
ekgKPiAgIGdydWItZnMtdGVzdGVyLjIwMjUwMzA0MTAyMTQwMTI2Nzc2ODE4Lmx1a3MyLmVUVgo+
ICAgdG1wLjN0NEFHY2tzVTgKPiAgIHRtcC41Y2g4UXhaVDZwCj4gICB0bXAuNm1zTHlhcUx1cQo+
ICAgdG1wLkNlRlJxbUNObGYKPiAgIHRtcC5tNjBsN04wd3VqCj4gCj4gdG1wLkNlRlJxbUNObGYg
bG9va3MgbGlrZSBhIEdSVUIgY29uZmlndXJhdGlvbi4KPiB0bXAubTYwbDdOMHd1aiBsb29rcyBs
aWtlIHRoZSByZXN1bHQgb2YgR1JVQidzICJscyIgY29tbWFuZCwgcG9zc2libHkKPiB3aXRoIGEg
Z3J1Yi1ta3Jlc2N1ZSBJU08gaW4gKGNkMCkuCj4gVGhlIGNvbnRlbnRzIG9mIHRoZSBvdGhlcnMg
Z2l2ZSBtZSBubyBjbHVlLgo+IAo+IAo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAKPiBJIGFsc28gcmV2aWV3
ZWQgdGhlIHBhdGNoZXMuCj4gKEdpdmUgbWUgYSBub3RlIGlmIGkgc2hhbGwgYWRkIHRoZSB0YWdz
IGJ5IHNpbmdsZSBtYWlscyB0byB0aGUgcGF0Y2gKPiBtYWlscy4pCj4gCj4gCj4gPiBbUEFUQ0gg
djIgMS82XSB0ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXI6IEFkZCBtaXNzaW5nIGxp
bmUKPiA+ICAgIHRvIGNyZWF0ZSBSRVQgdmFyaWFibGUgaW4gY2xlYW51cAo+IAo+IFJldmlld2Vk
LWJ5OiBUaG9tYXMgU2NobWl0dCA8c2NkYmFja3VwQGdteC5uZXQ+Cj4gCj4gCj4gPiBbUEFUQ0gg
djIgMi82XSB0ZXN0czogQ2xlYW51cCBnZW5lcmF0ZWQgZmlsZXMgb24gZXhwZWN0ZWQgZmFpbHVy
ZQo+ID4gICAgaW4gZ3J1Yl9jbWRfY3J5cHRvbW91bnQKPiAKPiBSZXZpZXdlZC1ieTogVGhvbWFz
IFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0Pgo+IChEZWVwbHkgaW1wcmVzc2VkIGJ5IHRoZSAi
c2V0IC0tIiBnZXN0dXJlKQo+IAo+IAo+ID4gW1BBVENIIHYyIDMvNl0gdGVzdHMvZ3J1Yl9jbWRf
Y3J5cHRvbW91bnQ6IENsZWFudXAgdGhlIGNyeXB0c2V0dXAKPiA+ICAgIHNjcmlwdCB1bmxlc3Mg
ZGVidWcgaXMgZW5hYmxlZAo+IAo+IFJldmlld2VkLWJ5OiBUaG9tYXMgU2NobWl0dCA8c2NkYmFj
a3VwQGdteC5uZXQ+Cj4gCj4gCj4gPiBbUEFUQ0ggdjIgNC82XSB0ZXN0cy9ncnViX2NtZF9jcnlw
dG9tb3VudDogRGVmYXVsdCBUTVBESVIgdG8gL3RtcAo+IAo+IFJldmlld2VkLWJ5OiBUaG9tYXMg
U2NobWl0dCA8c2NkYmFja3VwQGdteC5uZXQ+Cj4gCj4gCj4gPiBbUEFUQ0ggdjIgNS82XSB0ZXN0
cy9ncnViX2NtZF9jcnlwdG9tb3VudDogUmVtb3ZlIHRlbXBvcmFyeQo+ID4gICAgZGlyZWN0b3Jp
ZXMgaWYgc3VjY2Vzc2Z1bCBhbmQgZGVidWcgaXMgbm90IG9uCj4gCj4gU2lnbmVkLW9mZi1ieTog
VGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0Pgo+IAo+IAo+ID4gW1BBVENIIHYyIDYv
Nl0gdGVzdHMvdXRpbC9ncnViLXNoZWxsOiBSZW1vdmUgdGhlIHdvcmsgZGlyZWN0b3J5IG9uCj4g
PiAgICBzdWNjZXNzZnVsIHJ1biBhbmQgZGVidWcgaXMgbm90IG9uCj4gCj4gKEFscmVhZHkgY29u
dGFpbnMgU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PiAp
Cj4gCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQo+IAo+IEhhdmUgYSBuaWNlIGRheSA6KQo+IAo+IFRob21hcwo+
IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
