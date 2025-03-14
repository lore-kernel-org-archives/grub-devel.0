Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42EEFC282DE
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 03:35:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsvov-0001My-Eu; Thu, 13 Mar 2025 23:34:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tsvot-0001Mh-SH
 for grub-devel@gnu.org; Thu, 13 Mar 2025 23:34:47 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tsvor-0007ch-PB
 for grub-devel@gnu.org; Thu, 13 Mar 2025 23:34:47 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-43cfba466b2so15457435e9.3
 for <grub-devel@gnu.org>; Thu, 13 Mar 2025 20:34:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741923281; x=1742528081; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=OqNmgUJetOBBsqEW/lD+Y+r3GOTxLbU1fqTIYQ9MSoM=;
 b=Cj8B6JSKxaFLIN+t4avxbV5jLRHRIVmYtb5iiNvee6j5wRiJQe5A7KJvwieyJSoIee
 tyLXoLrNrrwCfYzdLDqFidxdyBU47jovXSTSuopGTN2JABq/QH1sfmp87xSMNiBNShUV
 61N3lh7u+HWtX0z7BPupFoz6OTPv1OCTp7Us/HAYXc3roBTO+ew2SfUPyQaSSSGIu6C+
 UaxCj0w//qf95fD4/lgHf+51D4ej5bywX14Gra3pJhwKRLeqXtDtIZ/wcBzDWTVv6vOW
 Mi/zAVCMUc2sZu2XNG4O0gFBo88SA1cnXLxumhQ7u0qbS4MYSroD/m7/3T/bfKjpCv6f
 H4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741923281; x=1742528081;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OqNmgUJetOBBsqEW/lD+Y+r3GOTxLbU1fqTIYQ9MSoM=;
 b=ShsdvnTdpmfuYyx0z48qApVZW2VeAqQ+lUuRRKytm36OngYFLdIU3ESpafUwk7zSFF
 D5hr8xzEKGbdb3t4QTKOSFQghktVnaawfNnAdmvmja9CH5kBsasdUofS9YytyknXoMMR
 4OEDxos2LTlIyJ/HOCZG6QsVX21AKK6ejws7X6jFsRQAJYObfasZV8SrbAcjSt84P7kI
 coqhndVKLXzNyPuLzUZMXTMax9lG1fcyLBaQz/fvJUGEn8swM7WlMPsc55+XFrs0eU01
 UdIEkup2j/RC3vBSC545oOLVE2vmwbPPhbhY0bPUp5GqCcKzuTYz0wmoegIYbu4J3sqV
 tOhg==
X-Gm-Message-State: AOJu0YxyzxhLxkE9RSRs8gP3JGgRSRZnZ0z9ainxudl7GR7hXwSNZKBi
 TphUsOcTMumq9kgKpAqjRLNnmRsHUM2+9g8qufxu8YtXCECbyp5ItRVjYzgUbWQ=
X-Gm-Gg: ASbGnctsqH6vvp6Jb9RgMckpUgAx/G04+u+zkMlMWgdkW1g5FD5tSRc568AKaLoRVPE
 kHBEkLUGZqFSWsGu4QjwQw2dNJQcYnjcuUHIgDcAPdF6H18LOgs1FwijDRXUvatGOnNLjRc5Kji
 2FgM4s4pKaIvgKMHmeKMvqciWv6Cm1SjxeQx+6Tnmkyp+MlZ253gNVoowbTpZ7GpFxxyLIocAvh
 1m1+DPjCy5uN/87irlSEmrw8xWvzyAeBcqFnJQP3g7zJq+Y8d+QBmnPT2EJnKpyC9YSy3snzR+H
 mTPZ8hkLPH6oozZPy1k7EgGogR3u7lj9AtCzVf0G+KtOQzV2BaKQiSnA9jxPlQaQ3+aHW6m96g=
 =
X-Google-Smtp-Source: AGHT+IFRjpEIcdo6HuDyYdbJEEN8w1Lrq+YIVJmXelip7hZl4Iub4t+cJxV8Xvggj9xZXHsSUyetdA==
X-Received: by 2002:a05:600c:1d15:b0:43c:e481:3353 with SMTP id
 5b1f17b1804b1-43d1ec8e42fmr11185435e9.17.1741923281447; 
 Thu, 13 Mar 2025 20:34:41 -0700 (PDT)
