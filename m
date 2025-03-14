Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98A1FC282EC
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 07:57:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tszuy-00026e-Gx; Fri, 14 Mar 2025 03:57:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszup-00025l-27
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:57:11 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszum-0001P4-5U
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:57:10 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-390cf7458f5so1466690f8f.2
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 00:57:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741939025; x=1742543825; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=yd896zU26dZdF7EQk4H2S8Y0Pes8n2j2hAAGtk8lQlo=;
 b=IJMHK7WN6bZagKSBNVslsk5z71AwmF2HayJgCBef3pplEHbvupLRWsjHQ/NnU5TdKu
 Nf8Tv8KcPR+h3zConK0I6J3DhG9m+gU8F1G/DTy26zCrw8WddEjlWz4lH07c6MmViu22
 Ii/fwHVOcTZA82mI9+BB4Ec3CLFo2FXUhW6sVVMb7kCT1R6cyy4vrQHhSQzA8WLM1Kh+
 QVZnbuptbbXNscOvJY88ZYQL9GMly2wYf37QBhV9ZPiWBKpHFvi4JTDuhxzhPIPKDV6s
 QlERnYuGC2+q95KENjxH8DTic8oyUKDZroiA1G3Izcjg93q1+Sxy7WJ3LgNRQP+v0tL/
 NuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741939025; x=1742543825;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yd896zU26dZdF7EQk4H2S8Y0Pes8n2j2hAAGtk8lQlo=;
 b=t7nNSXxgvtLUyr8ni2RWNe6yGKGjU8EtLvRDPr0sLJlwgcIp/QnHY4i/wlErQM1YNr
 loiDIYxVQwLNzwl/vLaG66aQjEQ+h31zghOmsix9crcRYQQbVoCL8esMxuRxTEjiecJ6
 vqjdjjaT3keZDIAu4DHOLvWgIbQVYVjx1uqNvnRCsPoBQ05W3OnPi9HDCIa2C4T7ac5M
 21H6fIz57ubDAbww6ITvzx6RMf5lPogWhEuJgKdED02I/rqv+r8GktOcnnMpfdr4Rp7X
 uiX8ZV+PcmMUn2Bg7V6pkaBNwa4rlVZmHay8rQ68Oc4MRGgWkjDGwbZv/xe8K/CvFcud
 UQ3Q==
X-Gm-Message-State: AOJu0YzLMta5aBN6e+ipBH1Z7b9UXJ72AKAl/7LFC9xGPeG7V58oNNtX
 YfqmElzcoB5DjdSi46QOxOeCQmpn/AyWPDY5OleZBinFA7Hr1luw2tzaO4g4gJRW7Buo7Qp3ED1
 2
X-Gm-Gg: ASbGncvS/251MMEKbODF2N//pmDOHTWpx/u3a0pjkmieTD53yDiKB/n3WVsbuhX/fd4
 RfQxo4gEQC4XovHWyede0iRHm+6TmnofvAG7R6wCpLdXXijTviBTqrzn7TAoQ4ziz0gOd0tkBOJ
 LSS3Brka/LfgwhU6M6bwLNLgM+cp9A9OV7kfy/wSn82sFIsz3cSEpANGN4fXX0eiiNRhrPvUZZ2
 Py641K6qojqxvujGkkHsp6vZ69MMcqPmUpNC4VMbcdWhu+EBFy8fJvRBFgLbOimUT6sUBaFdqcn
 EeEoFuwfXkZzgbQrBYQbsBP9FdcTj+HqrRidq4cWrEhopXhpnu0QYJHZrcxk0grcm+0QTxOETA=
 =
X-Google-Smtp-Source: AGHT+IHWaj6UAItz1XmJaJMUq4/NZ2PZnTDPrNohdD/Xvlk3YefQqvLFIjJmnqcU0/kTc9bVpJNlog==
X-Received: by 2002:a5d:64c9:0:b0:391:2c67:7999 with SMTP id
 ffacd0b85a97d-39720779405mr2060543f8f.48.1741939025490; 
 Fri, 14 Mar 2025 00:57:05 -0700 (PDT)
