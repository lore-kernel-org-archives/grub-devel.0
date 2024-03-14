Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57097C5475B
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 09:32:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkhR8-0000Op-0k; Thu, 14 Mar 2024 05:31:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkhQd-0000Ng-Bj
 for grub-devel@gnu.org; Thu, 14 Mar 2024 05:31:15 -0400
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkhQZ-0000Qy-Iv
 for grub-devel@gnu.org; Thu, 14 Mar 2024 05:31:10 -0400
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-29dd902adffso179470a91.0
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 02:31:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710408666; x=1711013466; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+rwb5oqQFsCQxahi/bVQs5Z69+pPSBgsWMhIQOKz5gw=;
 b=rhYBXk7OdYu7D9X0HKJ0V9xEfkA1gIpiEItDC7ToD5eaWdbmhYDZHADDjHuMdR5G8a
 jOqw+qQGSEh3wUU/VZ5mdnTfllWkkApMKCPAB4TK1PyXPI4FUmfiG0a3T5gALFiKPx+N
 IA1LWTlRDaO5xSO2QoOw1zOtoYhgThzuVo9gA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710408666; x=1711013466;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+rwb5oqQFsCQxahi/bVQs5Z69+pPSBgsWMhIQOKz5gw=;
 b=OErXgTY8NEH3qp4fPUh/VgD5d2V0tzTUVNCA/QfD8xwQy/migs0YbgAr1Lk8safetd
 KyzNRE6VDEeocuWG0ncPvKzulVj4h00/kHQIWIQwb37FBu0mAwpy+j5GMOyRmOBfNE3A
 v+TYgtbcbJRDk9/PbbSHe5El1HEx0zCgJ6WV/g6kzat0z3lF+TN6Nh8YZu608coO39aS
 rOvNrdZrOdFWswkT4av9m99I7jZpnk0nMvTxLdH7hE3xfCPe4rNWmnj7RQ/jevYDnKI5
 Izm+wkbMXqeB2aNFqleXITB4r//2kP5I0LnyJYJHGlNzQdDEj5SH3CrWqQzGrylVZm3j
 CyXA==
X-Forwarded-Encrypted: i=1;
 AJvYcCXq+iXi76Ivy1Ekv3YvMOg4ypLQYuPTlNbPFl2bAeWQcGlRbu0Ij7X2iEIwK3u5YENGL1rNzPq/RDEFL6cxe7G8wI0=
X-Gm-Message-State: AOJu0Yx2lcz9/3yv5NexuzWRiuuuVYkc26K9pj4+0bphD6LPY//Tup7z
 /TixMjWpA5A1/KyzMV0+xPnXbZcb1sS8yhFKsbDgqGCME/8NKU/TRX2pjAqq7Yf10yxrCDShfJ1
 /99XfN1PV3WVlQdNdgjaWQzL899n8MPiE2o69
X-Google-Smtp-Source: AGHT+IEUOg1KYg94duL74iAVK63VnYRkbZwhJ59ARuVjLYmHNKeKlhACEdoiZMKrshTTQKcSTakDxiFHS+Eg1Pk67Ag=
X-Received: by 2002:a17:90b:3912:b0:29d:dd40:cdc3 with SMTP id
 ob18-20020a17090b391200b0029ddd40cdc3mr432200pjb.18.1710408665939; Thu, 14
 Mar 2024 02:31:05 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
 <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
In-Reply-To: <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
Date: Thu, 14 Mar 2024 09:30:54 +0000
Message-ID: <CAG7k0Ep6fDfjKXj-iwuGh=pF_BS-1EaT9kRm1xJTZ=bmt=3+rA@mail.gmail.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
To: Jan Beulich <jbeulich@suse.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTQsIDIwMjQgYXQgNzoyNOKAr0FNIEphbiBCZXVsaWNoIDxqYmV1bGljaEBz
dXNlLmNvbT4gd3JvdGU6Cj4KPiBPbiAxMy4wMy4yMDI0IDE2OjA3LCBSb3NzIExhZ2Vyd2FsbCB3
cm90ZToKPiA+IEluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9h
ZCB0eXBlcywgc3BlY2lmeSBhIG5ldwo+ID4gb3B0aW9uYWwgUEUgYmluYXJ5IGxvYWQgdHlwZS4g
VGhpcyBuZXcgdHlwZSBpcyBhIHVzZWZ1bCBhZGRpdGlvbiBzaW5jZQo+ID4gUEUgYmluYXJpZXMg
Y2FuIGJlIHNpZ25lZCBhbmQgdmVyaWZpZWQgKGkuZS4gdXNlZCB3aXRoIFNlY3VyZSBCb290KS4K
Pgo+IEFuZCB0aGUgY29uc2lkZXJhdGlvbiB0byBoYXZlIEVMRiBzaWduYWJsZSAoYnkgd2hhdGV2
ZXIgZXh0ZW5zaW9uIHRvCj4gdGhlIEVMRiBzcGVjKSB3ZW50IG5vd2hlcmU/Cj4KCkknbSBub3Qg
c3VyZSBpZiB5b3UncmUgcmVmZXJyaW5nIHRvIHNvbWUgb25nb2luZyB3b3JrIHRvIGNyZWF0ZSBz
aWduYWJsZQpFTEZzIHRoYXQgSSdtIG5vdCBhd2FyZSBvZi4KCkkgZGlkbid0IGNob29zZSB0aGF0
IHJvdXRlIGJlY2F1c2U6CgoqIFNpZ25lZCBQRSBiaW5hcmllcyBhcmUgdGhlIGN1cnJlbnQgc3Rh
bmRhcmQgZm9yIFNlY3VyZSBCb290LgoKKiBIYXZpbmcgc2lnbmVkIEVMRiBiaW5hcmllcyB3b3Vs
ZCBtZWFuIHRoYXQgY29kZSB0byBoYW5kbGUgdGhlbSBuZWVkcwp0byBiZSBhZGRlZCB0byBTaGlt
IHdoaWNoIGNvbnRyYXZlbmVzIGl0cyBnb2FscyBvZiBiZWluZyBzbWFsbCBhbmQKc2ltcGxlIHRv
IHZlcmlmeS4KCiogSSBjb3VsZCBiZSB3cm9uZyBvbiB0aGlzIGJ1dCB0byBteSBrbm93bGVkZ2Us
IHRoZSBFTEYgZm9ybWF0IGlzIG5vdApiZWluZyBhY3RpdmVseSB1cGRhdGVkIG5vciBpcyB0aGUg
c3RhbmRhcmQgb3duZWQvbWFpbnRhaW5lZCBieSBhCnNwZWNpZmljIGdyb3VwIHdoaWNoIG1ha2Vz
IHVwZGF0aW5nIGl0IGRpZmZpY3VsdC4KCiogVG9vbHMgd291bGQgbmVlZCB0byBiZSB1cGRhdGVk
L2RldmVsb3BlZCB0byBhZGQgc3VwcG9ydCBmb3Igc2lnbmluZwpFTEYgYmluYXJpZXMgYW5kIGlu
c3BlY3RpbmcgdGhlIHNpZ25hdHVyZXMuCgpJIGFtIG9wZW4gdG8gc3VnZ2VzdGlvbnMgb2YgY291
cnNlIGJ1dCBJJ20gbm90IHN1cmUgd2hhdCBiZW5lZml0cyB0aGVyZQp3b3VsZCBiZSB0byBnb2lu
ZyB0aGUgRUxGIHJvdXRlLgoKUm9zcwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
