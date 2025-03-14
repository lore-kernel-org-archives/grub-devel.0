Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55F0EC282EC
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 07:59:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tszwo-0003Jn-AM; Fri, 14 Mar 2025 03:59:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszwe-0003HW-Tk
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:59:05 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszwc-0001W1-Ks
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:59:04 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-38a25d4b9d4so1029767f8f.0
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 00:59:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741939140; x=1742543940; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=xg7Y91gBMQT/VxgGVITUwO6scFGuQs3Zx8XQaNpyPJo=;
 b=cFlqpHxRvkBs7ZJQcUI5ORZbUbbSbsGqrGazHJp7pONgMu8b6seAPvj9mcIOfuzDzi
 eSSngqfB4TP3E4FXtLjcDsMwnrsflFliXiw0aYPKzREYOlHYE1J1GqG5aYzuI8rq1TvE
 ZUn5uPE1uKJn9kcsmL1OuTMCZhmd+QOprKY/TNkcslfYTdV9bBlA43wnn/Mkt5U5EoHc
 59dU66ew1RI6JKnx+ksnvwzjEvJ5c+AgfO2XM9nkOGAYbx5tMnYn8VqeUi5htWn0+x9N
 RjWmZr9cJ/stJpDA+WwSKG/iANjK9pMdji1X2SBiQwfx3ImuY5qTJ/pMrXhanDDrZD0z
 maoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741939140; x=1742543940;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xg7Y91gBMQT/VxgGVITUwO6scFGuQs3Zx8XQaNpyPJo=;
 b=v4FePTDPPf9ZmJWxIGaDgp7IvLGpiw7OMxcHcVpLwE02xbS7hTg7jHkzjf5vshZG7w
 9LngTWi1RKzQDxxBOZ/MmUvm1K1yccL1Rgspfl0N9fGEZbW7UTlnPP0W23ogbUztO6QB
 FTxHs4BhIxlqOCOcOo16fjBEt1FK66S6b/ejVFp/2guyxCOuqNRTpVpxuhBSMkQK3KE+
 eKjZR0GwF2YoIAUYMLC9E3NU08FFU+GMfLMwv2QQJaJ7v7KEKDcHmBCpMEPnareHaJcs
 jyET+Hm3MP0DlxXlf1x1+HR6dPdiGHeU9W0sCpP1nozOs+vuqpT4nX/II/LFfheaw+yg
 Q1SQ==
X-Gm-Message-State: AOJu0YwKFeiwjXAtyQpXs385Z9wPhaN1cYpk5Imx5cTmGzXe1gzmN0qx
 sPvAFKzP4Nu/7dlhhkh4vbEKAkD+f9HffG+27QWy/maD9T7bbDdBCs4rzVr4SYFCXoTBj/zMntL
 6
X-Gm-Gg: ASbGncvZHVY2WBhuFOws0I1UJ5vlvkXWeOttJOx82OQLSsWayVWi2TSuoYsnog9eR4R
 LqmRaF7vGxpy7whRGuR1EyMKsnmG97wUCEM9WZYRzFwB/6b38fMtoYU5AIukBixSpQMXS94R12X
 IHR0k3R9JExTkeJNEQmg8vMGRtwJYwwBqBzNm3lheZsLi4Le7rfDM4oelE5R+gnDnP6S2VLMJyx
 Ol67aJgq+osqa0U0tAxplz/QuzTRuR5W9WyRzAD3q9Idz9jrh7vV+kiYO2xkgkhbO8oTaXpd64g
 ZXjY8SQlGt3KGdESnDGx5Ps5DLfFOUxofXQzWSptC2OQq3T19503aQQ//McdwD+zLBfj+3lJ1w=
 =
X-Google-Smtp-Source: AGHT+IEJ41cN5uTlMc3gbk3y5I8zTxnTVMc3/aHklvPpPV7qv6UQb9DsqdxejRJ8lZXkbe0wS4HcXQ==
X-Received: by 2002:a05:6000:1f84:b0:391:2df9:772d with SMTP id
 ffacd0b85a97d-3971e2ae168mr2225309f8f.13.1741939139675; 
 Fri, 14 Mar 2025 00:58:59 -0700 (PDT)