Received: from GaryLaptop (111-240-143-44.dynamic-ip.hinet.net.
 [111.240.143.44]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-301535347f8sm531574a91.28.2025.03.14.00.57.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 00:57:05 -0700 (PDT)
Date: Fri, 14 Mar 2025 15:57:01 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 08/10] util/grub-protect: Support NV index mode
Message-ID: <ebi3seifbsdkf6chakbqpebkfi4wbmfjtai3n7w67btgc5oj5c@6nk6kvobxsfy>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-9-glin@suse.com>
 <20250313141724.boszvdyzvvzdqdqw@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313141724.boszvdyzvvzdqdqw@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDM6MTc6MjRQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjExQU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gVGhpcyBjb21taXQgaW1wbGVtZW50cyB0aGUgbWlz
c2luZyBOViBpbmRleCBtb2RlIHN1cHBvcnQgaW4KPiA+ICdncnViLXByb3RlY3QnLiBOViBpbmRl
eCBtb2RlIHN0b3JlcyB0aGUgc2VhbGVkIGtleSBpbiB0aGUgVFBNCj4gPiBub24tdm9sYXRpbGUg
bWVtb3J5IChOVlJBTSkgaW5zdGVhZCBvZiBhIGZpbGUuIFRoZXJlIGFyZSB0d28gc3VwcG9ydGVk
Cj4gPiB0eXBlcyBvZiBUUE0gaGFuZGxlcy4KPiA+Cj4gPiAxLiBQZXJzaXN0ZW50IGhhbmRsZSAo
MHg4MTAwMDAwMH4weDgxRkZGRkZGKQo+ID4gICAgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgKC0t
dHBtMmtleSkgaXMgbm90IHN1cHBvcnRlZCBkdWUgdG8gdGhlCj4gPiAgICBsaW1pdGF0aW9uIG9m
IHBlcnNpc3RlbnQgaGFuZGxlcy4gVGhpcyAnZ3J1Yi1wcm90ZWN0JyBjb21tYW5kCj4gPiAgICBz
ZWFscyB0aGUga2V5IGludG8gdGhlIHBlcnNpc3RlbnQgaGFuZGxlIDB4ODEwMDAwMDAuCj4gCj4g
SXQgc2VlbXMgdG8gbWUgdGhlc2UgdHdvIHNlbnRlbmNlcyBhcmUgY29udHJhZGljdGluZyBvbmUg
YW5vdGhlci4KPiBJIHRoaW5rIGF0IGxlYXN0IG9uZSBvZiB0aGVtIHNob3VsZCBiZSBleHBhbmRl
ZCBvciByZXBocmFzZWQuCj4gCkknbGwgcmVwaHJhc2UgaXQgbGlrZToKCiJPbmx5IHRoZSByYXcg
Zm9ybWF0IGlzIHN1cHBvcnRlZCBkdWUgdG8gdGhlIGxpbWl0YXRpb24gb2YgcGVyc2lzdGVudApo
YW5kbGVzIgoKPiA+ICAgIyBncnViLXByb3RlY3QgXAo+ID4gICAgICAgLS1wcm90ZWN0b3I9dHBt
MiBcCj4gPiAgICAgICAtLWFjdGlvbj1hZGQgXAo+ID4gICAgICAgLS10cG0yLWJhbms9c2hhMjU2
IFwKPiA+ICAgICAgIC0tdHBtMi1wY3JzPTcsMTEgXAo+ID4gICAgICAgLS10cG0yLWtleWZpbGU9
bHVrcy1rZXkgXAo+ID4gICAgICAgLS10cG0yLW52aW5kZXg9MHg4MTAwMDAwMAo+ID4KPiA+IDIu
IE5WIGluZGV4IGhhbmRsZSAoMHgxMDAwMDAwfjB4MUZGRkZGRikKPiA+ICAgIEJvdGggVFBNIDIu
MCBLZXkgRmlsZSBmb3JtYXQgYW5kIHRoZSByYXcgZm9ybWF0IGFyZSBzdXBwb3J0ZWQgYnkgTlYK
PiA+ICAgIGluZGV4IGhhbmRsZXMuIEhlcmUgaXMgdGhlICdncnViLXByb3RlY3QnIGNvbW1hbmQg
dG8gc2VhbCB0aGUga2V5IGluCj4gPiAgICBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCBpbnRvIHRo
ZSBOViBpbmRleCBoYW5kbGUgMHgxMDAwMDAwLgo+ID4KPiA+ICAgIyBncnViLXByb3RlY3QgXAo+
ID4gICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gPiAgICAgICAtLWFjdGlvbj1hZGQgXAo+ID4g
ICAgICAgLS10cG0ya2V5IFwKPiA+ICAgICAgIC0tdHBtMi1iYW5rPXNoYTI1NiBcCj4gPiAgICAg
ICAtLXRwbTItcGNycz03LDExIFwKPiA+ICAgICAgIC0tdHBtMi1rZXlmaWxlPWx1a3Mta2V5IFwK
PiA+ICAgICAgIC0tdHBtMi1udmluZGV4PTB4MTAwMDAwMAo+ID4KPiA+IEJlc2lkZXMgdGhlICdh
ZGQnIGFjdGlvbiwgdGhlIGNvcnJlc3BvbmRpbmcgJ3JlbW92ZScgYWN0aW9uIGlzIGFsc28KPiA+
IGludHJvZHVjZWQuIFRvIHJlbW92ZSB0aGUgZGF0YSBmcm9tIGEgcGVyc2lzdGVudCBvciBOViBp
bmRleCBoYW5kbGUsCj4gPiBqdXN0IHVzZSAnLS10cG0yLW52aW5kZXg9SEFORExFJyBjb21iaW5p
bmcgd2l0aCAnLS10cG0yLWV2aWN0Jy4gVGhpcwo+ID4gc2FtcGxlIGNvbW1hbmQgcmVtb3ZlcyB0
aGUgZGF0YSBmcm9tIHRoZSBOViBpbmRleCBoYW5kbGUgMHgxMDAwMDAwLgo+ID4KPiA+ICAgIyBn
cnViLXByb3RlY3QgXAo+ID4gICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gPiAgICAgICAtLWFj
dGlvbj1yZW1vdmUgXAo+ID4gICAgICAgLS10cG0yLWV2aWN0IFwKPiA+ICAgICAgIC0tdHBtMi1u
dmluZGV4PTB4MTAwMDAwMAo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1
c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvZ3J1Yi1wcm90ZWN0LmMgfCAzNDMgKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMjg3
IGluc2VydGlvbnMoKyksIDU2IGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS91dGls
L2dydWItcHJvdGVjdC5jIGIvdXRpbC9ncnViLXByb3RlY3QuYwo+ID4gaW5kZXggNWI3ZTk1MmY0
Li40MGQ0YTNmYzUgMTAwNjQ0Cj4gPiAtLS0gYS91dGlsL2dydWItcHJvdGVjdC5jCj4gPiArKysg
Yi91dGlsL2dydWItcHJvdGVjdC5jCj4gCj4gWy4uLl0KPiAKPiA+ICtzdGF0aWMgZ3J1Yl9lcnJf
dAo+ID4gK3Byb3RlY3RfdHBtMl9yZW1vdmUgKHByb3RlY3RfYXJnc190ICphcmdzKQo+ID4gK3sK
PiA+ICAgIGdydWJfZXJyX3QgZXJyOwo+ID4KPiA+IC0gIGlmIChhcmdzLT50cG0yX2V2aWN0ID09
IDApCj4gPiArICBpZiAoYXJncy0+dHBtMl9ldmljdCA9PSBmYWxzZSkKPiAKPiBJIGFtIE9LIHdp
dGggY2hhbmdlcyBsaWtlIHRoaXMgb25lIGJ1dCB0aGV5IHNob3VsZCBiZSBkb2N1bWVudGVkIGlu
IHRoZQo+IGNvbW1pdCBtZXNzYWdlLgo+IApTdXJlLCBJJ2xsIGFkZHJlc3Mgc3VjaCBjaGFuZ2Vz
IGluIHRoZSBjb21taXQgbWVzc2FnZS4KCkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
