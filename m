Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90CAECCF9E9
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 22:51:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCQcQ-00085y-0F; Fri, 24 Oct 2025 18:50:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcO-00085p-7C
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:44 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcL-0003ap-QV
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:43 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-b6d6c11f39aso248029366b.2
 for <grub-devel@gnu.org>; Fri, 24 Oct 2025 15:50:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761346239; x=1761951039; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=62vtZTXRLsZH+peaycmPvvVKyUZPYY0eBEb4GVZ0HHw=;
 b=B34O/N51FlBlpvI1JhLxmC9TN8MsBZfj6sihHtWpk+tCz6zVFLVip2rC1nsYVGnqPH
 tLsmd5HzJ/y9ttyvNL3nWxoWe/YmgoTKTrp629ZEgBUeii3cQ9dxkga1mNcCb25XrSKD
 5qhhdLOOQwpe9HMyQmqxfdhJYQ1ORxsXXQ3+yn+B4eKlDW3KtKti3xkd2J2/cFg++Baf
 L+S2381Y5JubhOp/PjLtGe8fbmaFxANz/mipp/+dCd+05w8Jyl5LERdKQSQc1zc3JyeW
 dZWCyS6/2mJzor3LObW0Q0HWK604PhQxF8XaaSm2OhUIS2zfuJU5k3vR6zrGq/fzIP4W
 U9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761346239; x=1761951039;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=62vtZTXRLsZH+peaycmPvvVKyUZPYY0eBEb4GVZ0HHw=;
 b=qTub4HTrGyyASwg2Pj8h9kOw8HpfvvpBtEVUdWo3KMm1jO9XwZtDXv3WG0oWVnC8tg
 gYxqH5QUxRCM4tVxHxD8do5nxvP4Ep3ROhykxuBNtg488xHKsyzJ/5SlZOC2a2vYwTfS
 9nDYzSh8Zo1mjgljpjY96lurMCZ9gOln+c8JLd8PgSZ27sbycYDD9Dy5urkM4D9szrJ4
 u9lW26r2a08tXy5202jhaBzeuoERVivjpYyahUR7MYfe3pL44x/QZpi21BkXSvbjDtBc
 FR9Vrckld9VGips8wx2NqfMIsH0aWNNMQesEvoungoLh8/9g5N/9yXesarK/FH+3bcUO
 j7cA==
X-Gm-Message-State: AOJu0Yw0G2dJMnGrlGutAhFenstO2ZNDfJDkXQuHG12lR9ZfC1pQEMHO
 p90pH7rn4ZIgzfabu6cSoollbO0ZdfuzdBrjIT2MTaP4ComhlH7L0hwwRY1Up22l7vL6gfvcs6h
 cjPg+IUjtUrsXSrvnxT5nOHjsTcck1v4ioloO
X-Gm-Gg: ASbGncv/6Fb4KQtgj0+uq4346sprhleSfyq0akNRZQOK6Z0/aclCGFyX3A0nXNDNPFO
 mpjbih0D6qrLNQ1UKp9P0W68rj5Y7cQu4lRW9KTBg6lmDbcUtayljWbXyJ7xYBKqa/6A8HlCnGO
 8zY4sHw6IoyrUN/2CRpi2f2zOWXaZ97EN9RXB1dlz2LjIsZB/02keyBXCJY61zt3+Mbzu1vxoWI
 +2kYh3PZSRNAeTZSbO9yHYrBwmFUlp5rltH5Zee1O8wk/UgvMzdK27MwOLe
X-Google-Smtp-Source: AGHT+IGz0hYvhYeI4LBLVIHVSel/n2Bl3R1Hv0SVD5PQluuxKmvECwh3zLaCko6mgO0RfGSNurS/d+Xo01ZehNBrE/M=
X-Received: by 2002:a17:907:968b:b0:b41:abc9:6154 with SMTP id
 a640c23a62f3a-b6d51bfb0a0mr913767566b.30.1761346239012; Fri, 24 Oct 2025
 15:50:39 -0700 (PDT)
MIME-Version: 1.0
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
 <20251024205632.15108-2-daniel.kiper@oracle.com>
In-Reply-To: <20251024205632.15108-2-daniel.kiper@oracle.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 24 Oct 2025 17:50:27 -0500
X-Gm-Features: AS18NWDOUxmXy9mL-kfyLcJVNY5i5Dn_aWtPo0zQ7LPlegZss3u5gykuVgmb568
Message-ID: <CA+04=DYtnBZPVwwmwE_Xp9Vz5d4ztKNUBi0zpCDcFQmZKWdELg@mail.gmail.com>
Subject: Re: [PATCH 1/3] bootstrap: Fix patching warnings
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62a.google.com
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

