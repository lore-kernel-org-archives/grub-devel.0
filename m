Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D9448CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:08:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gRq-0002Fl-GV; Fri, 17 Oct 2025 05:08:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gRo-0002Ef-I3
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:08:28 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gRk-0000H4-F2
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:08:28 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-42420c7de22so855714f8f.1
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:08:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760692100; x=1761296900; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JA5XMlAE3Sr+MzpmT1JfsR8nG44aW9tuWG4+1YjPg1w=;
 b=bXZj3NJwfnGfd/Pwnf6uB1Z6HGCxwo13X7NjJxq+yeKoloSTSrZm6B1SYkc4i3Pw90
 OeyNMT+akY30EEx95YSl6mJirCotYLx/IPdH+9c+ObCRO952F5XjlmWHZZMLzya0aBzh
 IuMkxadMytMcq6qXvKNt+peYHjIn5bWA69i2IzIQaZa9O0tkmhGJBAl/QfXag7Ygyk8G
 aptfVyBLOyOKpJwwd9gYBVINYjhchtjVapbeah+8Z9+yx3hh76Tg+v2n7hV6+ltmrfq0
 m1nMuXRGemWckbIong5URNzj7VYWacS/+MwZM2v//hlnRL07GsCWBk47w/OxH76fA/zC
 Rlsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760692100; x=1761296900;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JA5XMlAE3Sr+MzpmT1JfsR8nG44aW9tuWG4+1YjPg1w=;
 b=XlawNMybAY8WhGQQ0Lcxxq/r27iZ/0a3U4UMbLkIk/mE/USjWy8yh1wy0OncmQivdt
 0Ua1HwLhoA4vAZGxGu702w9iwEwxtp7FOozGe0x+T7ln9RQtu3t0NV2Cva95nrJz3fIQ
 Mwqh18BaRjGSF27TI9WkJZg+kEoAZ/KUcqbclZDNZ3QIr+IM7+BGs9PV+du5Gn+s5kAj
 UtcuJzkvSssJElojsv0l4E9/m5E0+Y7v8NDErsw1YkzNwXVOjpsOwjjIWGU6JgYtdEy4
 YSpfTFOkD8VouptXnKgf+iUhfdzCgWvWn/BqS2kGHcHXYj3MJ6yO2pgkO3SPYxFRiJr3
 cI2g==
X-Gm-Message-State: AOJu0YzQqwe0eM0i4L6v/xOTJv73Z4nJo4QrYOV0pf4UGX7tUMDtx3TR
 sJMCrlrjTLPNejR7PJ5wlAmmBWvm7qWLWjp0IjieSyKncnYhG9NQWPrzomnopX+mkjk=
X-Gm-Gg: ASbGncuyCmV0mFwpDnmc2xJ4C8U0sb0Idt1LM7sRjldXQbn8YJzzlzIgqXPNtd1d+QD
 0itB8xg59RX0Az0D9mcec5Huuqn2TcH3aTzGLaFz5RIW6L91rJJ+UnSk3r6x8XF9RJeZ4r6Ai5o
 8GuqE36RZoXJbT5U6vWWoSLk+mfKHmVsVn27k8VdAqyhZO/gcLJSKq6u6Nx4AAgZp2vWv0Tezko
 AQFB19MnIT6RTGarsSoglpDDKNNF87KY+hQsEQxuhLBdh+8TMnj1N4PSGkIhSkLsH+/MtL7ae+k
 9QiFrPWF5tUQ5v3C1Yow/RWJD7oNtBZcIurkuOXpjp+qKOaBsKtXXFwIS2EwmD09gf1MJSypPse
 fbSuOAEMzRsEZ6Mcu5xRhfURDrBkmgJ9NXSgBrsASV6EaTDoRfKsia5/AG0kBJtJyiyvtyAtmzR
 RlD9hO3hzbZ/E/0ySxQft5BoJ+DqlIwxmbbczCCig5ItmRZgKeT1xVRSfUWhoNSFkpP28OG89Ds
 3QjvwA=
X-Google-Smtp-Source: AGHT+IFA1uJHo/BCG5xVeVKRRsj3DXKeCf5mBsGUccZBKMKaqiJOtunh8uKlT+S+wH5D1S4CBSk5tg==
X-Received: by 2002:a05:6000:2287:b0:3d1:8d1e:8e9 with SMTP id
 ffacd0b85a97d-42704d94472mr1991906f8f.32.1760692099737; 
 Fri, 17 Oct 2025 02:08:19 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-33bcfc12f82sm980908a91.12.2025.10.17.02.08.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:08:19 -0700 (PDT)
