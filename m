Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D1A7CA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 08:33:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umTOY-0006mO-NO; Thu, 14 Aug 2025 04:33:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umTOX-0006mF-9i
 for grub-devel@gnu.org; Thu, 14 Aug 2025 04:33:09 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umTOT-0005C1-ND
 for grub-devel@gnu.org; Thu, 14 Aug 2025 04:33:09 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3b9e4193083so523928f8f.3
 for <grub-devel@gnu.org>; Thu, 14 Aug 2025 01:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755160382; x=1755765182; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=0iOAWQHGwntZbLyvmVU2hcucOI8F3RUMB+NdG2B3U+U=;
 b=f0LfwiHTVTy0VwFA2bFeJYTstrLnXynlSZmSqOfIrdIOMkG5RtSbb98K4juYnQ2AAh
 pbgOcjUb4mM73yU929EyIvLvEwP4K299G8EAotLZ76zUFaDSBIYKJdLRqaEtuHFCSYro
 +SEIILU8AOxILrDIXQR6gQ9VPYVnnYQME4DpUrcd0e1cGyZJFehFjBWrjB15VsBnB68D
 D0WyQ3m63GJXat/B1joFjXZGY01PcUOHhQwlaiFeELa65UtRf8HjuNP0YeRcEzsznEhC
 EPuU8XQa91c4xvDB/n26ePz6ffDOfHn/eBlCnodGXTWF0KrfCxnwF8mjFudvOY+YjYuq
 MSCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755160382; x=1755765182;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0iOAWQHGwntZbLyvmVU2hcucOI8F3RUMB+NdG2B3U+U=;
 b=nA2MNK9o8DGmrW+pynsJwy/JGz9cJrRic6N1JWB5yD5wvWcZnHl1lbbYqIGvp+NJyt
 B5XcPa1wCiqq+0fb3hfmXY25wRrwKw5sXOpzvXfCZtcJV9l8RopbCEYmTVeh3CATSMMm
 u2CYLPTUlHfKwTrIKybZU+0J7Q2oCGNKua5LRH5H+lKuMDc+zwxmNhgw8+JzC9zmTCcd
 p2npvBlA3NivWYUV20HC2ATTe+rkGF1fackCCPYhrDtkDJe971tJaYiC4I7haFDhR5CL
 auOZkCkD4R51ftuB2J5IEh5r9Rr/s7uxFtDpkzRGyfwdfN7I2t4cwHT7Dsct29V7PjHq
 ncIQ==
X-Gm-Message-State: AOJu0YwEoRUY1/c8xP1fcfQ/+SWpwpDDE9KobG6SuDECJ0ZSO+7YczBD
 2VigSEGfoyaf7lbU07h0b79a4Gv2k/b12Ha65is/4aOh+kAs8jv0Z0WNdCStkzyMV2xSFJLDRtF
 Iy39A
X-Gm-Gg: ASbGncuy0pCuqsKVypt/z3m22GxYV2sgaM+Qa8xhvl6kPdO3CCgQKd1mni4xF/nFJO1
 gqL2etdzOUxvW4rayu7Y9lN11GDKBPNDQuz/Yaf7VeoOeg4TUfTGd3hGblmZCH91ZCyoTJVHGv+
 oIbXztGhcmIRjJySssQ0iFw7jALb4d62XRUqSR0TbcnDj8N10USAda8krBnMgswjdOXJaJ4DuwK
 RukzGxApnaRUUcaYKGASKMHhw1rp6xgjtjwHqHB3MEl4vj5K+n3P332PqUTHCPi84GGFWlOEuRU
 IhwX3bx32uIU8AcQg6SgtL7E6JIzVu2WBaZaXSJTU5OXrL/RgRi5mQIQYyJzfFMZPGFCYRxzX2p
 ECY9VAjx1u9EIsFiOFnoPzpPfkyg5Wc+PSXLvWp6HZdACSXkpzRgZzQ==
X-Google-Smtp-Source: AGHT+IGKrRkMzj43rdEJvGblvRuEK7NrQxF8fUkT94sY3guhzF+6XcuJAPa9LC24msqVkFHNaUP++Q==
X-Received: by 2002:a5d:5f4a:0:b0:3b8:d493:31ed with SMTP id
 ffacd0b85a97d-3b9edf4454emr2014420f8f.47.1755160382073; 
 Thu, 14 Aug 2025 01:33:02 -0700 (PDT)