TG9va3MgZ29vZCB0byBtZSwgdGhhbmsgeW91LgoKUmV2aWV3ZWQtYnk6IEFuZHJldyBIYW1pbHRv
biA8YWRoYW1pbHRAZ21haWwuY29tPgoKCk9uIEZyaSwgT2N0IDI0LCAyMDI1IGF0IDM6NTjigK9Q
TSBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6
Cj4KPiBDdXJyZW50bHkgYm9vdHN0cmFwIGNvbXBsYWlucyBpbiB0aGUgZm9sbG93aW5nIHdheSB3
aGVuCj4gcGF0Y2hpbmcgZ251bGliIGZpbGVzOgo+Cj4gICBwYXRjaGluZyBmaWxlIHJlZ2NvbXAu
Ywo+ICAgSHVuayAjMiBzdWNjZWVkZWQgYXQgMTAyOSB3aXRoIGZ1enogMi4KPiAgIEh1bmsgIzUg
c3VjY2VlZGVkIGF0IDE3MTYgd2l0aCBmdXp6IDIuCj4gICBwYXRjaGluZyBmaWxlIHJlZ2V4ZWMu
Ywo+ICAgcGF0Y2hpbmcgZmlsZSBiYXNlNjQuYwo+ICAgcGF0Y2hpbmcgZmlsZSByZWdleGVjLmMK
PiAgIEh1bmsgIzEgc3VjY2VlZGVkIGF0IDgwNyAob2Zmc2V0IC0yMSBsaW5lcykuCj4KPiBMZXQn
cyBmaXggaXQgYnkgYWRkaW5nIG1pc3NpbmcgIlxmIiBhbmQgYW1lbmRpbmcgbGluZQo+IG51bWJl
cnMgaW4gdGhlIHBhdGNoZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVz
L2ZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsucGF0Y2ggfCA0ICsrLS0KPiAgZ3J1Yi1jb3JlL2xp
Yi9nbnVsaWItcGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBhdGNoICAgICAgICAgIHwgMiArLQo+
ICAyIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPgo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdjb21wLXJlc291
cmNlLWxlYWsucGF0Y2ggYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdjb21w
LXJlc291cmNlLWxlYWsucGF0Y2gKPiBpbmRleCBiMmU5MDAwMjMuLjYyZTc2MjNhNiAxMDA2NDQK
PiAtLS0gYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdjb21wLXJlc291cmNl
LWxlYWsucGF0Y2gKPiArKysgYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdj
b21wLXJlc291cmNlLWxlYWsucGF0Y2gKPiBAQCAtNTAsNyArNTAsNyBAQAo+ICAtICByZXR1cm4g
UkVHX05PRVJST1I7Cj4gICsgIHJldHVybiBlcnI7Cj4gICB9Cj4gLQo+ICsKPiAgIC8qIElmIGl0
IGlzIHBvc3NpYmxlIHRvIGRvIHNlYXJjaGluZyBpbiBzaW5nbGUgYnl0ZSBlbmNvZGluZyBpbnN0
ZWFkIG9mIFVURi04Cj4gIEBAIC0xNjc3LDEyICsxNjc3LDExIEBAIGNhbGNfZWNsb3N1cmVfaXRl
ciAocmVfbm9kZV9zZXQgKm5ld19zZXQsIHJlX2RmYV90ICpkZmEsIElkeCBub2RlLCBib29sIHJv
b3QpCj4gICAgICAgewo+IEBAIC0xMDYsNSArMTA2LDUgQEAKPiAgKwo+ICArICByZXR1cm4gZXJy
Owo+ICAgfQo+IC0KPiArCj4gICAvKiBGdW5jdGlvbnMgZm9yIHRva2VuIHdoaWNoIGFyZSB1c2Vk
IGluIHRoZSBwYXJzZXIuICAqLwo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2dudWxpYi1w
YXRjaGVzL2ZpeC11bnVzZWQtdmFsdWUucGF0Y2ggYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRj
aGVzL2ZpeC11bnVzZWQtdmFsdWUucGF0Y2gKPiBpbmRleCBiYTUxZjFiZjIuLmI1NmFiNGJiNCAx
MDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC11bnVzZWQtdmFs
dWUucGF0Y2gKPiArKysgYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC11bnVzZWQt
dmFsdWUucGF0Y2gKPiBAQCAtMSw2ICsxLDYgQEAKPiAgLS0tIGEvbGliL3JlZ2V4ZWMuYyAgICAy
MDIwLTEwLTIxIDE0OjI1OjM1LjMxMDE5NTkxMiArMDAwMAo+ICArKysgYi9saWIvcmVnZXhlYy5j
ICAgIDIwMjAtMTAtMjEgMTQ6MzI6MDcuOTYxNzY1NjA0ICswMDAwCj4gLUBAIC04MjgsNyArODI4
LDExIEBACj4gK0BAIC04MDcsNyArODA3LDExIEBACj4gICAgICAgICAgICAgICAgICAgICBicmVh
azsKPiAgICAgICAgICAgICAgICAgICBpZiAoX19nbGliY191bmxpa2VseSAoZXJyICE9IFJFR19O
T01BVENIKSkKPiAgICAgICAgICAgICAgICAgICAgIGdvdG8gZnJlZV9yZXR1cm47Cj4gLS0KPiAy
LjExLjAKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
