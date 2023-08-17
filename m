Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8548C64E96
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 20:32:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWjfB-0005WB-6r; Thu, 17 Aug 2023 16:32:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjf9-0005Vg-7s
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:32:11 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjf6-0004jy-50
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:32:10 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-319779f0347so232517f8f.1
 for <grub-devel@gnu.org>; Thu, 17 Aug 2023 13:32:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692304325;
 x=1692909125; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=J+0LWVpTaMcAcgSUCRCcw+HL5VMa1bOcmqC7TTYUnb4=;
 b=vlkWtFabQbXbOwP59sbZgEUGt+zEqQxyECzU+l6sWvEwFmd4VkNGRbswyu1C2B9Gyn
 /e4gGY0eL80M+DhgnQz144trd+d3Hw6AqSv7tX17fznt0aV71iKo7YVbQlp793KSzcUv
 jliFnBpRqT42YiSZWvQyvHtLxbvRzi9no/xEuVI2VQOdi7IoeumvEz1m8BjCMylPBJP7
 LOTzTx2F4lGrwaLMTYdb58OaVOus78WrIHD8QKy+ahhScj+xm+JfYaz7/LnNhK1HyWWg
 RqnLbGCoSL32w+0Lc91lJNWEpVU5fYoHFdn7C57/FrmuMfp2yvpG93W/gB4QshP5+DkG
 TGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692304325; x=1692909125;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=J+0LWVpTaMcAcgSUCRCcw+HL5VMa1bOcmqC7TTYUnb4=;
 b=gF3R/GhnRMbmVaTP52eE4RMql4rLKQ9kP0qusiSJZw1qzzWufNAOSVDqT2THauQVPO
 FGQ43BCwuuNhgfTpdhE334aM77zdwpeXAax8ra7Cep+n/qStahe9bv4PuOggevZMa0QN
 ERxbL+y32uNnTdbZnNJuC62EaxzUuQf+3Wg1i8flaJGYuAFbEivnQh4IXrTcPmOoaqkJ
 j0BbTgx7jLK7YphuzIIezXZQiaD11TAOxAW+m5TLGfP0jOq4qtAmCpYHKBQrRK5QfEX8
 fQcxBt53WLteA64Hkyk8CTyc6rSj2J45mYsscndE98ndb8JM1HaMqnJyMozPYygLuIU8
 uYlw==
X-Gm-Message-State: AOJu0YxoETEK2Vlp7GxvLN/40Y/1C7PHlfIgXoYN2aDXhtwkCQ/HhAH1
 krjw+nBY1V8mLUzWRFAKtcixUM4n3AVONNIy8Os=
X-Google-Smtp-Source: AGHT+IFPGIVRnPLeezOblDXN7Ul/qR8NYly8FJIYX6WvMu8MQx/sUPs6uZE4m9BDAlLAFAT8Sgydrg==
X-Received: by 2002:adf:eb43:0:b0:314:1230:29b0 with SMTP id
 u3-20020adfeb43000000b00314123029b0mr352664wrn.52.1692304325093; 
 Thu, 17 Aug 2023 13:32:05 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 l15-20020a056402124f00b0051dfa2e30b2sm196139edw.9.2023.08.17.13.32.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Aug 2023 13:32:04 -0700 (PDT)
