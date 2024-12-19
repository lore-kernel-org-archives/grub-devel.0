Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F343E77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 10:52:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOE7i-0004lT-SF; Thu, 19 Dec 2024 05:51:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tOE7V-0004js-DV
 for grub-devel@gnu.org; Thu, 19 Dec 2024 05:51:05 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zdenek.kabelac@gmail.com>)
 id 1tOE7Q-0008PW-Mu
 for grub-devel@gnu.org; Thu, 19 Dec 2024 05:51:04 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-38633b5dbcfso567956f8f.2
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 02:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1734605458; x=1735210258; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=4eISiHfQIQOg96V1Ckb3mY9iucdk8uiqNEjs4RmGpx4=;
 b=I/Cfmx7uERHDR9AzNwavZyIzsdsUF+WT5s+HxUC+CTWaYgduhu0WI/zAsEPLNRr4o4
 36KLZPZW8d091Vbj46U+j1wRCjdOr7vtJhwjde9S9uquE3JxWAHNxWoxQL/q6vG7UakU
 lqOtyPS772d9t5QBddStwq3e5z4l3rvdAG2E7Sz31SYoRkmNQsMJe+mE3qkijWZmxGzG
 Ua/unTAonoCRhPiokhFxJoflWX7V0fO8zaN+5RarWez7L5dijbZUGDPpxyeNmN5eg0Qm
 vNX+gynd9Q3jkDN88t9ZlzvgSMz6MwRRTj3NUJi/fdXCm47Yt/gw2Ks/XE17jLypO3N2
 dkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734605458; x=1735210258;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4eISiHfQIQOg96V1Ckb3mY9iucdk8uiqNEjs4RmGpx4=;
 b=pKGCHyTk8WpXegNxcY6Aponz4+XwMilbAeBMEmV6dR6DTiX2crUgjq1JGhHNPx/vS4
 N/RXv7RY6ej82mo5z1N/zJ6fDfBLuM/HX7foA74tWePrzzs6Wbki2EagCgytWKuevSn5
 iMnHkwG8Eqhhdh+BkwL5AkCiw8urPzdkopM2OA7yuE8U63QtsqmF+ccf5smfZaYTWQNB
 cEehatjTFK/NFxF1Es3LrxDOnufgOxL5aT0+kqLdTw5f+6xY3zw1WsI3+mWmRNMmq/aq
 rJDej04wSQ+wh0qFtFQyDh5fz3goJpxLldbUaEeEHMX6NofgNS4jKKT2vjgZEk7ZBi4o
 DtPQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCXvss5meBoQf5mrbh5mb70e3r9+mmYVro0WKnMyCq2sWXw2n25weEZ5RsxwCHKm2QxwjMGvFeZt4ylh@gnu.org
X-Gm-Message-State: AOJu0Yy2UfgxHzzSyHUXKJ4vjbC26tXgWynvrqzIOPX+W+EbS69QF1ZR
 US8qHM90lUedpNXF0mKLMisbaeZmRxqX38gPVDtJe5uCnflAINOr
X-Gm-Gg: ASbGnctjq0DKgw0hCPV0Enr+E0dfBJKKRkzMvrjNgUevjGC5sajwMIZ4ulxt+cYfvJ/
 NDN5vt83cfVrQ+4mHhEfl/N+W1rFceuTzk28Hk8kKw0/5qqPy62L7Jzy4RTcn4JHAYGUhSjfQ3j
 MzikPu1Hd25ILYdio639A754GZv4yJhCh6WLWAZqQ8W95qFZat9zzvhb8P871NUzMpM5n6KPstB
 waaGkKAZ7m1TnijV4TrwEeVBMzcWCoG+3TklPLuXrOdyK1atii+LIPq3aUy7Y+I8Q7PgMK395vk
 IJzgyj9JU0LwXQ==
X-Google-Smtp-Source: AGHT+IFvHJ3lCjc0wxpW+3TIjFto6/aaA1tQFmvUWLw85vFxPO1ZOEnXgQO1nYlOyBbgzO+F3tzXRQ==
X-Received: by 2002:a5d:6d81:0:b0:386:3a8e:64bd with SMTP id
 ffacd0b85a97d-38a19b05201mr2823273f8f.22.1734605457548; 
 Thu, 19 Dec 2024 02:50:57 -0800 (PST)
