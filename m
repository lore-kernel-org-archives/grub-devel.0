Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAB56C52D7D
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 06:50:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seUIs-0002xg-4z; Thu, 15 Aug 2024 02:49:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seUIq-0002xC-GM
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:49:44 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seUIo-0006e2-QN
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:49:44 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2f136e23229so6405451fa.1
 for <grub-devel@gnu.org>; Wed, 14 Aug 2024 23:49:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1723704581; x=1724309381; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=nISHtmliTTMJUqdgffS67uvx4hCRCfDzmcRfiJmvcRI=;
 b=coVHwY7r6FAQB3S4RCAzPdSReVtY7Dz1GeVNkcfMwIdseB18Kq8ADkEJO2t82GLgAJ
 irlVMtTh0yXE/50QwveZtnlOQJ+5TGCzV0gqQljohqA18Qo//dqtA+4qEyAHRtvOXLsJ
 QAmqLIboPw6MRvTHfds6hlsurYRydOwM6or+UEilB2Fys5AyvAgnj5ZG306KNdDwJFl9
 AXahv6i8I0FLWRCaMDC5+7abmz1+ZMHdeiqEItqkFoQ36LdEB3UJo+mVrolXnM3oqN9Y
 3YsWJY5amjlF7JRgCN7Jo6eAGXA9HRV2bdBYLScxG1Kb9n8QivKwnfIdYi/8GneR9KLo
 jQVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723704581; x=1724309381;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nISHtmliTTMJUqdgffS67uvx4hCRCfDzmcRfiJmvcRI=;
 b=U/hPk7Sse49GzCQceDm24crcP4FpiqqGA5HNa6elpYblgA/RehoJYtafEOtu/1Ozii
 4+tk3nl6WJ/DRA5SpfGL3/R2CWyQzM1s4WAUBJJCSKqdfLypJH8sq8e24HvKDaygmOY6
 eeon2yx2JinjQJeoAm9eFiL+6Su13aC5Q9DQLrz5Dy7fINB+F2MHjxI4anMk33J7a9Mc
 cTVkpqe+cvDDpz34AKDsL4RQziRVPAZHl6PdnQHkC5w4CvxrBUT8NwL6gjkZKWaL78O/
 SH/eJn4/aFmAAR0BjlDWCmVG5ewj7nsjKocKbvvzLRCYcqT9v+tN1jJO0+hfQbbg8LZY
 sldw==
X-Gm-Message-State: AOJu0Yx9/boFu7Fr0kxQH0YImJtiSGyDpWYHxf6iKP9kuez6YSojSmY4
 QPcz2zSH/DjSUZV024BHBre2Teg38N9FhKjEqDPC1DeiMkGFOn7VlxE3BeRQkJIPBLQFWpNRCEp
 d
X-Google-Smtp-Source: AGHT+IEr4+JRrqVduvyiouFWPkfX9ogW/5dJLtzPlSdJQx/UeW14U+qxOANMLf3+5W+uA2cQZnDYEA==
X-Received: by 2002:a2e:b890:0:b0:2ef:2bb4:45d with SMTP id
 38308e7fff4ca-2f3aa1a3c2amr38051881fa.9.1723704580065; 
 Wed, 14 Aug 2024 23:49:40 -0700 (PDT)
Received: from GaryLaptop (111-240-141-84.dynamic-ip.hinet.net.
 [111.240.141.84]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-201f038b4d8sm5444105ad.206.2024.08.14.23.49.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Aug 2024 23:49:39 -0700 (PDT)
Date: Thu, 15 Aug 2024 14:49:34 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 08/25] asn1_test: changes for grub compatibility
Message-ID: <20240815064934.lt4dcltva7c6prou@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-9-glin@suse.com>
 <20240814155214.nw7ztsz4avfipsrm@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240814155214.nw7ztsz4avfipsrm@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NTI6MTRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE4OjUxUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRG8gYSBmZXcgdGhpbmdzIHRvIG1ha2UgYXNuMSB0
ZXN0cyBjb21waWxlIGFzIHBhcnQgb2YgZ3J1YjoKPiA+Cj4gPiAtIGluY2x1ZGUgYXNuMV90ZXN0
Lmggb25seQo+ID4KPiA+IC0gcmVuYW1lIHRoZSBtYWluIGZ1bmN0aW9ucyB0byB0aGUgdGVzdCBu
YW1lcwo+ID4KPiA+IC0gcmVtb3ZlICd2ZXJib3NlJyBhbmQgdGhlIHVubmVjZXNzYXJ5IHByaW50
ZigpCj4gPgo+ID4gLSBwcmludCB0aGUgZXJyb3IgbWVzc2FnZXMgd2l0aCBncnViX3ByaW50Zigp
Cj4gPgo+ID4gLSByZXR1cm4gZWl0aGVyIDAgb3IgMSB0byByZWZsZWN0IHRoZSByZXN1bHRzIG9m
IHRoZSB0ZXN0cwo+ID4KPiA+IC0gcmVwbGFjZSB0aGUgc3lzdGVtIGZ1bmN0aW9ucyB3aXRoIGdy
dWIgZnVuY3Rpb25zLCBleDogbWVtY21wKCkgLT4KPiA+ICAgZ3J1Yl9tZW1jbXAoKQo+IAo+IFdo
ZW4gSSBsb29rIGF0IHRoaXMgY29tbWl0IG1lc3NhZ2UgSSB0aGluayB0aGlzIHBhdGNoIGNhbiBi
ZSBzcGxpdAo+IGZ1cnRoZXIuIE9LLCB0aGUgbGFzdCBidWxsZXQgY2FuIHN0YXkgYXMgaXMuCj4g
Ckkgd2FzIHN0cnVnZ2xpbmcgb24gd2hldGhlciB0byBzcGxpdCB0aGlzIHBhdGNoIGJlY2F1c2Ug
dGhpcyBzZXJpZXMgaGFzCmdyb3duIG11Y2ggYmlnZ2VyIHRoYW4gSSB0aG91Z2h0LiBCZXNpZGVz
LCB0aGUgY292ZXJpdHkgaXNzdWVzIGFyZSBhbGwKYWJvdXQgbGlidGFzbjEuIE1heWJlIGl0J3Mg
dGltZSB0byBicmVhayB0aGlzIHBhdGNoIHNlcmllcyBpbnRvIHR3bzoKbGlidGFzbjEgYW5kIHRw
bTIsIHNvIHRoYXQgd2UgY2FuIGZvY3VzIG9uIGxpYnRhc24xLCBhbmQgdGhlbiB0cG0yLgoKR2Fy
eSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