Date: Thu, 17 Aug 2023 15:31:52 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: regression in cryptomount -u
Message-ID: <20230817153152.43d4091b@crass-HP-ZBook-15-G2>
In-Reply-To: <20230817105037.13760a4a.olaf@aepfle.de>
References: <20230817105037.13760a4a.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=development@efficientek.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVGh1LCAxNyBBdWcgMjAyMyAxMDo1Mjo1OCArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBQcmlvciBjb21taXQgM2NmMmU4NDhiYzAzICgiZGlzay9jcnlwdG9k
aXNrOiBBbGxvd3MgVVVJRHMgdG8gYmUgY29tcGFyZWQKPiBpbiBhIGRhc2gtaW5zZW5zaXRpdmUg
bWFubmVyIikgdGhlIGdydWIuY2ZnIGJlbG93IHdvcmtlZCBhcyBleHBlY3RlZDoKPiBjcmVhdGUg
YSBtZW51LCB3aGljaCBpZiBzZWxlY3RlZCB0cmllcyB0byBvcGVuIHRoZSBzcGVjaWZpZWQgcGFy
dGl0aW9uCj4gYW5kIGRvZXMgZnVydGhlciBwcm9jZXNzaW5nLiBJbiBjYXNlIHRoZSBwYXNzcGhy
YXNlIHdhcyB3cm9uZywgaXQgd291bGQKPiBqdXN0IHJldHVybiBhbmQgb2ZmZXIgdGhlIG1lbnUg
YWdhaW4uCj4gCj4gV2l0aCB0aGUgY29tbWl0IGFib3ZlLCB0aGUgc3BlY2lmaWVkIHBhcnRpdGlv
biBpcyBvcGVuZWQsIGJ1dCBjcnlwdG9tb3VudAo+IHJldHVybnMgYW4gZXJyb3IuIEFzIGEgcmVz
dWx0IG5vIGZ1cnRoZXIgcHJvY2Vzc2luZyBpcyBkb25lLCB0aGUgbWVudSBpcwo+IHNob3duIGFn
YWluLiBJdCBuZWVkcyB0byBiZSBzZWxlY3RlZCBvbmNlIG1vcmUgdG8gZG8gdGhlIGFjdHVhbCBw
cm9jZXNzaW5nLgo+IAo+IFRoaXMgY2hhbmdlIHdvcmtzIGZvciBtZToKPiAKPiAtLS0gYS9ncnVi
LWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiArKysgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNr
LmMKPiBAQCAtMTIzNiw3ICsxMjM2LDcgQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5fZGV2aWNlIChj
b25zdCBjaGFyICpuYW1lLAo+ICAgIGRldiA9IGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9y
ZWFsIChuYW1lLCBzb3VyY2UsIGNhcmdzKTsKPiAgICBpZiAoZGV2KQo+ICAgICAgewo+IC0gICAg
ICByZXQgPSAoY2FyZ3MtPnNlYXJjaF91dWlkICE9IE5VTEwgJiYgZ3J1Yl9zdHJjYXNlY21wIChj
YXJncy0+c2VhcmNoX3V1aWQsIGRldi0+dXVpZCkgPT0gMCk7Cj4gKyAgICAgIHJldCA9IGNhcmdz
LT5zZWFyY2hfdXVpZCAmJiAhZ3J1Yl91dWlkY2FzZWNtcChjYXJncy0+c2VhcmNoX3V1aWQsIGRl
di0+dXVpZCwgc2l6ZW9mKGRldi0+dXVpZCkpOwoKWW91IGNvbmZ1c2VkIG1lIHdpdGggdGhlIHVu
bmVjZXNzYXJ5IGNoYW5nZXMgaGVyZSBpbnRvIHRoaW5raW5nIHRoZXJlCndhcyBhIGxvZ2ljIGVy
cm9yLiBZZXMsIGdydWJfc3RyY2FzZWNtcCBzaG91bGQgYmUgcmVwbGFjZWQgd2l0aApncnViX3V1
aWRjYXNlY21wIGhlcmUuIFRoYW5rcyBmb3IgY2F0Y2hpbmcgdGhpcy4gV291bGQgeW91IGxpa2Ug
dG8gc2VuZAphIHByb3BlciBwYXRjaCB0byB0aGUgbGlzdCBvciBzaG91bGQgST8KCkdsZW5uCgo+
ICAgICAgICBnb3RvIGNsZWFudXA7Cj4gICAgICB9Cj4gIAo+IAo+IAo+IHN1Ym1lbnUgeCB7Cj4g
ICBpbnNtb2QgbHVrcwo+ICAgaWYgY3J5cHRvbW91bnQgLXUgJHt1dWlkX3dpdGhvdXRfZGFzaGVz
fSA7IHRoZW4KPiAgICAgZG9fd29yawo+ICAgZmkKPiB9Cj4gCj4gCj4gT2xhZgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
