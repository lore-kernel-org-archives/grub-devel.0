Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 649F2CEACD5
	for <grub-devel@archiver.kernel.org>; Tue,  1 Oct 2024 15:00:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sveM1-0004Pr-9k; Tue, 01 Oct 2024 10:59:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sveLf-0004Kd-Kz
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:59:36 -0400
Received: from mail-vs1-xe2b.google.com ([2607:f8b0:4864:20::e2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sveLY-0007pC-2y
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:59:31 -0400
Received: by mail-vs1-xe2b.google.com with SMTP id
 ada2fe7eead31-4a3a2410ba2so2196092137.1
 for <grub-devel@gnu.org>; Tue, 01 Oct 2024 07:59:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727794764;
 x=1728399564; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=EfGyI7loZN+TTcvOl9AJsTwl1xyrdz33uUMPJoSD3VE=;
 b=OyfksDpBf02USpIyOdcSrf2fmtx5o9Pn9N0VB1t5qFpLlTIq4N/ep0TJE4J+eMVgCr
 UCOK9zh6p0jXz4VB1baH2ig8wWBg/YFm/BJknCb9YxXuwjPoRiW0wG++tlrJr8JQ6kJz
 fQFw2ghgHZr2SiUODPcACc8QOguSYqONwilO7LRy1Jotw8DFRzYuRNgkCFFCYJ9gYOkX
 q/yFnn4N3Z8EJvtC3pPirTIGlz6O8peYOynGavewSOCrj8yRpyiff2fXnJub9l0FmR5v
 aTwoLmbvzw5eFmL3N3mbGxKCP9H/7wO2OURKlImZ/0b7vgQyen7yQL1migoQK9FmhSCI
 OxbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727794764; x=1728399564;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=EfGyI7loZN+TTcvOl9AJsTwl1xyrdz33uUMPJoSD3VE=;
 b=FQPMFPb8Y6HHMKmS1sr67gu21aQWnsoe21gL3DUSnw3KFIFQJ5+K/tBEuM9e7DbENd
 kWaxA7goT5sPVsfkDJ/FKavbwvG7tiJGLmk46xfgUJK+SpA7yIYG8tmOy8WOUM8wzlf8
 vLVHyqtx294Y0FsNLWgmuG4bshMZdAIA+eBRdRYCOq8hIF2YuSWVsGPny/ryb7PYzFGq
 P4OpfUFTD6GBQaIzAWtf34zrpw/F4J2sRdgNOBYefiw23IroHDFfFpiwH/v0n7SKgvo8
 XE+O60eNApOMnOFM65t6WwfPz/WEEvF/K6qKF14uXxr0JD5QyIzClZzYGhwIv8PYBwn3
 FozQ==
X-Gm-Message-State: AOJu0Yzt79HZXbLgPxLFbauJWaVL7pBihTBfFOnO44533nxwmWb6lfzH
 IeGX6/Z7niLKbdJhXe8oaqmUBwloY8hIyQg/S7yH8RlqCnZVdoyzvB3uEEzviuxYRQF3JTRvBnY
 7gg==
X-Google-Smtp-Source: AGHT+IEvqceYiRsTtQzw+h3mKnRd2Yh2zTFSwsmffEJTaRCov64oeJJpjcgOwj3zSFguc9YL3HFKMg==
X-Received: by 2002:a05:6830:2b2b:b0:710:fe98:ab5c with SMTP id
 46e09a7af769-71530d3b810mr676361a34.2.1727754590451; 
 Mon, 30 Sep 2024 20:49:50 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([177.224.177.100])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-714fb6669a0sm2784240a34.19.2024.09.30.20.49.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Sep 2024 20:49:49 -0700 (PDT)
Date: Mon, 30 Sep 2024 22:49:43 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
Message-ID: <20240930224943.77cad5a9@crass-HP-ZBook-15-G2>
In-Reply-To: <8774307475739330099@scdbackup.webframe.org>
References: <20240926172105.6e769fdd@crass-HP-ZBook-15-G2>
 <8774307475739330099@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2b;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gRnJpLCAyNyBTZXAgMjAyNCAxMzo1OTozNSArMDIwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+
ID4gWy4uLl0gZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBjbGVhbnMgdXAgYWZ0ZXIKPiA+IGl0c2Vs
ZiwgaWYgaXQgcmV0dXJucyBzdWNjZXNzLiBncnViX2NtZF9jcnlwdG9tb3VudCBoYXMgYSB0ZXN0
IHRoYXQKPiA+IGV4cGVjdHMgZmFpbHVyZS4gQnV0IGdydWItc2hlbGwtbHVrcy10ZXN0ZXIgZG9l
c24ndCBrbm93IHRoYXQgdGhpcyBpcwo+ID4gYW4gZXhwZWN0ZWQgZmFpbHVyZSBhbmQgc2hvdWxk
IGNsZWFudXAgYW5kIGdydWJfY21kX2NyeXB0b21vdW50IGRvZXNuJ3QKPiA+IGV2ZXIgY2xlYW51
cCBhZnRlciBncnViLXNoZWxsLWx1a3MtdGVzdGVyLiBQZXJoYXBzCj4gPiBncnViLXNoZWxsLWx1
a3MtdGVzdGVyIHNob3VsZCBiZSBwYXNzZWQgYSBwYXJhbWV0ZXIgdG8gaW5kaWNhdGUKPiA+IGV4
cGVjdGVkIGZhaWx1cmUgKGVnLiAtLXhmYWlsKS4gSGF2ZSBhbnkgb3RoZXIgaWRlYXM/Cj4gCj4g
SSBhZ3JlZSB0byB0aGUgaWRlYSBvZiBhbiBvcHRpb24gdG8gaW52ZXJ0IHRoZSBlZmZlY3Qgb2YK
PiBbICIkUkVUOi0xIiAtZXEgMCBdIGluIGNsZWFudXAoKSBvZiB0ZXN0cy91dGlsL2dydWItc2hl
bGwtbHVrcy10ZXN0ZXIuaW4gLgo+IAo+IEFzc3VtaW5nIHZhcmlhYmxlICJ4ZmFpbCIgaXMgYmUg
c2V0IHRvIGEgbm9uLWVtcHR5IHN0cmluZyBleGFjdGx5IGlmCj4gYXJndW1lbnQgIi0teGZhaWwi
IGlzIGdpdmVuLCBpJ2QgcmVwbGFjZToKPiAKPiAgICAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsg
IiR7UkVUOi0xfSIgLWVxIDAgXTsgdGhlbgo+ICAgICAgICAgcm0gLXJmICIkbHVrc3Rlc3RkaXIi
IHx8IDoKPiAgICAgZmkKPiAKPiBieToKPiAKPiAgICAgaWYgWyAteiAiJGRlYnVnIiBdOyB0aGVu
Cj4gICAgICAgICBpZiBbIC1uICIkeGZhaWwiIF07IHRoZW4KPiAgICAgICAgICAgICBpZiBbICIk
e1JFVDotMH0iIC1uZSAwIF07IHRoZW4KPiAgICAgICAgICAgICAgICAgcm0gLXJmICIkbHVrc3Rl
c3RkaXIiIHx8IDoKPiAgICAgICAgICAgICBmaQo+ICAgICAgICAgZWxzZQo+ICAgICAgICAgICAg
IGlmIFsgIiR7UkVUOi0xfSIgLWVxIDAgXTsgdGhlbgo+ICAgICAgICAgICAgICAgICBybSAtcmYg
IiRsdWtzdGVzdGRpciIgfHwgOgo+ICAgICAgICAgICAgIGZpCj4gICAgICAgICBmaQo+ICAgICBm
aQo+IAo+IEVxdWl2YWxlbnQsIGJ1dCBoZWF2aWx5IGVjb25vbWl6aW5nIG9uIGxpbmUgY291bnQg
d291bGQgYmU6Cj4gCj4gICAgIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBbIC1uICIkeGZhaWwiIF0g
JiYgWyAiJHtSRVQ6LTB9IiAtbmUgMCBdOyB0aGVuCj4gICAgICAgICBybSAtcmYgIiRsdWtzdGVz
dGRpciIgfHwgOgo+ICAgICBlbGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBbIC16ICIkeGZhaWwiIF0g
JiYgWyAiJHtSRVQ6LTF9IiAtZXEgMCBdOyB0aGVuCj4gICAgICAgICBybSAtcmYgIiRsdWtzdGVz
dGRpciIgfHwgOgo+ICAgICBmaQo+IAo+IEkgdGVzdGVkIGJvdGggY29kZSBwaWVjZXMgaW4gYSBk
cnktcnVuIHNjcmlwdCB3aXRoIHRoZSAxMiB2YXJpYXRpb25zIG9mCj4gZGVidWc9eyIiLCAiMSJ9
ICwgeGZhaWw9eyIiLCAiMSJ9ICwgUkVUPXt1bmRlZmluZWQsICIwIiwgIjEifSAuCgpSRVQgc2hv
dWxkIG5ldmVyIGJlIHVuZGVmaW5lZCBiZWNhdXNlICQ/IGFsd2F5cyBoYXMgYSBudW1lcmljYWwg
dmFsdWUuCkFuZCBpbiBteSBjaGFuZ2UgSSBkZWZhdWx0IHhmYWlsIHRvIDAuIFNvIEkgY2hhbmdl
IHRoZSBpZiBzdGF0ZW1lbnQgdG86CgogIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBbICIkUkVUIiAt
ZXEgIiR4ZmFpbCIgXTsgdGhlbgoKVGhpcyBpcyBhIGxvdCBzaW1wbGVyLCB0aG91Z2ggcGVyaGFw
cyBhIHRhZCBsZXNzIGNsZWFyLiBEbyB5b3Ugc2VlIGEKcmVhc29uIHdoeSB0aGlzIGlzIGxlc3Mg
ZGVzaXJhYmxlPwoKR2xlbm4KCj4gRGVjaXNpb24gZm9yIHJlbW92YWwgaGFwcGVuZWQgb25seSB3
aXRoOgo+ICAgKGRlYnVnPSIiLCB4ZmFpbD0iIiwgUkVUPSIwIikKPiAgIChkZWJ1Zz0iIiwgeGZh
aWw9IjEiLCBSRVQ9IjEiKQo+IAo+IFRoZSBmaXJzdCBjb2RlIHBlcmZvcm1zIGxlc3MgW10tZXhw
cmVzc2lvbnMgYW5kIHNlZW1zIGNsZWFyZXIgdG8gbWUgYXQKPiB0aGUgcHJpY2Ugb2YgZG91Ymxl
ZCBsaW5lIGNvdW50Lgo+IAo+IAo+IEhhdmUgYSBuaWNlIGRheSA6KQo+IAo+IFRob21hcwo+IAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
