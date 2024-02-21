Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E54FEC48BF6
	for <grub-devel@archiver.kernel.org>; Wed, 21 Feb 2024 08:11:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rchgY-0003mC-TF; Wed, 21 Feb 2024 03:10:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rchgU-0003ha-Ek
 for grub-devel@gnu.org; Wed, 21 Feb 2024 03:10:33 -0500
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rchgR-0000Gg-QQ
 for grub-devel@gnu.org; Wed, 21 Feb 2024 03:10:30 -0500
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d09cf00214so71079901fa.0
 for <grub-devel@gnu.org>; Wed, 21 Feb 2024 00:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1708503020; x=1709107820; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Bo/K8g+UM+YVN88KgBBbMAGkWf5SKRJqyRrgVWinELs=;
 b=XAkgwekiuQzQY2ORNe6CCvVUX5AX2x6Sgc3ZnO4Xn9w8OZw+SCIsN4Z3K2XiGtI7uq
 w023gjLzGxeJyzt7AsVcWyJZ31of4bRSpA+lp0jOy3MGn+lDnOIDKGluBc9GqOnGMj1C
 l8A1dJNIgN754NAiNbW8oQ83uRbzhFsSb5mGRQmsxX2YAe1vjJF+mwFajAnQIM6Jc+B2
 /pFkdHYUzLpabmT5jTjdu723jC5YfIUoG/EGpyc6PSvMIJTwvmYj7RoqZdOydHbSgDHp
 yJFB7D5BczGArIT4DkSqsoidAikC5qj+JlwibsGrNDY/c/D2fhshNqwKOIn3d5CYPU/m
 kgEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708503020; x=1709107820;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Bo/K8g+UM+YVN88KgBBbMAGkWf5SKRJqyRrgVWinELs=;
 b=lajhlARpds3eo246G6RCAPkzHHOSNYndwD9nJVcUVHj1HHKU+l8E0B+CxYTFFei9tx
 MW/GjOHsFetCHm/4lBC3ZsS1IHRAnrqncABv1NBmVTXGkC8mHbdRdV/hG4Jr0EL65zRw
 CZuBzHbGxg4ugRlqttMyqvrpKdpXCQmCMLYTixPzuQVAbEDgqQWKnhgQmzwaCkI+fmYC
 dCHpBuvj3LGXRPTUpSY0AoQKb5sl6wBWRECWZSdJNQjsAHjMcIzt17uT0Fe7q1hmwQAf
 +jMpDqLwXqMNfGFu84NKt1ySkHqRdXujd+JOYTl919+msqSxyWXGjGdrOjJ85phnw91v
 1WdQ==
X-Gm-Message-State: AOJu0Yyg7tZNkN/WKL8p4/ohowCRP7LFQRK9hxtIYIw35oUgarAomP4S
 9lbEetnZ0WyvrmYwA46A/9zpddIfSeHpkIR9SFPYenA1AzjTWlqkAi9s4tCt3PI=
X-Google-Smtp-Source: AGHT+IHzazW+Awe1VTEpv6kCuAGH+sfXDu3NHSXZ2HAPuaHXMECqVzGvo4sjssC0CdtpHX3zxUIMlA==
X-Received: by 2002:a2e:a308:0:b0:2d2:3998:adaf with SMTP id
 l8-20020a2ea308000000b002d23998adafmr4953685lje.32.1708503020469; 
 Wed, 21 Feb 2024 00:10:20 -0800 (PST)
Received: from GaryLaptop (111-240-133-170.dynamic-ip.hinet.net.
 [111.240.133.170]) by smtp.gmail.com with ESMTPSA id
 w6-20020a17090a6b8600b00298f2ad430csm9802079pjj.0.2024.02.21.00.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Feb 2024 00:10:19 -0800 (PST)
Date: Wed, 21 Feb 2024 16:10:14 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v9 00/22] Automatic Disk Unlock with TPM2
Message-ID: <20240221081014.k7aqqx6bguqulawc@GaryLaptop>
References: <20240205073955.1171-1-glin@suse.com>
 <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZcUyc/8Wvy/3axiE@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDg6NTg6NDNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEhleSwKPiAKPiBBZGRpbmcgUGF0cmljay4uLgo+IAo+IE9uIE1vbiwgRmViIDA1LCAy