Received: from GaryLaptop (111-240-143-44.dynamic-ip.hinet.net.
 [111.240.143.44]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-73711694b2csm2139159b3a.129.2025.03.13.20.34.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Mar 2025 20:34:40 -0700 (PDT)
Date: Fri, 14 Mar 2025 11:34:31 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 01/10] tpm2_key_protector: dump PCRs on policy fail
Message-ID: <qslykjbdsfnrx3stzxwopydemogndcdszw7nshkxgep6cgynrx@hp5kboszq3xe>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-2-glin@suse.com>
 <20250313134215.6ocu2ig3mueckyfg@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313134215.6ocu2ig3mueckyfg@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=glin@suse.com; helo=mail-wm1-x333.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDI6NDI6MTVQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjA0QU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gUENSIG1pc21hdGNoaW5nIGlzIG9uZSBjb21tb24g
Y2F1c2Ugb2YgVFBNIGtleSB1bnNlYWxpbmcgZmFpbC4gU2luY2UgdGhlCj4gPiBzeXN0ZW0gbWF5
IGJlIGNvbXByb21pc2VkLCBpdCBpcyBub3Qgc2FmZSB0byBib290IGludG8gT1MgdG8gZ2V0IHRo
ZSBQQ1IKPiA+IHZhbHVlcyBhbmQgVFBNIGV2ZW50bG9nIGZvciB0aGUgZnVydGhlciBpbnZlc3Rp
Z2F0aW9uLgo+ID4KPiA+IFRvIHByb3ZpZGUgc29tZSBoaW50cywgR1JVQiBub3cgZHVtcHMgUENS
cyBvbiBwb2xpY3kgZmFpbCwgc28gdGhlIHVzZXIKPiA+IGNhbiBjaGVjayB0aGUgY3VycmVudCBQ
Q1IgdmFsdWVzLiBQQ1IgMH4xNSBhcmUgY2hvc2VuIHRvIGNvdmVyIHRoZQo+ID4gZmlybXdhcmUs
IGJvb3Rsb2FkZXIsIGFuZCBPUy4KPiA+Cj4gPiBUaGUgc2FtcGxlIG91dHB1dDoKPiA+Cj4gPiBQ
Q1IgTWlzbWF0Y2hpbmchIENoZWNrIGZpcm13YXJlIGFuZCBib290bG9hZGVyIGJlZm9yZSB0eXBp
bmcgcGFzc3BocmFzZSEKPiAKPiBzL01pc21hdGNoaW5nL01pc21hdGNoLwo+IAo+IFRoaXMgc3Vn
Z2VzdHMgdGhhdCB0aGlzIGR1bXAgbWF5IG5vdCBiZSBwcm9kdWNlZCBieSB0aGUgY29kZSBiZWxv
dy4KPiBQbGVhc2UgZml4IGl0IGFzIG5lZWRlZC4KPiAKVXJnaCwgSSBmb3Jnb3QgdG8gdXBkYXRl
IHRoZSBjb21taXQgbWVzc2FnZS4KCj4gPiBUUE0gUENSIFtzaGEyNTZdOgo+ID4gICAwMDogMTE1
Yzg5YmZhMGU1OWUwNTBjZGE1ZDI2NjQwMzFkMjI1MzA1ZjM1ODJjZjBjMmFmY2I3YzFmMWFjMmE3
Y2Y4ZAo+ID4gICAwMTogMDc5YjNlYWRjYTI1ZTEwMjQ4ZGFlYTRiMWQ1MDhlNWNmYjcwM2RiMjgz
ODZiZTgwOWEwYjM3NWMwYTBhODBhNQo+ID4gICAwMjogMmNkOGVjM2RlNmEwN2UxZmQzOTY3NjEw
MGRiNTdiYTYyMzcyZTgyMGMxOTgxMmZlZTU1ODk5ZjY1NzQ2ZTE5Mgo+ID4gICAwMzogOTQyM2I1
ODVkNGVhYzA1Yzk3YTBjMDZiY2E4ODk4YWQwY2E1MTlhNmI4MTBkY2I5MTEyOWJjZGMxMGY0YjEx
Mgo+ID4gICAwNDogZmEzNmJmNWM5MTEwZDM4OTFmMDQwZTIxNDZkMTU3NDg0Y2Q0MTEyM2ZhOGZh
ZjRiYzZiOTFkYjNkMTJiNzBjYQo+ID4gICAwNTogMTNlOWVhOWUzOGU1MjU4ZTZlZTJiNmFlOTRh
M2NlY2UwMTM3NDkwZWY5NWM2NWNhYWFjMTBjZGY1ZTFiYzQwZAo+ID4gICAwNjogM2FjMTBkNzQ5
MDU0YTgxODgwNjc4OGY0ZTRlYWEyZmI0ZGQ3ZDEzY2UwZTk5ZGMxNzUxNDViNjNjMzRiYjcxYwo+
ID4gICAwNzogYTY2NTdhNjBmNzc5MjhjYWQ2MTRhN2FkMTUzYWI5YWUwYmVkNDhlMzNiNzAzNDhh
ZTExYTI2NzYyMDAyYjNiYwo+ID4gICAwODogNDJlMDRmNWJhYzE5NjU1MzVjYjZiZGIzMGM2MmJi
MTk5YjFiYTIxZDFlYzZiMjJkMGRhMTU5ZGZjOTI1YjhiYgo+ID4gICAwOTogNWM4M2U4YmU3OWQ0
YTQzMmU2ZDQwOTYxMGRlMzg5ZWU2ZjFhYzBjMTkzZjM4ZDg0YTlmZjk0ZjM2MGJkNDU4Ygo+ID4g
ICAxMDogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMAo+ID4gICAxMTogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gICAxMjogMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gICAx
MzogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMAo+ID4gICAxNDogODk0ZGQ4ZTRjYTFiYjYyZTA1NWY2NzRmOTM5MGEzOWM0NjQz
ZWJkZDEwMTQ3MDJmZWVmMDAwYzQ3ZTM2YTAwMwo+ID4gICAxNTogMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gICAxNjog
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMAo+ID4gICAxNzogZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ID4gICAxODogZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ID4gICAxOTogZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZgo+ID4gICAyMDogZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ID4gICAyMTogZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZgo+ID4gICAyMjogZmZmZmZm
ZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZmZm
Zgo+ID4gICAyMzogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gZXJyb3I6IGZhaWxlZCB0byB1bnNlYWwgc2VhbGVkIGtl
eSAoVFBNMl9VbnNlYWw6IDB4OTlkKS4KPiA+IGVycm9yOiBubyBrZXkgcHJvdGVjdG9yIHByb3Zp
ZGVkIGEgdXNhYmxlIGtleSBmb3IgbHVrcyAoYWYxNmU0OGYtNzQ2Yi00YTEyLWFhZTEtYzE0ZGNl
ZTQyOWUwKS4KPiA+Cj4gPiBJZiB0aGUgdXNlciBoYXBwZW5zIHRvIGhhdmUgdGhlIFBDUiB2YWx1
ZXMgZm9yIGtleSBzZWFsaW5nLCB0aGUgUENSIGR1bXAKPiA+IGNhbiBiZSB1c2VkIHRvIGlkZW50
aWZ5IHRoZSBjaGFuZ2VkIFBDUnMgYW5kIG5hcnJvdyBkb3duIHRoZSBzY29wZSBmb3IKPiA+IGNs
b3NlciBpbnNwZWN0aW9uLgo+ID4KPiA+IFBsZWFzZSBub3RlIHRoYXQgdGhlIFBDUiBkdW1wIGlz
IHRydXN0d29ydGh5IG9ubHkgaWYgdGhlIEdSVUIgYmluYXJ5IGlzCj4gPiBhdXRoZW50aWMsIHNv
IHRoZSB1c2VyIGhhcyB0byBjaGVjayB0aGUgR1JVQiBiaW5hcnkgdGhvcm91Z2hseSBiZWZvcmUK
PiA+IHVzaW5nIHRoZSBQQ1IgZHVtcC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8
Z2xpbkBzdXNlLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+Cj4gCj4gSWYgeW91IGZpeCB0aGUgbml0IG1lbnRpb25lZCBhYm92ZSB5b3Ug
Y2FuIGFkZCBteSBSQiB0byB0aGlzIHBhdGNoLgo+CkknbGwgdXBkYXRlIHRoZSBjb21taXQgbWVz
c2FnZSBhbmQgYWRkIHlvdXIgUkIuCgpUaGFua3MsCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
