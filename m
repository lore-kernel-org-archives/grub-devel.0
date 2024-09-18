Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C33E2CAC5B2
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 03:12:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sql7L-0003U7-55; Tue, 17 Sep 2024 23:12:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sql7I-0003Tf-T0
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:12:33 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sql7G-00004t-W7
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:12:32 -0400
Received: by mail-wr1-x443.google.com with SMTP id
 ffacd0b85a97d-374c3400367so4576825f8f.2
 for <grub-devel@gnu.org>; Tue, 17 Sep 2024 20:12:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726629148; x=1727233948; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=Z6iDVtz1yw2A0RWkII2kjji92m7cUZKc6KK71vrRUJ0=;
 b=AoefIfiuHpKI03Gu70/NeiaO7svqB+vgTtcsx9S3FUOvHxK05V5OUPD6wezvxzESh0
 FebEr8U+Bs/TzMSvn2vQaqibrlrlEqQLAWiiRDH6+iaZ7GuGpVe7ugcrOfINNGlY90zD
 umdIQsAH4BWkKUD+Tju1qJ4IL3Sf+wF4uDeEH/cyxvjEN+rtvv59vwGZF/7BJPNU8PEc
 1PPYYf9GLAJCyy3QnbKyXq5yjUmDdwgj4rKBssNFMSqpG0sjjuW5LzyzLUn1silsSw+S
 R0qkvoesIsVbejrE4oAHrrPHcruqwgeAaAGhca0Qnbhxk47qi46qwC7ULtUJvgUmGa6y
 xezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726629148; x=1727233948;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Z6iDVtz1yw2A0RWkII2kjji92m7cUZKc6KK71vrRUJ0=;
 b=L07jtOB+L+krm+U2NijVrdw/V3f+375bnRvslhbnrVBbEy6iCgmMVe8EK1gVZPZpYV
 FgAcZIVqtq4OauxewJnMfTAAD0A/tNANaKiOP4amELQbc/HKbB77ye2fvgM3I1PZXXSF
 9BF62nszbxvSYU4I7eSpd2wMyxIQdw0SaxxNie0IHz/QhymCdM+3AtJgTqnHWsFvCmSq
 kLXQgUlf/NPw1paXQhfMETMFLeFKDvyVUHXi9BLmISMxG92WygKToUIbHS1uvZcyoqf+
 VpKauUsuGydAH1DUeAKWeEq38Sc3z4DSWBSxLwIkk9Jem/W1bLygLKcKPf+gg3y/ddRh
 BNpg==
X-Gm-Message-State: AOJu0YzY4GalJc9dPEqQzLXYevNH/OLz+GwrZeQF7/KVIia8XS2ga8A0
 IW0cCMipuGvfqW7kH3nlQQZlQfyqC/SwLvcUi2qAS52TnbuLpsXInQ/r4F4KQUu24y+HQOuzQud
 W5n0Q1Q==
X-Google-Smtp-Source: AGHT+IFl1toUs/Nj+eicEaBYeBmThJoZFUNdEIX//FHqZ9yOnRRAk1WZIP9bCGekBMwb6PF6Phypfw==
X-Received: by 2002:a5d:5f88:0:b0:374:c8b7:63ec with SMTP id
 ffacd0b85a97d-378d61e2888mr20958302f8f.21.1726629147350; 
 Tue, 17 Sep 2024 20:12:27 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2dd609d2adesm278926a91.54.2024.09.17.20.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Sep 2024 20:12:26 -0700 (PDT)
Date: Wed, 18 Sep 2024 11:12:22 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20240918031222.zdlpsuk3lgewwcno@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
 <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
 <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
 <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
 <8b9859d4-1953-4c1b-a456-46a2feed1d78@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8b9859d4-1953-4c1b-a456-46a2feed1d78@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=glin@suse.com; helo=mail-wr1-x443.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBTZXAgMTcsIDIwMjQgYXQgMDM6MjM6MDBQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzE2LzI0IDE6NDIgUE0sIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4g