Received: from GaryLaptop (111-240-155-120.dynamic-ip.hinet.net.
 [111.240.155.120]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-76bd733580fsm32585223b3a.7.2025.08.14.01.33.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Aug 2025 01:33:01 -0700 (PDT)
Date: Thu, 14 Aug 2025 16:32:57 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/2] Optimize PBKDF2
Message-ID: <oj4m5tri6z2mzl6vsfjfodvygzy7c7ovm2f6nxgqpgkfzi6d2k@pafgqcys4gjm>
References: <20250814063242.21644-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250814063242.21644-1-glin@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Steffen Winterfeldt <snwint@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMTQsIDIwMjUgYXQgMDI6MzI6NDBQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhpcyBwYXRjaCBzZXJpZXMgYWRkcmVzc2VzIHBlcmZvcm1hbmNlIGlzc3VlcyBpbiB0aGUg
UEJLREYyCj4gaW1wbGVtZW50YXRpb24sIHdoaWNoIHByZXZpb3VzbHkgY2F1c2VkIHNpZ25pZmlj
YW50IGRlbGF5cyB3aGVuCj4gdW5sb2NraW5nIGVuY3J5cHRlZCBwYXJ0aXRpb25zLiBUaGUgY29k
ZSBoYXMgYmVlbiBvcHRpbWl6ZWQgdG8gZWxpbWluYXRlCj4gcmVkdW5kYW50IG1lbW9yeSBhbGxv
Y2F0aW9ucyBhbmQgdW5uZWNlc3NhcnkgaGFzaCBvcGVyYXRpb25zLgo+IAo+IFRoZXNlIGNoYW5n
ZXMgcmVzdWx0IGluIGEgc3Vic3RhbnRpYWwgaW1wcm92ZW1lbnQ6IGluIGxvY2FsIHRlc3Rpbmcs
IHRoZQo+IGRpc2sgdW5sb2NraW5nIHRpbWUgd2FzIHJlZHVjZWQgZnJvbSAxNSBzZWNvbmRzIHRv
IDQgc2Vjb25kcy4KPiAKPiBDcmVkaXQgdG8gU3RlZmZlbiBXaW50ZXJmZWxkdCBmb3IgcHJvdmlk
aW5nIGEgY3VzdG9tIFBCS0RGMiBpbXBsZW1lbnRhdGlvbgo+IHRoYXQgaGVscGVkIGlkZW50aWZ5
IHRoZXNlIGJvdHRsZW5lY2tzLgo+IApJIGZvcmdvdCB0byBpbmNsdWRlIHRoZSBTdGVmZmVuJ3Mg
Z2l0IHJlcG8gYXMgdGhlIHJlZmVyZW5jZS4KaHR0cHM6Ly9naXRodWIuY29tL3dmZWxkdC9ncnVi
Mi9wdWxsLzMKCkdhcnkgTGluCgo+IEdhcnkgTGluICgyKToKPiAgIGxpYi9jcnlwdG86IEludHJv
ZHVjZSBuZXcgSE1BQyBmdW5jdGlvbnMgdG8gcmV1c2UgYnVmZmVycwo+ICAgbGliL3Bia2RmMjog
T3B0aW1pemUgUEJLREYyIGJ5IHJldXNpbmcgSE1BQyBoYW5kbGUKPiAKPiAgZ3J1Yi1jb3JlL2Rp
c2svZ2VsaS5jICB8ICA0ICstCj4gIGdydWItY29yZS9saWIvY3J5cHRvLmMgfCA5MSArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0KPiAgZ3J1Yi1jb3JlL2xpYi9wYmtk
ZjIuYyB8IDIxICsrKysrKy0tLS0KPiAgaW5jbHVkZS9ncnViL2NyeXB0by5oICB8ICA4ICsrKy0K
PiAgNCBmaWxlcyBjaGFuZ2VkLCA4NyBpbnNlcnRpb25zKCspLCAzNyBkZWxldGlvbnMoLSkKPiAK
PiAtLSAKPiAyLjQzLjAKPiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
