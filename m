Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C667C4345F
	for <grub-devel@archiver.kernel.org>; Tue, 30 Apr 2024 08:10:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1iYX-00049v-GC; Tue, 30 Apr 2024 04:09:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s1iYU-00049i-NY
 for grub-devel@gnu.org; Tue, 30 Apr 2024 04:09:38 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s1iYM-000144-B3
 for grub-devel@gnu.org; Tue, 30 Apr 2024 04:09:38 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2dcc8d10d39so61887741fa.3
 for <grub-devel@gnu.org>; Tue, 30 Apr 2024 01:09:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714464567; x=1715069367; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=jav8lteTNSu4F424b90QCLrMJEu5ta2MHOpAyyqeoM4=;
 b=FN0CQHaX7kcKLkwYqg3cz5dupDnW/9hkozKO3gqyl/h+sE32XvmaEYO6JxWxQiQ5pL
 Ox4mRSJtQGX6ii85RTyc0bue1+2x74POU7r//ixWbyiGV1QEzSNIXtBvaCDQqAOU8co4
 etdifkmTcKkiphx7+u4ZQo8kE30iHIRo1tVpYPfU9+CIpji3NIwg0L4kEpYNfT+BYvnE
 u58ThKU6BI3zo81AzL8b6Dget2KXTbPvfcz+8lJ2VfAapNitpabojVRrzdkLVu+Km/GP
 DNQlMAyEJj0UpQy0ysR75S/AWKLGHldvhsBbuBNcU/6tybL1cJ/qixaoz15PGPVm47Ew
 oktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714464567; x=1715069367;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jav8lteTNSu4F424b90QCLrMJEu5ta2MHOpAyyqeoM4=;
 b=AtOVxspmp1c4IsxdRraiXioKmCUHqIIw5eNSTJNVgitF+qu7K25UgetgblnzMQpbjx
 +59DYy03Sst9yooVywWB4hXaapIyknKWebgKOKqJE+X9sNqyOPFG0yxo/sijGlUVhH1I
 jCw1qLKKj4VuGjWuKm43wyuId6vCcDDmvF+5HE0hY8dZJNXz74yvkpcaVETO995w5J0S
 lImB+KWrj8tyz4NKeG1WKd4HEr5jP+dd8jw8RxNCzOG4JGvhlEDyV1GPU/LJ+9BBkyMf
 vXEQqiDsjwmvmQzkq7xOz0JpUR8KCdXnoBkCPmXIg164P0UX8YjLrSCuBKx6QYkzU/vc
 sa+A==
X-Gm-Message-State: AOJu0YxbwnLw0zLCR5DnYaJ/p+hy+s12E//m8CX+sjlv2gq4HGTvqfqn
 hNd2A52k5XGn+13ajjh+zWJflwOTwr1rSvet0jMDv8rj2zj5nc+uNsKcVrMgrLk=
X-Google-Smtp-Source: AGHT+IGRX0rvVVZmrKyG6wA2c5r35ePVLo8BJ+MxgpFhe8OsNZu86zHCzKAsbbB4T5EYN79Ap7AN1A==
X-Received: by 2002:a2e:8ed6:0:b0:2e0:9636:d7e2 with SMTP id
 e22-20020a2e8ed6000000b002e09636d7e2mr2262073ljl.2.1714464567381; 
 Tue, 30 Apr 2024 01:09:27 -0700 (PDT)
Received: from GaryLaptop (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 x23-20020a056a00189700b006edadf8058asm20532426pfh.23.2024.04.30.01.09.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 30 Apr 2024 01:09:26 -0700 (PDT)
Date: Tue, 30 Apr 2024 16:09:21 +0800
To: Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v13 20/20] tests: Add tpm2_test
Message-ID: <20240430080921.37qw275yhhymtvvb@GaryLaptop>
References: <20240425080206.23902-1-glin@suse.com>
 <20240425080206.23902-21-glin@suse.com>
 <20240426171747.15c9ba49@crass-HP-ZBook-15-G2>
 <20240429081005.t6jcnjvlh56bdjaz@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240429081005.t6jcnjvlh56bdjaz@GaryLaptop>
