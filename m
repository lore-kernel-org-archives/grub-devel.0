Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F78DC2D0CD
	for <grub-devel@archiver.kernel.org>; Thu, 15 May 2025 19:28:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFeF7-0006pD-Eg; Thu, 15 May 2025 15:27:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uFeF6-0006p5-0F
 for grub-devel@gnu.org; Thu, 15 May 2025 15:27:44 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uFeF3-0007Mw-Nu
 for grub-devel@gnu.org; Thu, 15 May 2025 15:27:43 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-442ec3ce724so10520795e9.0
 for <grub-devel@gnu.org>; Thu, 15 May 2025 12:27:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747337259; x=1747942059; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5dQMKJgYPL6936HYqZxeCyqC29x5quaOQ+G8I/Xg6JA=;
 b=c0hKm+xTX1LBwVzl8ap4jG0zcBjTlkkvt7PbzpP/m4eJ5C1gml4e+WpsbIwQG2Pkrz
 mrYAe7qQqXmQrAMzmp6f6xNJ7eBOl0bc2v2U2ICcJxZh6XcTY2BOHGosEtNoqYtA6Oj4
 WZtnq43T5J2jqeL0olDX66FlRobIbntTK4VcSFIlKe39FUPU+5m0txmmC+cPPdisP+VQ
 7BQ39ylFVu7EebF1zXy9G+y8mD+LKfrfrx10McE6d5cmttRLynOq+wSwRA0M/802bbpr
 YqEO2O8tlMG00Z51qOm0w9jDAD1C+lUA/6XcZaKXHXbgOEV/uQahtLXQPxxFYdfS7Ljy
 Itvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747337259; x=1747942059;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5dQMKJgYPL6936HYqZxeCyqC29x5quaOQ+G8I/Xg6JA=;
 b=vn1iF6L9plKpyDM22AOrNdoXk5jjXb8oTTsP/8ntZedmDV1rIVIi84YkUmEQZ2BT4/
 jnMv3vEVed6Dilv6gri9aWH3nNWeHiZTt6BGO8fqpqg8u2XvubVZx77/7w+++dMMXaPV
 M/p1/Sp8m6KbbhWiwJBtqa2hsNrLYkHTW7+r80K5nLQUhQRbq+TvA716hdpd+9r/I3tU
 ZTF2Ww0uG6oSgcI5tJWSNLdWYwkEEBrojvW4vnR87uzr13YcTMFtbV3My926UZZsmGNn
 8QkS+rByDww/xvve/AvF8Oq//HNXs9ktC+e090+rl8zdjOnhB+PhaM3umwnWozHwBBQD
 FpCg==
X-Gm-Message-State: AOJu0YyegoTp9XfE6ZkjGktxje8v6Lw2HNgWTE5ash/7+JP3guB27ptV
 s4KV/vGC2uft0NS8JKLO15GDebKhtO7JhmHKiuhWJ6Zf7bEMUmQ6jyWCbo3p7g==
X-Gm-Gg: ASbGnctLWFS2HkAV8jfl3wD9nc7cHt3dM/rHRpwd3F09C+fBrodH+oDO3e4bH67+7XQ
 HECrV19CAv3//5ZHiQ96rpxg5mFVtnrmBqUVa3eMruVQlKVpk/A+2jL6+t+w75DqAw3yikQkjwV
 WUMXTZIPSP4jOJDdzvItYVNDWRCih/0GxaNcgDedhHrU4REdKVs9hSCSbzqse6H+YI0U2NCEH78
 3O0E4XUezaKo9lVHlYWVohhdnL/RqcVxBc2Az4/YoEjQ3OY/U9fsRNXp7xlt6o8HYh7GM6fryrt
 HQoEM3zc3t4NC4CNcb94zMLdnbnJ0jvTKtT4GBdXo+VIK5tyPVtR3y+tacCfbZ9ydg==
X-Google-Smtp-Source: AGHT+IHJTz5M109x4xyTFr2cYPVNAO6OVUaCI12GB+U017C8sD/1nStUKdYwS8FgzOFtyejcwpd34w==
X-Received: by 2002:a05:6000:2404:b0:3a1:f937:6e70 with SMTP id
 ffacd0b85a97d-3a35c825b76mr903922f8f.30.1747337258663; 
 Thu, 15 May 2025 12:27:38 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca4d2ddsm396436f8f.7.2025.05.15.12.27.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 May 2025 12:27:38 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: Re: Fwd [PATCH] efi/tpcm: Add TPCM module support 