Received: from [10.43.17.62] (nat-pool-brq-t.redhat.com. [213.175.37.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43656b3b207sm48069605e9.32.2024.12.19.02.50.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 19 Dec 2024 02:50:56 -0800 (PST)
Message-ID: <7793f5eb-57d3-4325-b3fe-27cf4ec6cf1e@gmail.com>
Date: Thu, 19 Dec 2024 11:50:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas@t-8ch.de>,
 Karel Zak <kzak@redhat.com>, Glass Su <glass.su@suse.com>,
 Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
 <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
 <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
 <hdqz3hun3f5ftfwvimlopkmuujimtz5ilovkuajqesy6p4a7jd@7w6nkryhr2y7>
 <860960db-bb66-453c-a392-1495690bb2ff@t-8ch.de>
 <jcqrtifxjk2adtngyykvyoffh6ab3twulqra4ugq7satddqob7__49168.7655843393$1734583719$gmane$org@rngyhl7nuyhk>
Content-Language: en-US, cs
From: Zdenek Kabelac <zdenek.kabelac@gmail.com>
In-Reply-To: <jcqrtifxjk2adtngyykvyoffh6ab3twulqra4ugq7satddqob7__49168.7655843393$1734583719$gmane$org@rngyhl7nuyhk>
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=zdenek.kabelac@gmail.com; helo=mail-wr1-x42b.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG5lIDE5LiAxMi4gMjQgdiA1OjQ4IE1pY2hhZWwgQ2hhbmcgbmFwc2FsKGEpOgo+IE9uIFdlZCwg
RGVjIDE4LCAyMDI0IGF0IDA2OjA1OjU0UE0gKzAxMDAsIFRob21hcyBXZWnDn3NjaHVoIHdyb3Rl
Ogo+PiBPbiAyMDI0LTEyLTE4IDE1OjQ0OjQ1KzAxMDAsIEthcmVsIFphayB3cm90ZToKPj4+IE9u
IFdlZCwgRGVjIDE4LCAyMDI0IGF0IDExOjEyOjU5QU0gR01ULCBaZGVuZWsgS2FiZWxhYyB3cm90
ZToKPj4KPj4gWy4uXQo+Pgo+Pj4+IEFuZCBpbiB0aGUgc2FtZSB3YXkgYmxraWQgc2hvdWxkIGV4
cG9zZSBpbnN0YWxsZWQgZ3J1YiBsb2FkZXIgLSBjdXJyZW50bHkKPj4+PiB0aGUgcGFydGl0aW9u
IHdpdGggaW5zdGFsbGVkIGdydWIgbG9va3MgJ2VtcHR5JyB3aXRoIGJsa2lkLi4uLgo+Pj4KPj4+
IFRoZSBpc3N1ZSBJIHNlZSBpcyB0aGF0IGJvb3QgbG9hZGVycyBjYW4gY29leGlzdCB3aXRoIGZp
bGVzeXN0ZW1zIG9uCj4+PiB0aGUgc2FtZSBkZXZpY2UuIFRoaXMgY2FuIGxlYWQgdG8gdW5leHBl
Y3RlZCB3YXJuaW5ncyB3aGVuIGF0dGVtcHRpbmcKPj4+IHRvIHZpZXcgdGhlIGNvbnRlbnRzIG9m
IHRoZSBkZXZpY2UgdXNpbmcgbWtmcyB0b29scy4KPj4KPj4gSXNuJ3QgdGhpcyBzcGVjaWZpY2Fs
bHkgYWJvdXQgdGhlIGdydWIgc2Vjb25kIHN0YWdlIG9uIEdQVCBzeXN0ZW1zCj4+IGluc2lkZSBh
IGRlZGljYXRlZCBwYXJ0aXRpb24/Cj4gCj4gWWVzLCBHUFQgaGFzIG5vIHVuYWxsb2NhdGVkIHNw
YWNlIHNpbWlsYXIgdG8gdGhlIE1CUiBnYXAgaW4gdGhlIE1TRE9TCj4gcGFydGl0aW9uIHRhYmxl
IHRoYXQgY2FuIGJlIHJlcHVycG9zZWQgZm9yIGdydWIgc2Vjb25kIHN0YWdlLCB0aGVyZWZvcmUK
PiBhIGRlZGljYXRlZCBwYXJ0aXRpb24gaGFzIHRvIGJlIGRlZmluZWQgYW5kIGFsbG9jYXRlZC4g
QSBzaW1pbGFyIHNjaGVtZQo+IGlzIGFsc28gdXNlZCBpbiBQb3dlclBDLCB3aGVyZSBhIGRlZGlj
YXRlZCBmaXJtd2FyZSBQUmVQIGJvb3QgcGFydGl0aW9uCj4gbXVzdCBiZSBhbGxvY2F0ZWQgZm9y
IHRoZSBib290IGNvZGUuCgpIaQoKWWVwIC0gaXQncyBvYnZpb3VzIGdydWIgbmVlZHMgdG8gaGF2
ZSBhIHNwYWNlIHRvIHN0b3JlIGl0cyBkYXRhLgpJbiBmYWN0IGlmIGEgZGV2aWNlIHdvdWxkIGJl
ICdqdXN0ICYgb25seScgYSBQViwgc3VjaCBhIFBWIGFjdHVhbGx5IGhhcyAKcHJlcGFyZWQgZW1w
dHkgc3BhY2UgdG8gYmUgY29uc3VtZWQgYnkgZ3J1YiAtIChzZWUgICdwdmNyZWF0ZSAKLS1ib290
bG9hZGVyYXJlYXNpemUpICAtIHdoaWNoIHByb2JhYmx5IG5ldmVyIHJlYWNoZWQgaXRzIGF1ZGll
bmNlIC0gc28gd2hlbiAKdGhlIHVzZXIgaXMgdXNpbmcgUFYgbHZtMiBoZSBzaG91bGQgbm90IG5l
ZWQgYSBzcGVjaWFsIGRlZGljYXRlZCBwYXJ0aXRpb24gCih0aGVvcmV0aWNhbGx5KS4KCkJ1dCBh
bGwgdGhhdCBpcyBzYWlkIGhlcmUgaXMgdGhhdCBjaG9vc2luZyBzb21lICdyYW5kb20nIEdVSUQg
R1BUIHBhcnRpdGlvbiAKdHlwZSByZWFsbHkgZG9lc24ndCBjaGFuZ2UgYW55dGhpbmcgaW4gTGlu
dXggLSBhbGwgdG9vbHMgaW4gTGludXggYXJlIHNjYW5uaW5nIApjb250ZW50IG9mIGRldmljZSAt
IGNoZWNraW5nIGZvciAgJ3BhcnRpdGlvbiB0eXBlJyBpcyBoaWdobHkgdW51c3VhbCBhbmQgCnBy
ZXR0eSBtdWNoIHVuZGVmaW5lZC4KClNvIHRoZSBmb2N1cyBzaG91bGQgZ28gdG8gYmxraWQgYmVp
bmcgYWJsZSB0byByZXBvcnQgdGhhdCBkZXZpY2UgaXMgb2NjdXBpZWQgCmJ5IHNvbWUgY29udGVu
dC4KCj4gCj4+IFRoZXJlIHNob3VsZCBiZSBubyB2YWxpZCBjb2V4aXN0ZW5jZSB3aXRoIGEgZmls
ZXN5c3RlbS4KPj4KPj4gU28gaGF2aW5nIGEgcHJvYmUgaW4gYmxraWQgbG9va3MgcmVhc29uYWJs
ZSB0byBtZS4KClNwZWFraW5nIG9mIHRoaXMgLSB0aGVyZSB3YXMgdXNlIGluIG9sZCBhZ2VzIChh
bmQgSSBiZWxpZXZlIGl0J3Mgc3RpbGwgc3VwcG9ydCAKYnkgbHZtMikgdGhlIHVzYWdlIG9mIGEg
UFYgJiBNQlIgYXQgdGhlIHNhbWUgdGltZSAoaXQncyBhbHNvIHRoZSByZWFzb24gd2h5IAp0aGUg
UFYgaGVhZGVyIGlzIHN0b3JpbmcgaXQncyBMQUJFTE9ORSBvbiAybmQuIHNlY3RvciAoNTEyYikK
ClRoaXMgaGFzIGFsc28gY2F1c2VkIHNvbWUgdHJvdWJsZXMgaW4gcGFzdCB0byBwcm9wZXJseSBp
ZGVudGlmeSBkZXZpY2UgY29udGVudC4KCkFsc28gYmxraWQgYWxyZWFkeSBjYW4gaWRlbnRpZnkg
bXVsdGlwbGUgc2lnbmF0dXJlcyBvbiB0aGUgc2FtZSBkZXZpY2Ugc28gaXQncyAKanVzdCBhYm91
dCB0aGUgcHJpb3JpdHkgd2hpY2ggb25lIHdpbGwgYmUgdGhlbiBzaG93biBieSAndWRldicgYXMg
cHJpbWFyeS4KbHZtMiBhbHNvIGNoZWNrcyBhbmQgY2xlYXJzIGFsbCBzaWduYXR1cmVzIG9uZS1i
eS1vbmUuLi4KCj4+Cj4+IE5vdCB0aGF0IGl0IGhlbHBzIGluIHRoZSBzcGVjaWZpYyBjYXNlIG1l
bnRpb25lZCBhYm92ZSwgd2hlcmUgZXZlcnlib2R5Cj4+IGlzIHVzaW5nIC0tZm9yY2UgYW55d2F5
cy4KPiAKPiBUaGF0J3MgdGhlIHJlYXNvbiBJIHRoaW5rIGFkZGluZyBzdWNoIGEgY2hlY2sgaW4g
Z3J1Yi1pbnN0YWxsIGRvZXNuJ3QKPiBoZWxwIGF0IGFsbC4gQWZ0ZXIgYWRkaW5nIHRoZSBjaGVj
aywgSSBiZWxpZXZlIHRoZSB0b29scyBtYW5hZ2luZyB0aGUKPiBib290bG9hZGVyIGluc3RhbGxh
dGlvbiB3aWxsIHN0YXJ0IHRvIHVzZSB3aXBlZnMgb3IgZW5mb3JjZSAtLWZvcmNlIHRvCj4gZ3J1
Yi1pbnN0YWxsIHRvIG1ha2Ugc3VyZSBubyBsZWZ0b3ZlciBjYW4gZ2V0IGluIHRoZSB3YXkuIElu
IHRoYXQgc2Vuc2UsCj4gaXQgc2VlbXMgbGlrZSB1bm5lY2Vzc2FyeSBicmVha2luZyBjaGFuZ2Ug
dG8gdGhlIHRvb2xpbmdzLgoKSSBndWVzcyB3ZSBtYXkgbm90IG1vdmUgZm9yd2FyZCB3aXRoIHRo
aXMgbG9naWMuLi4KKGFrYSBpdCdzIG9rIGNoYW5nZSBsdm0yIHRvIG5vdCB3aXBlLCBidXQgaXQn
cyBmaW5lIGdydWIgd2lsbCBvdmVyd3JpdGUgYW55dGhpbmcpCgpsdm0yIGlzIGZvciBsb25nIHRp
bWUgdHJ5aW5nIHRvIGFkdm9jYXRlIGFnYWluc3QgdXNpbmcgJy0tZm9yY2UnIHJlZ3VsYXJseS4K
SW4gc29tZSBjYXNlcyB3ZSd2ZSBpbnRyb2R1Y2VkIGV2ZW4gMm5kLiAtLWZvcmNlIHJlcXVpcmVk
IHRvIGJlIGVudGVyZWQgaWYgdGhlIApjb21wYXRpYmlsaXR5IHVzYWdlIHdvdWxkIGJlIGJyb2tl
biBvdGhlcndpc2UuCgpUaHVzIHRoZSBwcm9wZXIgbG9naWMgc2hvdWxkIGJlIHRoYXQgc29tZSAn
b3BlcmF0aW9ucycgdGhhdCBjdXJyZW50bHkgZG8gbmVlZCAKLS1mb3JjZSAgLSBtYXkgaGF2ZSBp
dCdzIG93biBkZWRpY2F0ZWQgb3B0aW9uIC0gaS5lLiBpbiBteSBjYXNlICBncnViIHVzdWFsbHkg
CmRvZXNuJ3QgcmVhbGx5IGxpa2UgdG8gc3RvcmUgaXQncyBkYXRhIG9uIHRoZSBwYXJ0aXRpb24g
aW4gdXNlIC0gc28gbWF5YmUgCnRoZXJlIGNhbiBiZSBhbiBvcHRpb24ganVzdCBmb3IgdGhpcyBh
a2EgLS1pbi11c2UtaXMtb2sgeXxuCgpTaW1pbGFybHkgbHZtMiBoYXMgICdwdmNyZWF0ZSAtLXpl
cm8geScgIHRvIGNsZWFyIGRldmljZSBjb250ZW50IAp1bmNvbmRpdGlvbmFsbHkgLSBzbyB0aGVy
ZSBpcyBubyBuZWVkIHRvIHVzZSAtLWZvcmNlIGZvciBzdWNoIGNhc2UgLSBhbHRob3VnaCAKaXQg
dGFrZXMgdGltZSB0byB0ZWFjaCBvdGhlciB0b29scyB0byB1c2Ugb3B0aW9ucyB0aGUgcmlnaHQg
d2F5Li4uLgoKUmVnYXJkCgpaZGVuZWsKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