PiAKPiA+IAo+ID4gT24gOS8xNS8yNCAxMTozNSBQTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiA+IE9u
IE1vbiwgU2VwIDE2LCAyMDI0IGF0IDEwOjI0OjAzQU0gKzA4MDAsIEdhcnkgTGluIHdyb3RlOgo+
ID4gPiA+IE9uIEZyaSwgU2VwIDEzLCAyMDI0IGF0IDEwOjMyOjM5QU0gLTA0MDAsIFN0ZWZhbiBC
ZXJnZXIgd3JvdGU6Cj4gPiA+ID4gPiAKPiA+ID4gPiA+IAo+ID4gPiA+ID4gT24gOS82LzI0IDU6
MTAgQU0sIEdhcnkgTGluIHdyb3RlOgo+ID4gPiA+ID4gPiBHSVQgcmVwbyBmb3IgdjE5OiBodHRw
czovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi11bmxvY2stdjE5Cj4gPiA+ID4gPiA+
IAo+ID4gPiA+ID4gPiBUaGlzIHBhdGNoIHNlcmllcyBpcyBiYXNlZCBvbiAiQXV0b21hdGljIFRQ
TSBEaXNrCj4gPiA+ID4gPiA+IFVubG9jayIoKjEpIHBvc3RlZCBieQo+ID4gPiA+ID4gPiBIZXJu
YW4gR2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBhbmQgVFBN
MiBzdGFjawo+ID4gPiA+ID4gPiB0byBHUlVCMiwgYW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwg
ZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8KPiA+ID4gPiA+ID4gaW1wbGVtZW50IGZ1bGwgZGlz
ayBlbmNyeXB0aW9uLgo+ID4gPiA+ID4gPiAKPiA+ID4gPiA+ID4gVG8gc3VwcG9ydCBUUE0gMi4w
IEtleSBGaWxlIGZvcm1hdCgqMiksIHBhdGNoIDF+Nyw5LTE2Cj4gPiA+ID4gPiA+IGFyZSBncmFi
YmVkIGZyb20KPiA+ID4gPiA+ID4gRGFuaWVsIEF4dGVucydzICJhcHBlbmRlZCBzaWduYXR1cmUg
c2VjdXJlIGJvb3Qgc3VwcG9ydCIKPiA+ID4gPiA+ID4gKCozKSB0byBpbXBvcnQKPiA+ID4gPiA+
ID4gbGlidGFzbjEgaW50byBncnViMi4gQmVzaWRlcywgdGhlIGxpYnRhc24xIHZlcnNpb24gaXMg
dXBncmFkZWQgdG8KPiA+ID4gPiA+ID4gNC4xOS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBv
cmlnaW5hbCBwYXRjaC4KPiA+ID4gPiA+IAo+ID4gPiA+ID4gCj4gPiA+ID4gPiBJIHdhcyBnb2lu
ZyB0byB0cnkgaXQgb3V0IG5vdyAob24gYSBwcGM2NCBtYWNoaW5lKSBidXQgZmFpbAo+ID4gPiA+
ID4gdG8gY29uZmlndXJlIGl0Lgo+ID4gPiA+ID4gVGhlIGNvbmZpZ3VyZSBhbmQgYnVpbGQgd29y
ayBvbiB0aXAgb2YgbWFzdGVyLgo+ID4gPiA+ID4gCj4gPiA+ID4gPiA+IGdpdCBjbGVhbiAteGRm
IDsgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS1wcmVmaXg9L3Vzcgo+ID4gPiA+ID4gWy4u
Ll0KPiA+ID4gPiA+IFVzaW5nIHB5dGhvbjMuLi4KPiA+ID4gPiA+IEltcG9ydGluZyB1bmljb2Rl
Li4uCj4gPiA+ID4gPiBJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCj4gPiA+ID4gPiBJbXBvcnRpbmcg
bGlidGFzbjEuLi4KPiA+ID4gPiA+IGNwOiBjYW5ub3Qgc3RhdCAnZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS9saWIvKi5bY2hdJzogTm8gc3VjaCBmaWxlIG9yCj4gPiA+ID4gPiBkaXJlY3RvcnkKPiA+
ID4gPiBUaGF0J3Mgd2VpcmQuIFRoZSBzZWNvbmQgcGF0Y2gsICJsaWJ0YXNuMTogaW1wb3J0IGxp
YnRhc24xLTQuMTkuMCIsCj4gPiA+ID4gaW1wb3J0cyB0aGUgbGlidGFzbjEgZmlsZXMgaW50byBn
cnViLWNvcmUvbGliL2xpYnRhc24xLywgYW5kIHRob3NlCj4gPiA+ID4gc291cmNlIGZpbGVzIGFy
ZSBzdXBwb3NlZCB0byBleGlzdCB3aGVuIGFwcGx5aW5nIHRoZSBwYXRjaCBtZW50aW9uZWQKPiA+
ID4gPiBiZWxvdy4KPiA+ID4gPiAKPiA+ID4gPiBJJ2xsIGRvIGEgdGhvcm91Z2ggY2hlY2sgZm9y
IHRoYXQuLi4KPiA+ID4gPiAKPiA+ID4gSSBzdWNjZXNzZnVsbHkgYnVpbHQgdGhlIHBhdGNoZXMg
b24gYSBmcmVzaGx5LWNsb25lZCBncnViIGdpdCByZXBvLgo+ID4gPiBTaW5jZSB5b3UgbWVudGlv
bmVkIHBwYzY0LCBJIHdvbmRlciBpZiBpdCdzIGNhdXNlZCBieSB0aGUgY29uZmxpY3RzIHdpdGgK
PiA+ID4gdGhlIFBvd2VyUEMgU2VjdXJlIEJvb3QgcGF0Y2hlcz8KPiA+IAo+ID4gSSB0b29rIHlv
dXIgc2VyaWVzIGZyb20gdGhlIG1haWxpbmcgbGlzdCB3aXRoIHRoZSBiNCB0b29sLiBGb3Igc29t
ZQo+ID4gcmVhc29uIDAyLzMzIGlzIG1pc3NpbmcgdGhlcmUsIG1heWJlIGJlY2F1c2UgaXQgaXMg
dG9vIGJpZy4KPiA+IAo+ID4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC8yMDI0
MDkxNjAzMzU0My5nemZ0dXJlNXE0bGp1dzRiQEdhcnlMYXB0b3AvVC8jdAo+ID4gCj4gPiBJIGNo
ZWNrZWQgb3V0IHlvdXIgcmVwbyBicmFuY2ggYW5kIHRoZXJlIEkgY2FuIGNvbmZpZ3VyZSBidXQg
dGhlbiBydW4KPiA+IGludG8gdGhpcyBpc3N1ZSBoZXJlOgo+ID4gCj4gPiB0ZXN0cy9hc24xL3Rl
c3RzL1Rlc3Rfb3ZlcmZsb3cuYzogSW4gZnVuY3Rpb24g4oCYdGVzdF9vdmVyZmxvd+KAmToKPiA+
IHRlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlm
dCBvZiBuZWdhdGl2ZQo+ID4gdmFsdWUgWy1XZXJyb3I9c2hpZnQtbmVnYXRpdmUtdmFsdWVdCj4g
PiAgwqDCoCA0OCB8wqDCoMKgwqDCoMKgIHVuc2lnbmVkIGxvbmcgbnVtID0gKChsb25nKSBHUlVC
X1VJTlRfTUFYKSA8PCAyOwo+ID4gIMKgwqDCoMKgwqAgfMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIF5+Cj4gPiBjYzE6IGFsbCB3YXJuaW5ncyBiZWluZyB0cmVhdGVk
IGFzIGVycm9ycwo+ID4gCj4gPiBJdCdzIHRoZSBjYXN0IHRvICdsb25nJyB0aGF0IHRoaXMgZ2Nj
IGNvbXBsYWlucyBhYm91dC4gSWYgSSByZW1vdmUgdGhlCj4gPiBjYXN0IHRoZW4gaXQgd29ya3Mu
Cj4gPiAKPiA+ICQgZ2NjIC0tdmVyc2lvbgo+ID4gZ2NjIChVYnVudHUgOS40LjAtMXVidW50dTF+
MjAuMDQuMikgOS40LjAKPiA+IENvcHlyaWdodCAoQykgMjAxOSBGcmVlIFNvZnR3YXJlIEZvdW5k
YXRpb24sIEluYy4KPiA+IFRoaXMgaXMgZnJlZSBzb2Z0d2FyZTsgc2VlIHRoZSBzb3VyY2UgZm9y
IGNvcHlpbmcgY29uZGl0aW9ucy7CoCBUaGVyZSBpcyBOTwo+ID4gd2FycmFudHk7IG5vdCBldmVu
IGZvciBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
Cj4gCj4gSSBnb3QgdGhpcyBlcnJvciB3aGVuIGxpYnRhc24xIHdhcyBub3QgaW5zdGFsbGVkIG9u
IHRoZSBob3N0LiBEbyB5b3Ugc3RpbGwKPiBuZWVkIGxpYnRhc24xIGluc3RhbGxlZCBub3cgdGhh
dCBpdHMgcGFydCBvZiB0aGUgcmVwbyB3aXRoIHlvdXIgc2VyaWVzPwo+IAo+IGNoZWNraW5nIGZv
ciBsaWJudnBhaXIuaC4uLiBubwo+IGNoZWNraW5nIGZvciBsaWJ6ZnNfaW5pdCBpbiAtbHpmcy4u
LiBubwo+IGNoZWNraW5nIGZvciBhc24xX3dyaXRlX3ZhbHVlIGluIC1sdGFzbjEuLi4gbm8KPiBj
b25maWd1cmU6IGVycm9yOiBncnViLXByb3RlY3Qgd2FzIGV4cGxpY2l0bHkgcmVxdWVzdGVkIGJ1
dCBjYW4ndCBiZQo+IGNvbXBpbGVkIChuZWVkIGxpYnRhc24xIGxpYnJhcnkpClRoZXJlIGFyZSBz
ZXZlcmFsIGRpc2FibGVkIGZ1bmN0aW9ucyBpbiB0aGUgYnVpbHQtaW4gbGlidGFzbjEsIGFuZCBv
bmUKb2YgdGhlbSBpcyBhc24xX3dyaXRlX3ZhbHVlKCkuIEdydWItcHJvdGVjdCBuZWVkcyB0aGUg
ZnVuY3Rpb24gdG8gY3JlYXRlCnRoZSBhc24xIG9iamVjdCwgYnV0IEdSVUIgaXRzZWxmIG9ubHkg
bmVlZHMgdGhlIHBhcnNpbmcgZnVuY3Rpb25zLCBzbyBpbgp0aGUgZW5kIEkgbWFrZSBncnViLXBy
b3RlY3QgdG8gdXNlIHRoZSBleHRlcm5hbCBsaWJ0YXNuMS4KCkdhcnkgTGluCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
