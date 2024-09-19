Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4A82CF3973
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:17:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPSP-0005hI-D5; Thu, 19 Sep 2024 18:17:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1srPSN-0005h0-1u
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:16:59 -0400
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1srPSL-0008UY-8d
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:16:58 -0400
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-6c358b72615so10947996d6.0
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 15:16:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1726784216;
 x=1727389016; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=SHKNI+d1Q3ktURYTpAXwqRdp1uIGDFspNwrCZb2Pzg8=;
 b=nyF3wstur1sS7gUIfWd4aWe5gQ+3fkFoD/2qHIpbRoG8lE0KiFAM6qc+02EVXrked3
 eEOHkaCbSGxJq1L0IDGQdg6XYJhRMqejoh6LRd/8BYW4FwFLBQ22KfwU8ZPkYhP7I1Rd
 nzD8nWUMCnw4SMxInJCW1vX1esZ7dDEtY1T9+228tgBe+41AYdPB7+hJXqICRqnYbtev
 2sSUEvoPTXoAKh06dIoqC53l8tqYjOL957dZRJgRmuj79houcZs9jkGEa4w+ItUUgO5X
 2p6Y0N5Iaxoq41MS6WNzHmUf3A0o2dV2R+s5KQ9UvG6k62Rg+xaBjnlBz1ImST3mKu9s
 k3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726784216; x=1727389016;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SHKNI+d1Q3ktURYTpAXwqRdp1uIGDFspNwrCZb2Pzg8=;
 b=C2mDogKKeduWmqH1CsVXZL87o1ixLWnNE13Bb1KZjrwYv0VqkTi18xrps8DkqWpjeV
 vzqICs44/UGHuQzCFbkBwfk7LE6GKLCofBWPDjBu7auToINRc9DI8rT7bdkqIE4rgmLg
 rSXZbnMgWm9Qv1vZ0PYhjvkZze0Tm1zt32HRfLLPFjOSr0NRmHkl77ls4/VhYKvPTzQZ
 8XjZu4BYwoYxNXwlvAWbEzXazx4YIBxKBNKdoXu5PuTfUZEq1h4aDIB8PQy6v12Ya1Yo
 ZpOEsO2szjZ7yr0mJOsqE2weq55Ff/FkMonhAtCfzlfOwu4IkJG14/aXaItTRAQ5k7FX
 dRTg==
X-Gm-Message-State: AOJu0Yytj+18T9MYObF1/EQPYLyqmiZQj3GiYoOYRK0r0Dyj1mb522rA
 tr4w8L2fXRMHqbNSU9Uv/66Hl/yg6DRvJ1MLxulvcafdseW8smZX3ti9OE/xsw==
X-Google-Smtp-Source: AGHT+IEQsBGD4O588JiOxseNQ4IFqJ8gVWfrnyS8Kps2cG4aJ18KOUwRcYAAusCqbH9BA3qk1UyZ8Q==
X-Received: by 2002:a05:6214:33c1:b0:6c5:73d4:9f54 with SMTP id
 6a1803df08f44-6c7bc65b1admr13023366d6.8.1726784215882; 
 Thu, 19 Sep 2024 15:16:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e557b50sm11333716d6.99.2024.09.19.15.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 15:16:54 -0700 (PDT)
Date: Thu, 19 Sep 2024 17:16:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 9/9] grub-shell: Explicitly specify firmware for
 i386-ieee1275
Message-ID: <20240919171648.686f478f@crass-HP-ZBook-15-G2>
In-Reply-To: <20240911093735.1701-9-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
 <20240911093735.1701-9-phcoder@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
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

T24gV2VkLCAxMSBTZXAgMjAyNCAxMjozNzozNSArMDMwMApWbGFkaW1pciBTZXJiaW5lbmtvIDxw
aGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IC0tLQo+ICB0ZXN0cy91dGlsL2dydWItc2hlbGwu
aW4gfCA2ICsrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspCj4gCj4gZGlm
ZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVs
bC5pbgo+IGluZGV4IDRiMDkwMGEzMi4uZGUxZWJhODNlIDEwMDY0NAo+IC0tLSBhL3Rlc3RzL3V0
aWwvZ3J1Yi1zaGVsbC5pbgo+ICsrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgo+IEBAIC0x
NjUsNiArMTY1LDEyIEBAIGNhc2UgIiR7Z3J1Yl9tb2RpbmZvX3RhcmdldF9jcHV9LSR7Z3J1Yl9t
b2RpbmZvX3BsYXRmb3JtfSIgaW4KPiAgCWNvbnNvbGU9Y29uc29sZQo+ICAJdHJpbT0xCj4gIAlk
aXNrPSJoZGIgIgo+ICsJaWYgISBbIC1mICR7c3JjZGlyfS9vZnd4ODYuYmluIF07IHRoZW4KPiAr
CSAgICBlY2hvICJGaXJtd2FyZSBub3QgZm91bmQsIHBsZWFzZSBpbnN0YWxsIGFuIGFwcHJvcHJp
YXRlbHkgbmFtZWQgY29weSBpbiB0aGUgc291cmNlIGRpcmVjdG9yeS4iID4mMgo+ICsJICAgIGV4
aXQgMQo+ICsJZmkKPiArCWNwICR7c3JjZGlyfS9vZnd4ODYuYmluICIke3dvcmtfZGlyZWN0b3J5
fS9vZnd4ODYuYmluIgo+ICsJcWVtdW9wdHM9Ii1iaW9zICR7d29ya19kaXJlY3Rvcnl9L29md3g4
Ni5iaW4gLXZnYSBjaXJydXMgJHFlbXVvcHRzIgoKV2hlcmUgY2FuIHRoaXMgZmlybXdhcmUgaW1h
Z2UgYmUgZm91bmQ/IEl0IGRvZXNuJ3QgYXBwZWFyIHRvIGJlIGluIGFueQpvZmZpY2lhbCBEZWJp
YW4gcGFja2FnZXMuIElmIGl0IG5lZWRzIHRvIGJlIGJ1aWx0LCBzaG91bGQgd2UgaW5jbHVkZSBh
CndvcmtpbmcgdmVyc2lvbiBpbiB0aGUgR1JVQiBnaXQgcmVwbyBpZiBpdHMgbm90IHRvbyBiaWc/
IEF0IGxlYXN0Cmluc3RydWN0aW9ucyBvbiBob3cgdG8gYnVpbGQgaXQgc2hvdWxkIGJlIGluY2x1
ZGVkIG9yIGEgYnVpbGQgc2NyaXB0LgoKV2h5IGlzIHRoaXMgY29waWVkIHRvIHRoZSB3b3JrIGRp
cmVjdG9yeSBhbmQgbm90IGp1c3QgdXNlZCBpbiBwbGFjZQpsaWtlIGlzIGRvbmUgd2l0aCBvdGhl
ciB0YXJnZXRzPwoKR2xlbm4KCj4gIAk7Owo+ICAgICAgaTM4Ni1xZW11KQo+ICAJYm9vdD1xZW11
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