MDI0IGF0IDAzOjM5OjMzUE0gKzA4MDAsIEdhcnkgTGluIHdyb3RlOgo+ID4gR0lUIHJlcG8gZm9y
IHY5OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi11bmxvY2stdjkKPiA+
Cj4gPiBUaGlzIHBhdGNoIHNlcmllcyBpcyBiYXNlZCBvbiAiQXV0b21hdGljIFRQTSBEaXNrIFVu
bG9jayIoKjEpIHBvc3RlZCBieQo+ID4gSGVybmFuIEdhdHRhIHRvIGludHJvZHVjZSB0aGUga2V5
IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiA+IHRvIEdSVUIyLCBhbmQgdGhp
cyBjb3VsZCBiZSBhIHVzZWZ1bCBmZWF0dXJlIGZvciB0aGUgc3lzdGVtcyB0bwo+ID4gaW1wbGVt
ZW50IGZ1bGwgZGlzayBlbmNyeXB0aW9uLgo+IAo+IFNhZGx5IHRoaXMgcGF0Y2ggc2V0IGhhdmUg
bWFueSBpc3N1ZXMuLi4KPiAKPiBUaGUgZ2l0IGNvbXBsYWlucyBpbiB0aGUgZm9sbG93aW5nIHdh
eS4uLgo+IAo+ICAgQXBwbHlpbmc6IGFzbjFfdGVzdDogdGVzdCBtb2R1bGUgZm9yIGxpYnRhc24x
Cj4gICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDoxMzc0OiBuZXcgYmxhbmsgbGluZSBhdCBFT0Yu
Cj4gICB3YXJuaW5nOiAxIGxpbmUgYWRkcyB3aGl0ZXNwYWNlIGVycm9ycy4KV2lsbCBiZSBmaXhl
ZCBpbiB2MTAuCgo+ICAgQXBwbHlpbmc6IGxpYnRhc24xOiBBZGQgdGhlIGRvY3VtZW50YXRpb24K
PiAgIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjkwOiB0cmFpbGluZyB3aGl0ZXNwYWNlLgo+ICAg
LmdpdC9yZWJhc2UtYXBwbHkvcGF0Y2g6OTI6IHRyYWlsaW5nIHdoaXRlc3BhY2UuCj4gICAuZ2l0
L3JlYmFzZS1hcHBseS9wYXRjaDo5OTogdHJhaWxpbmcgd2hpdGVzcGFjZS4KPiAgIC5naXQvcmVi
YXNlLWFwcGx5L3BhdGNoOjEwMjogdHJhaWxpbmcgd2hpdGVzcGFjZS4KPiAgIC5naXQvcmViYXNl
LWFwcGx5L3BhdGNoOjEwODogdHJhaWxpbmcgd2hpdGVzcGFjZS4KPiAgIHdhcm5pbmc6IHNxdWVs
Y2hlZCA4MCB3aGl0ZXNwYWNlIGVycm9ycwo+ICAgd2FybmluZzogODUgbGluZXMgYWRkIHdoaXRl
c3BhY2UgZXJyb3JzLgo+IApUaG9zZSB3aGl0ZXNwYWNlcyBuYXR1cmFsbHkgZXhpc3QgaW4gdGhl
IHR3byAncGF0Y2gnIGZpbGVzIGFkZGVkIGluIHRoaXMKY29tbWl0LCBzbyBpdCdzIGhhcmQgdG8g
YXZvaWQgdGhlIHdhcm5pbmcuCgo+IFRoZSBkZXZlbG9wZXJzIG1hbnVhbCBkb2VzIG5vdCBidWls
ZCBkdWUgdG8gZm9sbG93aW5nIGVycm9ycy4uLgo+IAo+ICAgZ3J1Yi1kZXYudGV4aTo2MTY6IG1p
c3BsYWNlZCB7Cj4gICBncnViLWRldi50ZXhpOjYxNjogbWlzcGxhY2VkIH0KPiAgIGdydWItZGV2
LnRleGk6NjE3OiBtaXNwbGFjZWQgewo+ICAgZ3J1Yi1kZXYudGV4aTo2MTc6IG1pc3BsYWNlZCB9
Cj4gICBncnViLWRldi50ZXhpOjU4MDogd2FybmluZzogbm9kZSBgbGlidGFzbjEnIGlzIG5leHQg
Zm9yIGBtaW5pbHpvJyBpbiBzZWN0aW9uaW5nIGJ1dCBub3QgaW4gbWVudQo+ICAgZ3J1Yi1kZXYu
dGV4aTo1OTk6IHdhcm5pbmc6IHVucmVmZXJlbmNlZCBub2RlIGBsaWJ0YXNuMScKPiAgIGdydWIt
ZGV2LnRleGk6NTk5OiB3YXJuaW5nOiBub2RlIGBtaW5pbHpvJyBpcyBwcmV2IGZvciBgbGlidGFz
bjEnIGluIHNlY3Rpb25pbmcgYnV0IG5vdCBpbiBtZW51Cj4gICBncnViLWRldi50ZXhpOjU5OTog
d2FybmluZzogbm9kZSBgVXBkYXRpbmcgRXh0ZXJuYWwgQ29kZScgaXMgdXAgZm9yIGBsaWJ0YXNu
MScgaW4gc2VjdGlvbmluZyBidXQgbm90IGluIG1lbnUKPiAgIGdydWItZGV2LnRleGk6NDk5OiBu
b2RlIGBVcGRhdGluZyBFeHRlcm5hbCBDb2RlJyBsYWNrcyBtZW51IGl0ZW0gZm9yIGBsaWJ0YXNu
MScgZGVzcGl0ZSBiZWluZyBpdHMgVXAgdGFyZ2V0Cj4gCldpbGwgYmUgZml4ZWQgaW4gdjEwLgoK
PiBBbmQgSSBoYXZlIGF0dGFjaGVkIHRoZSBDb3Zlcml0eSByZXBvcnQuIEFsbCBpc3N1ZXMgcmVw
b3J0ZWQgdGhlcmUgaGF2ZQo+IHRvIGJlIGZpeGVkLiBJZiB5b3UgY2Fubm90IGZpeCBhbiBpc3N1
ZSB5b3UgaGF2ZSB0byBleHBsYWluIHdoeSB5b3UKPiBjYW5ub3QgZG8gdGhhdCBhbmQgd2hhdCBp
cyBwb3RlbnRpYWwgaW1wYWN0IG9uIHRoZSBjb2RlIHN0YWJpbGl0eSwKPiBzZWN1cml0eSwgZXRj
Lgo+IApJJ20gd29ya2luZyBvbiB0aGF0IGFuZCB3aWxsIGZpeCB0aGVtIGluIHYxMC4KCj4gUGxl
YXNlIGRvIG5vdCBmb3JnZXQgdG8gY2hlY2sgY29kZSB3aGljaCB5b3UgYWRkIGFkaGVyZSB0byBH
UlVCIGNvZGluZwo+IHN0eWxlIFsxXS4gR29vZCBleGFtcGxlIGlzIGluIGdydWItY29yZS9rZXJu
L2VmaS9zYi5jIHRvby4gT2YgY291cnNlCj4gdGhpcyByZXF1aXJlbWVudCBkb2VzIG5vdCBhcHBs
eSB0byB0aGUgbGlicyB3aGljaCB5b3UgaW1wb3J0Lgo+IAo+IEFkZGl0aW9uYWxseSwgcGxlYXNl
IENDIHBhdHJpY2suY29scEBvcmFjbGUuY29tIG5leHQgdGltZS4gSGUgaXMKPiBpbnRlcmVzdGVk
IGluIHRoaXMgcGF0Y2ggc2V0IGRldmVsb3BtZW50Lgo+IApBZGRlZCBQYXRyaWNrIHRvIG15IHBh
dGNoIHNlbmRpbmcgc2NyaXB0LgoKVGhhbmtzLAoKR2FyeSBMaW4KCj4gRGFuaWVsCj4gCj4gWzFd
IGh0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvZ3J1Yi9tYW51YWwvZ3J1Yi1kZXYvZ3J1Yi1k
ZXYuaHRtbCNDb2Rpbmctc3R5bGUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