Date: Thu, 15 May 2025 19:26:41 +0000
Message-ID: <20250515192659.3896-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <CABO9D1J4vc4Ge8dxRJ2JA6_cc+d9OZFQ7_0ZzJive1TCJiMQMg@mail.gmail.com>
References: <CABO9D1J4vc4Ge8dxRJ2JA6_cc+d9OZFQ7_0ZzJive1TCJiMQMg@mail.gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCj4gVFBDTShUcnVzdGVk
IFBsYXRmb3JtIENvbnRyb2wgTW9kdWxlKSBpcyBhIENoaW5lc2Ugc3RhbmRhcmQgYW5kIGhhcyBz
aW1pbGFyIGZ1bmN0aW9uCj4gdG8gdHBtLCBidXQgdHBjbSBhZGRzIHRoZSBmdW5jdGlvbiBvZiBh
Y3RpdmUgbW9uaXRvcmluZyBhbmQgY29udHJvbCB0byB0aGUgc3lzdGVtLgo+IEl0IGNhbiByZWFs
aXplIGFjdGl2ZSBzdGFydHVwIG1lYXN1cmVtZW50IHdoZW4gdGhlIHN5c3RlbSBzdGFydHMsYXMg
d2VsbCBhcyBkeW5hbWljCj4gbWVhc3VyZW1lbnQgYW5kIG1vbml0b3Jpbmcgd2hlbiB0aGUgcHJv
Z3JhbSBpcyBydW5uaW5nLCBmdXJ0aGVyIGVuaGFuY2UgdGhlIHNlY3VyaXR5Cj4gb2YgdGhlIHN5
c3RlbS4KCkhpLCBTb3JyeSBmb3IgdW5yZXNwb25zaXZlbmVzcy4KClRoZSBzdGFuZGFyZCB5b3Ug
YXJlIGludHJvZHVjaW5nIHNlZW1zIGxlc3MgY29tbW9uLCBpIGFzc3VtZSBpdCBpcyBhIHByZXBy
aWV0YXJ5IHN0YW5kYXJkLiBJZiBpdCBpcyBhIHByZXByaWV0YXJ5IHVuZm9ydHVuYXRlbHksIGl0
IG1heSBub3QgYmUgYWNjZXB0ZWQuIElmIHlvdSBkb24ndCBtaW5kIGlmIGkgYXNrIHlvdToKCiog
Q2FuJ3QgVFBNIGJlY29tZSBlbm91Z2ggZm9yIHVzLgoqIFlvdSBhcmUgd29ya2luZyBvbiBVRUZJ
LCBpdCBzaG91bGQgYmUgcHJlc2VudCBvbiBvZmZpY2lhbCBVRUZJIGRvY3VtZW50YXRpb24gaG9z
dGVkIG9uIGh0dHBzOi8vdWVmaS5vcmcsIG90aGVyd2lzZSBvbiBCSU9TIGl0IG11c3QgYmUgcHVi
bGljbHkgZG9jdW1lbnRlZCBvbmxpbmUuCiogRG8gYWxsIG9yIG1vc3QgY29tcHV0ZXIgc3VwcG9y
dCB0aGF0IHN0YW5kYXJkLCBpZiBpdCBpcyBjaGlwIGxpa2UgVFBNLCBpcyBpdCBwcmVzZW50IG9u
IGNvbXB1dGVycyBtYWRlIGJ5IG5vdGFibGUgdmVuZG9ycy4KCkFuZCBjb3VsZCB5b3UgcGxlYXNl
IGJyZWFrIHlvdXIgcGF0Y2hlcyBpbnRvIHNtYWxsZXIsIGl0IHdpbGwgbWFrZSByZXZpZXcgZWFz
aWVyLCBzZW5kIGVhY2ggc291cmNlIGZpbGUgc2VwZXJhdGVseS4gSSB3aWxsIHN1Z2dlc3QgeW91
IHRvIHNlbmQgYW4gUkZDIHRoYXQgaW5jbHVkZXMgYSBkZXRhaWxlZCB0ZWNobmljYWwgCmluZm9y
bWF0aW9uLiBtb3N0bHkgdGhvc2UgcXVlc3Rpb24gaSBhc2tlZCB5b3UsIGFuZCBtb3N0IGltcG9y
dGFudGx5IHBsZWFzZSBzdXBwbHkgc291cmNlcyBhbmQgbGlua3MgdG8gdGhlIG9mZmljaWFsIHNw
ZWNpZmljYXRpb24uIAoKQmVzdCByZWdhcmRzLApraGFhbGlkCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