Received-SPF: permerror client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMjksIDIwMjQgYXQgMDQ6MTA6MDVQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gRnJpLCBBcHIgMjYsIDIwMjQgYXQgMDU6MTg6MDRQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1
cm4gd3JvdGU6Cj4gPiBPbiBUaHUsIDI1IEFwciAyMDI0IDE2OjAyOjA2ICswODAwCj4gPiBHYXJ5
IExpbiA8Z2xpbkBzdXNlLmNvbT4gd3JvdGU6Cj4gPiAKPiA+ID4gRm9yIHRoZSB0cG0yIG1vZHVs
ZSwgdGhlIFRDRzIgY29tbWFuZCBzdWJtaXNzaW9uIGZ1bmN0aW9uIGlzIHRoZSBvbmx5Cj4gPiA+
IGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgYSBRRU1VIGluc3RhbmNlIGFuZCBncnViLWVtdS4gVG8g
dGVzdCBUUE0ga2V5Cj4gPiA+IHVuc2VhbGluZyB3aXRoIGEgUUVNVSBpbnN0YW5jZSwgaXQgcmVx
dWlyZXMgYW4gZXh0cmEgT1MgaW1hZ2UgdG8gaW52b2tlCj4gPiA+IGdydWItcHJvdGVjdCB0byBz
ZWFsIHRoZSBMVUtTIGtleSwgcmF0aGVyIHRoYW4gYSBzaW1wbGUgZ3J1Yi1zaGVsbCByZXNjdWUK
PiA+ID4gQ0QgaW1hZ2UuIE9uIHRoZSBvdGhlciBoYW5kLCBncnViLWVtdSBjYW4gc2hhcmUgdGhl
IGVtdWxhdGVkIFRQTSBkZXZpY2UKPiA+ID4gd2l0aCB0aGUgaG9zdCwgc28gdGhhdCB3ZSBjYW4g
c2VhbCB0aGUgTFVLUyBrZXkgb24gaG9zdCBhbmQgdGVzdCBrZXkKPiA+ID4gdW5zZWFsaW5nIHdp
dGggZ3J1Yi1lbXUuCj4gPiAKPiA+IEknbSBnbGFkIHdlJ3JlIGdldHRpbmcgYSB0ZXN0IHdpdGgg
dGhpcyBmZWF0dXJlLiBJdHMgYWxzbyB1bmZvcnR1bmF0ZQo+ID4gdGhhdCB0aGUgdGVzdCBvbmx5
IHdvcmtzIG9uIHRoZSBlbXUgcGxhdGZvcm0sIHdoaWNoIEkgc3VzcGVjdCBpcyB0ZXN0ZWQKPiA+
IGxlc3MuCj4gPiAKPiBEb2luZyBhIGZ1bGwgdGVzdCB3aXRoIFFFTVUgcmVxdWlyZXMgYSBtb3Jl
IHBvd2VyZnVsIHRlc3RzdWl0ZSBzdWNoIGFzCj4gb3BlblFBIHRvIG1hbmlwdWxhdGUgdGhlIE9T
IHRvIHNlYWwgdGhlIGRpc2sgc2VjcmV0IHRvIHRoZSBUUE0gb2YgdGhlCj4gVk0uIFdpdGggZ3J1
Yi1lbXUsIGF0IGxlYXN0IHdlIGNhbiB0ZXN0IHRoZSBUUE0yIHN0YWNrIGFuZCB2ZXJpZnkgdGhl
Cj4gcmVzdWx0IG9mIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0Lgo+IAo+ID4gPiAKPiA+ID4gVGhp
cyB0ZXN0IHNjcmlwdCBmaXJzdGx5IGNyZWF0ZXMgYSBzaW1wbGUgTFVLUyBpbWFnZSB0byBiZSBs
b2FkZWQgYXMgYQo+ID4gPiBsb29wYmFjayBkZXZpY2UgaW4gZ3J1Yi1lbXUuIFRoZW4gYW4gZW11
bGF0ZWQgVFBNIGRldmljZSBpcyBjcmVhdGVkIGJ5Cj4gPiA+IHN3dHBtX2N1c2UgYW5kIFBDUiAw
IGFuZCAxIGFyZSBleHRlbmRlZC4KPiA+ID4gCj4gPiA+IFRoZXJlIGFyZSBzZXZlcmFsIHRlc3Qg
Y2FzZXMgaW4gdGhlIHNjcmlwdCB0byB0ZXN0IHZhcmlvdXMgc2V0dGluZ3MuIEVhY2gKPiA+ID4g
dGVzdCBjYXNlIHVzZXMgZ3J1Yi1wcm90ZWN0IG9yIHRwbTItdG9vbHMgdG8gc2VhbCB0aGUgTFVL
UyBwYXNzd29yZAo+ID4gPiBhZ2FpbnN0IFBDUiAwIGFuZCBQQ1IgMS4gVGhlbiBncnViLWVtdSBp
cyBsYXVuY2hlZCB0byBsb2FkIHRoZSBMVUtTIGltYWdlLAo+ID4gPiB0cnkgdG8gbW91bnQgdGhl
IGltYWdlIHdpdGggdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgYW5kIGNyeXB0b21vdW50LCBhbmQK
PiA+ID4gdmVyaWZ5IHRoZSByZXN1bHQuCj4gPiA+IAo+ID4gPiBCYXNlZCBvbiB0aGUgaWRlYSBm
cm9tIE1pY2hhZWwgQ2hhbmcuCj4gPiA+IAo+ID4gPiBDYzogTWljaGFlbCBDaGFuZyA8bWNoYW5n
QHN1c2UuY29tPgo+ID4gPiBDYzogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29t
Pgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+ID4gLS0t
ClsuLi5dCj4gPiA+IGRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gYi90ZXN0
cy91dGlsL2dydWItc2hlbGwuaW4KPiA+ID4gaW5kZXggNDk2ZTFiYWIzLi5mODY0MjU0M2QgMTAw
NjQ0Cj4gPiA+IC0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgo+ID4gPiArKysgYi90ZXN0
cy91dGlsL2dydWItc2hlbGwuaW4KPiA+ID4gQEAgLTc1LDYgKzc1LDcgQEAgd29ya19kaXJlY3Rv
cnk9JHtXT1JLRElSOi1gbWt0ZW1wIC1kICIke1RNUERJUjotL3RtcH0vZ3J1Yi1zaGVsbC5YWFhY
WFhYWFhYImB9IHwKPiA+ID4gIAo+ID4gPiAgLiAiJHtidWlsZGRpcn0vZ3J1Yi1jb3JlL21vZGlu
Zm8uc2giCj4gPiA+ICBxZW11b3B0cz0KPiA+ID4gK2dydWJlbXVvcHRzPQo+ID4gPiAgc2VyaWFs
X3BvcnQ9Y29tMAo+ID4gPiAgc2VyaWFsX251bGw9Cj4gPiA+ICBoYWx0X2NtZD1oYWx0Cj4gPiA+
IEBAIC0yODEsNiArMjgyLDkgQEAgZm9yIG9wdGlvbiBpbiAiJEAiOyBkbwo+ID4gPiAgICAgIC0t
cWVtdS1vcHRzPSopCj4gPiA+ICAJcXM9YGVjaG8gIiRvcHRpb24iIHwgc2VkIC1lICdzLy0tcWVt
dS1vcHRzPS8vJ2AKPiA+ID4gIAlxZW11b3B0cz0iJHFlbXVvcHRzICRxcyIgOzsKPiA+ID4gKyAg
ICAtLWdydWItZW11LW9wdHM9KikKPiA+ID4gKwlxcz1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUg
J3MvLS1ncnViLWVtdS1vcHRzPS8vJ2AKPiA+ID4gKwlncnViZW11b3B0cz0iJGdydWJlbXVvcHRz
ICRxcyIgOzsKPiA+IAo+ID4gSSdtIG9uIHRoZSBmZW5jZSBvbiB0aGlzLiAnLS1xZW11LW9wdHMn
IGNvdWxkIGp1c3QgYmUgcmV1c2VkLCBhbHRob3VnaAo+ID4gaXQgbWlnaHQgYmUgYSBsaXR0bGUg
Y29uZnVzaW5nLCBhcyBpdCB3b3VsZCBiZSBtaXNuYW1lZC4gSXQgd291bGQgYmUKPiA+IG5pY2Ug
dG8gdGhpbmsgb2YgYSB3YXkgdG8gY29tYmluZSAtLXFlbXUtb3B0cyBhbmQgLS1ncnViLWVtdS1v
cHRzIGludG8KPiA+IG9uZSBhcHByb3ByaWF0ZWx5IG5hbWVkIGFyZ3VtZW50IChwZXJoYXBzIGp1
c3QgLS1lbXUtb3B0cz8pLiBUaGV5IGFyZQo+ID4gbXV0dWFsbHkgZXhjbHVzaXZlIGluIHRoZSBz
ZW5zZSB0aGF0IHRoZXkgd2lsbCBib3RoIG5ldmVyIGJlIGluIGVmZmVjdAo+ID4gZm9yIGEgZ2l2
ZW4gdGFyZ2V0LiBBbHNvLCBwcmVmaXhpbmcgd2l0aCAnZ3J1YicgZ29lcyBhZ2FpbnN0IHRoZQo+
ID4gZXhpc3RpbmcgbmFtaW5nIHNjaGVtZSwgc28gcmVnYXJkbGVzcyBzaG91bGQgbm90IGJlIGRv
bmUuCj4gPiAKPiBUaGVuIEknZCBqdXN0IGFwcGVuZCAke3FlbXVvcHRzfSB0byB0aGUgZ3J1Yi1l
bXUgY29tbWFuZCBzaW5jZSByZW5hbWluZwo+IHRoZSAnLS1xZW11LW9wdHMnIHdpbGwgYWZmZWN0
IG90aGVyIHRlc3Qgc2NyaXB0cy4gVGhpcyBoYXMgdG8gYmUgZG9uZSBpbgo+IGEgc2VwYXJhdGUg
cGF0Y2ggc2V0Lgo+IApJdCdzIGFjdHVhbGx5IG5vdCBmZWFzaWJsZSB0byBhcHBlbmQgJHtxZW11
b3B0c30gdG8gZ3J1Yi1lbXUgc2luY2UgdGhlCmZvbGxvd2luZyBsaW5lIHdpbGwgYmUgZXhlY3V0
ZWQgd2hlbiAkZGVidWcgaXMgbm90IHNwZWNpZmllZDoKCnFlbXVvcHRzPSIke3FlbXVvcHRzfSAt
bm9ncmFwaGljIC1tb25pdG9yIGZpbGU6L2Rldi9udWxsIgoKVGh1cywgYSBzZXBhcmF0ZSB2YXJp
YWJsZSBmb3IgZ3J1Yi1lbXUgaXMgbmVjZXNzYXJ5LiBJJ2xsIGNoYW5nZSB0aGUKb3B0aW9uIHRv
ICctLWVtdS1vcHRzJyBhbmQgdGhlIHZhcmlhYmxlIHRvICckZW11b3B0cycuCgpHYXJ5IExpbgoK
PiBHYXJ5IExpbgo+IAo+ID4gR2xlbm4KPiA+IAo+ID4gPiAgICAgIC0tZGlzaz0qKQo+ID4gPiAg
CWRzaz1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1kaXNrPS8vJ2AKPiA+ID4gIAlpZiBb
ICR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3JtfSA9IGVtdSBdOyB0aGVuCj4gPiA+IEBAIC01NzYsNyAr
NTgwLDcgQEAgZWxpZiBbIHgkYm9vdCA9IHhlbXUgXTsgdGhlbgo+ID4gPiAgICAgIGNhdCA+IiR3
b3JrX2RpcmVjdG9yeS9ydW4uc2giIDw8RU9GCj4gPiA+ICAjISBAQlVJTERfU0hFQkFOR0AKPiA+
ID4gIFNESVI9XCQocmVhbHBhdGggLWUgXCR7MCUvKn0pCj4gPiA+IC1leGVjICIkKHJlYWxwYXRo
IC1lICIke2J1aWxkZGlyfSIpL2dydWItY29yZS9ncnViLWVtdSIgLW0gIlwkU0RJUi8ke2Rldmlj
ZV9tYXAjIyovfSIgLS1tZW1kaXNrICJcJFNESVIvJHtyb290dGFyIyMqL30iIC1yIG1lbWRpc2sg
LWQgIi9ib290L2dydWIiCj4gPiA+ICtleGVjICIkKHJlYWxwYXRoIC1lICIke2J1aWxkZGlyfSIp
L2dydWItY29yZS9ncnViLWVtdSIgLW0gIlwkU0RJUi8ke2RldmljZV9tYXAjIyovfSIgLS1tZW1k
aXNrICJcJFNESVIvJHtyb290dGFyIyMqL30iIC1yIG1lbWRpc2sgLWQgIi9ib290L2dydWIiICR7
Z3J1YmVtdW9wdHN9Cj4gPiA+ICBFT0YKPiA+ID4gIGVsc2UKPiA+ID4gICAgICBjYXQgPiIkd29y
a19kaXJlY3RvcnkvcnVuLnNoIiA8PEVPRgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