Date: Fri, 17 Oct 2025 17:08:17 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v5 03/12] btrfs: add environment block to reserved header
 area
Message-ID: <sjg4tb6b2zhd4xmcqf7hmvk5v6sipusoc67s6avm72qb3fptgg@n7obnda5qnxy>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251016065157.370313-1-mchang@suse.com>
 <20251016065157.370313-4-mchang@suse.com>
 <20251016182940.ayyqe7rcjl3sqm7y@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251016182940.ayyqe7rcjl3sqm7y@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=mchang@suse.com; helo=mail-wr1-x431.google.com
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

T24gVGh1LCBPY3QgMTYsIDIwMjUgYXQgMDg6Mjk6NDBQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDE2LCAyMDI1IGF0IDAyOjUxOjQ4UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cgpbc25pcF0KCj4gPiArCj4gPiArLyoKPiA+ICsg
KiBmc19lbnZibGtfc3BlYyBkZXNjcmliZXMgdGhlIGZpbGUtc3lzdGVtIHNwZWNpZmljIGxheW91
dCBvZiByZXNlcnZlZCByYXcKPiA+ICsgKiBibG9ja3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9j
a3MuIEF0IHByZXNlbnQgb25seSBCdHJmcyBpcyBzdXBwb3J0ZWQuIE90aGVyCj4gPiArICogZmls
ZS1zeXN0ZW1zIG1heSBiZSBhZGRlZCBpZiB0aGV5IHByb3ZpZGUgYSBzaW1pbGFyIGZhY2lsaXR5
IGFuZCBhdm9pZCB0aGUKPiA+ICsgKiBsaW1pdGF0aW9uIG9mIHdyaXRpbmcgdG8gQ09XLgo+ID4g
KyAqCj4gPiArICogTm90ZTogSWYgdGhpcyB0YWJsZSBpcyBtb2RpZmllZCwgYWxzbyB1cGRhdGUK
PiA+ICsgKiBncnViLWNvcmUvZnMvYnRyZnMuYzo6YnRyZnNfaGVhZCwgd2hpY2ggZGVmaW5lcyB0
aGUgbGF5b3V0IGluIHRoZSBCdHJmcwo+ID4gKyAqIGhlYWRlciBhbmQgZXhwb3J0cyBHUlVCX0VO
Vl9CVFJGU19PRkZTRVQsIHNvIHRoYXQgYm90aCBzdGF5IGNvbnNpc3RlbnQuCj4gPiArICovCj4g
PiArc3RhdGljIGZzX2VudmJsa19zcGVjX3QgZnNfZW52YmxrX3NwZWNbXSBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSkgPSB7Cj4gPiArICB7ICJidHJmcyIsIEdSVUJfRU5WX0JUUkZTX09GRlNFVCwg
R1JVQl9ESVNLX1NFQ1RPUl9TSVpFIH0sCj4gCj4gT25seSB0aGlzIGxpbmUgZm9ybSB0aGlzIGh1
bmsgYmVsb25ncyB0byB0aGlzIHBhdGNoLiBUaGUgdHlwZWRlZiBhbmQKPiB2YXJpYWJsZSBkZWZp
bml0aW9uIHNob3VsZCBiZSBtb3ZlZCB0byBuZXh0IHBhdGNoICh5ZWFoLCB0aGUgZnJhbWV3b3Jr
Cj4gc2hvdWxkIGRvIG5vdGhpbmcgdW50aWwgQnRyZnMgcGF0Y2ggaXMgYXBwbGllZCkuIEFuZCB0
aGlzIHBhdGNoIHNob3VsZAo+IGJlIGxhc3Qgb25lIGFkZGluZyBCdHJmcyBzdXBwb3J0IHRvIGZ1
bGx5IHJlYWR5IGVudmJsayBmcmFtZXdvcmsuCgpJIGhhdmUganVzdCBzZW50IHY2IGZvciByZXZp
ZXcgd2l0aCB0aGUgc3VnZ2VzdGVkIGNoYW5nZXMgbWFkZSwgcGxlYXNlCmhlbHAgdG8gdGFrZSBh
IGxvb2suCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gPiArICB7IE5VTEwsIDAsIDAgfQo+ID4gK307
Cj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