Received: from GaryLaptop (111-240-143-44.dynamic-ip.hinet.net.
 [111.240.143.44]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-301536320e1sm529060a91.36.2025.03.14.00.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 00:58:59 -0700 (PDT)
Date: Fri, 14 Mar 2025 15:58:54 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 10/10] docs: Update NV index mode of TPM2 key protector
Message-ID: <5q3hpcvo4vvygdbvaf4x6lscroakc4qc2xextsw5zkeuih2ynf@vch4mgs3fxqa>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-11-glin@suse.com>
 <20250313142747.azh4xmmnyvyzqnmu@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313142747.azh4xmmnyvyzqnmu@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDM6Mjc6NDdQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjEzQU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gVGhpcyBjb21taXQgdXBkYXRlcyB0aGUgTlYgaW5k
ZXggbW9kZSBzZWN0aW9uIGFuZCB0aGUgZ3J1Yi1wcm90ZWN0Cj4gPiBzZWN0aW9uIHRvIHJlZmxl
Y3QgdGhlIHJlY2VudCBjaGFuZ2VzIGluIFRQTTIga2V5IHByb3RlY3RvciBhbmQKPiA+IGdydWIt
cHJvdGVjdC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
PiA+IC0tLQo+ID4gIGRvY3MvZ3J1Yi50ZXhpIHwgMTg5ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTY3IGluc2Vy
dGlvbnMoKyksIDIyIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9kb2NzL2dydWIu
dGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gPiBpbmRleCBhYmE0M2UzNWUuLjhhOGEyM2U0NCAxMDA2
NDQKPiA+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gPiArKysgYi9kb2NzL2dydWIudGV4aQo+ID4g
QEAgLTkwNDQsNDYgKzkwNDQsMTIxIEBAIFdoZW4vQWZ0ZXIgdGhlIHNoaW0gb3IgR1JVQiBhcmUg
dXBkYXRlZCwgaXQgb25seSByZXF1aXJlcyB0byBydW4gdGhlIGxhc3QKPiA+ICBAc3Vic2VjdGlv
biBOViBpbmRleCBtb2RlCj4gPgo+ID4gIEluc3RlYWQgb2Ygc3RvcmluZyB0aGUgc2VhbGVkIGtl
eSBpbiBhIGZpbGUsIE5WIGluZGV4IG1vZGUgdXNlcyB0aGUgVFBNCj4gPiAtbm9uLXZvbGF0aWxl
IG1lbW9yeSB0byBzdG9yZSB0aGUgc2VhbGVkIGtleS4KPiA+ICtub24tdm9sYXRpbGUgbWVtb3J5
IHRvIHN0b3JlIHRoZSBzZWFsZWQga2V5IGFuZCBjb3VsZCBiZSB1c2VmdWwgd2hlbiBhY2Nlc3Np
bmcKPiA+ICt0aGUgZmlsZSBpcyBub3QgcG9zc2libGUuCj4gPgo+ID4gLVRoZSBmb2xsb3dpbmcg
c2FtcGxlIGNvbW1hbmRzIHVzZSB0cG0yLXRvb2xzIChAdXJse2h0dHBzOi8vZ2l0aHViLmNvbS90
cG0yLXNvZnR3YXJlL3RwbTItdG9vbHN9KQo+ID4gLWNvbW1hbmRzIHRvIHNlYWwgQGZpbGV7bHVr
cy5rZXl9IGludG8gdGhlIHNwZWNpZmljIE5WIGluZGV4OiBAa2JkezB4ODEwMDAwMDB9Lgo+ID4g
K0hvd2V2ZXIsIHRoZSBMaW51eCByb290IHVzZXIgbXVzdCBiZSBjYXJlZnVsIHdobyBzaGUvaGUg
Z2l2ZXMgYWNjZXNzIHRvIHRoZQo+ID4gK1RQTSAodHNzIGdyb3VwKSBzaW5jZSB0aG9zZSB1c2Vy
cyB3aWxsIGFsc28gYmUgYWJsZSB0byBtb2RpZnkgdGhlIE5WIGluZGV4Cj4gPiArdGhhdCdzIGhv
bGRpbmcgdGhlIGtleS4KPiA+Cj4gPiAtRmlyc3QsIHdlIG5lZWQgdG8gY3JlYXRlIHRoZSBvYmpl
Y3QgZmlsZSBmb3IgdGhlIHByaW1hcnkga2V5LCBpLmUuIHN0b3JhZ2UKPiA+IC1yb290IGtleSAo
U1JLKSB3aXRoIHRoZSBkZWZhdWx0IGtleSBzZXR0aW5ncyBpbiBHUlVCOiBTSEEyNTYgaGFzaCBh
bGdvcml0aG0KPiA+IC1hbmQgRUNDIGtleSBhbGdvcml0aG0uCj4gPiArVGhlcmUgYXJlIHR3byB0
eXBlcyBvZiBUUE0gaGFuZGxlcyBzdXBwb3J0ZWQgYnkgTlYgaW5kZXggbW9kZTogcGVyc2lzdGVu
dAo+ID4gK2hhbmRsZSBhbmQgTlYgaW5kZXggaGFuZGxlLgo+ID4gKwo+ID4gK0BzdWJzdWJzZWN0
aW9uIFBlcnNpc3RlbnQgaGFuZGxlCj4gPiArCj4gPiArVGhlIHJhbmdlIG9mIHBlcnNpc3RlbnQg
aGFuZGxlcyBpcyBmcm9tIEBrYmR7MHg4MTAwMDAwMH0gdG8gQGtiZHsweDgxRkZGRkZGfS4KPiA+
ICtUaGUgcGVyc2lzdGVudCBoYW5kbGUgaXMgZGVzaWduZWQgdG8gbWFrZSBUUE0gb2JqZWN0cyBw
ZXJzaXN0ZW50IHRocm91Z2gKPiA+ICtwb3dlciBjeWNsZXMsIGFuZCBvbmx5IFRQTSBvYmplY3Rz
LCBzdWNoIGFzIFJTQSBvciBFQyBrZXlzLCBhcmUgYWNjZXB0ZWQuCj4gPiArVGh1cywgVFBNIDIu
MCBLZXkgRmlsZSBmb3JtYXQgaXMgbm90IHN1cHBvcnRlZCBieSBwZXJzaXN0ZW50IGhhbmRsZXMu
IFRoZQo+ID4gK2ZvbGxvd2luZyBzaG93cyB0aGUgQGNvbW1hbmR7Z3J1Yi1wcm90ZWN0fSBjb21t
YW5kIHRvIHNlYWwgdGhlIGRpc2sga2V5Cj4gPiArQGZpbGV7bHVrcy5rZXl9IGludG8gdGhlIHBl
cnNpc3RlbnQgaGFuZGxlIEBrYmR7MHg4MTAwMDAwMH0gd2l0aCB0aGUgUENScwo+ID4gK0BrYmR7
MCwyLDQsN30uCj4gCj4gQWdhaW4sIHRoaXMgcGFyYWdyYXBoIHNlZW1zIHRvIGNvbnRhaW4gY29u
dHJhZGljdGluZyBzZW50ZW5jZXMuIEkgdGhpbmsKPiB0aGUgbWlzc2luZyBwYXJ0IGlzIGV4cGxh
bmF0aW9uIHdoYXQga2luZCBvZiBmb3JtYXQgaXMgdXNlZCB0byBzdG9yZQo+IGx1a3Mua2V5IGlm
IHRoZSAiVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgaXMgbm90IHN1cHBvcnRlZCIuCj4gCkknbGwg
Y2hhbmdlIGl0IHRvICJvbmx5IHRoZSByYXcgZm9ybWF0IGlzIHN1cHBvcnRlZCIuCgpHYXJ5IExp
bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
