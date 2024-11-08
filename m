Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E849DD64074
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 18:17:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9TXZ-0005yh-5P; Fri, 08 Nov 2024 13:17:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9TXJ-0005qI-4s
 for grub-devel@gnu.org; Fri, 08 Nov 2024 13:16:55 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9TXG-0004Co-E6
 for grub-devel@gnu.org; Fri, 08 Nov 2024 13:16:44 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-7b157c9ad12so170635585a.1
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 10:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1731089801;
 x=1731694601; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=LTAWIIeH/spY3R6NVBhWvLVtKvDyze2Ser+6YW52IrY=;
 b=Rq2eR4I24eCRb72W8SewDjfUo6CnuUzmDLsbyXCI7u0ApBgAFRQYvQit6Xaretqx1V
 KmQmIfBL5DrgRMTR1PdJHJKRLBsaSqL1K+bsqCKBWCw0vLD2hsRr14jKk21+0Z5rHEk6
 F24yJRZ1iXeqIieJBijldscBEYfG6SLGomeZEKY+hVxBSlfKJOOUYRNvVQIubpPTdPGH
 17OucZcQ56Y6XS7W6zVzuvWiIozENbOOucUkahiXqu81ypGQ/87pL9A+leOEuHOf3gyr
 19mZIsvnMja9X3wLxEWHq46y3wg9uN+zseUeuOGy24yw8rhANv3B2c4g/6aLlnu8BMJ9
 IYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731089801; x=1731694601;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LTAWIIeH/spY3R6NVBhWvLVtKvDyze2Ser+6YW52IrY=;
 b=ukS2WnLCIi952mNFOn+HPXjSPUf79R3yXvQqJGBbRHb/WnaOnAHFW8BTIGHo6nT4h3
 /nLG5IV40/n5YALbl9v6zUsI/0HrOJiYpZxk1UQUsJ3g2onbNkXBSQhU9+846bZdOeX6
 ncMxNll21m8T0je6AURkbU5L72OFNMlsgOokVP70PvGj7oLraiqowNwsgudcc26FZp9V
 tafIGuP3PeRf+GMsJM3/8YH2zYzc+uOzLGk6S5LHERf1zLq0Zt1hifVvLaS0lhdxBQpW
 geBXb9bJjAqbxUpqcwmUonCqh3m9ZglEBZsCtkXeuMyENLQeMk0BE1EfvzNyXAFE+rRa
 4ZXQ==
X-Gm-Message-State: AOJu0YwkfWEVODFSjZrlJ+KERBLWu0viokwvdLAnhfFxYJ0BhvAzKG4F
 9Lf0PLoocMzsviD2yEAZ+AQUhCkjez2PKAZ5FYEw+Nq6WpLZLsel4mM3wRhdr022VurE546MW6p
 L5g==
X-Google-Smtp-Source: AGHT+IEohT0mWYNHbk6zJsaRSfeU3b/u8dEmlzf5R81Z3NFMPXEv1xNobcszzYmZHDNbHmJQLwTVuw==
X-Received: by 2002:a05:620a:191d:b0:7b1:4579:80ea with SMTP id
 af79cd13be357-7b331f30f8emr365663185a.60.1731089800697; 
 Fri, 08 Nov 2024 10:16:40 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7b32ac2dd8csm182811185a.25.2024.11.08.10.16.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Nov 2024 10:16:40 -0800 (PST)
Date: Fri, 8 Nov 2024 12:16:43 -0600
From: Glenn Washburn <development@efficientek.com>
To: =?UTF-8?B?5q615Lqa5YuH?= via Grub-devel <grub-devel@gnu.org>
Cc: =?UTF-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>, =?UTF-8?B?5L2Y?=
 =?UTF-8?B?5byA6ZSQ?= <shekairui@bytedance.com>, =?UTF-8?B?6IOh5pil5Y2O?=
 <huchunhua.435@bytedance.com>, =?UTF-8?B?546L5by6?=
 <wangqiang.wq.frank@bytedance.com>, "liyongqiang@huaqin.com"
 <liyongqiang@huaqin.com>, "sunming@huaqin.com" <sunming@huaqin.com>
Subject: Re: grub menu gets stuck issue report and fix patch merge request
Message-ID: <20241108121643.692638b8@crass-HP-ZBook-15-G2>
In-Reply-To: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
References: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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

SGkg5q615Lqa5YuHLAoKSSB0aGluayB5b3Ugd2lsbCBnZXQgbW9yZSBvZiBhIHJlc3BvbnNlIGlm
IHlvdSB1c2UgZ2l0LXNlbmQgdG8gc2VuZAp0aGlzIHBhdGNoIGlubGluZSAobm90IGF0dGFjaGVk
KSwgYW5kIHRvIENDIERhbmllbCAoRGFuaWVsIEtpcGVyCjxka2lwZXJAbmV0LXNwYWNlLnBsPiku
IEFuZCBkbyBwZXJpb2RpY2FsbHkgY2hlY2sgYmFjayBpbi4gSSBoYXZlIHRoZQpmZWVsaW5nIHRo
YXQgRGFuaWVsIGlzIG92ZXJ3aGVsbWVkIHdpdGggc29tZSBsYXJnZSBwYXRjaCBzZXRzIGFuZCBt
YXkKdGFrZSBzb21lIHRpbWUgdG8gZ2V0IHRvIHRoaXMuCgpHbGVubgoKT24gVGh1LCAyNiBTZXAg
MjAyNCAwMzoxMTowNCAtMDUwMArmrrXkuprli4cgdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxA
Z251Lm9yZz4gd3JvdGU6Cgo+IEhpIEFsbCwKPiAKPiAqV2UgYXJlIHdvcmtpbmcgb24gRGViaWFu
IDEwIE9TIHZlcnNpb24gYW5kIEludGVsIFhlb24tMjc3NVRFIEhXIG1vZGVsCj4gcGxhdGZvcm0u
IFdlIGZvdW5kIGEgZ3J1YiBpc3N1ZSB0aGF0IGdydWIgbWVudSB3aWxsIGJlIHN0dWNrIHdpdGgg
YSAxLzIwMAo+IHJhdGlvIGluIEFDIHBvd2VyIG9uL29mZiBzdHJlc3MgdGVzdC4gQWZ0ZXIgbXVs
dGlwbGUgdmFsaWRhdGlvbiBhbmQgd2UKPiBjby13b3JrZWQgd2l0aCBJbnRlbCwgd2UgZm91bmQg
dGhlIHJvb3QgY2F1c2UgaXMgdW5yZWxpYWJsZSAicmR0c2MiCj4gaW5zdHJ1Y3Rpb24gdXNhZ2Uu
ICoKPiAKPiAqQW5kIEkgYWxyZWFkeSByYWlzZWQgYSBidWcgd2l0aCB1cmw6Cj4gKipodHRwczov
L3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjYyNTcKPiA8aHR0cHM6Ly9zYXZhbm5h
aC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2MjU3PioqIGFuZCBhdHRhY2hlZCByZWxhdGVkIGZp
eAo+IHBhdGNoIGJvdGggdG8gYnVnIHRpY2tldCBhbmQgdGhpcyBtYWlsJ3MgYXR0YWNobWVudC4g
SW4gcGF0Y2gsIEkgZGlkIGEKPiBkZXRhaWxlZCBleHBsYW5hdGlvbiBhbmQgc29tZSBpbmZvcm1h
dGlvbiBmcm9tIEludGVsJ3MgZXhwZXJ0LiBXZSBhcmUgZWFnZXIKPiB0byBtZXJnZSB0aGlzIGZp
eCB3aXRoIGdydWIgc28gdGhhdCBhbGwgR05VIGdydWIgdXNlcnMgd2lsbCBtZWV0IHRoaXMgaXNz
dWUKPiBhbnkgbW9yZS4qCj4gKklmIHRoZXJlIGlzIGFueSBwcm9ibGVtLCBwbGVhc2UgbGV0IHVz
IGtub3cgYnkgbWFpbCBvciBidWcgdGlja2V0LioKPiAqV2UgYXJlIGFsbCBsb29raW5nIGZvcndh
cmQgdG8geW91ciBmZWVkYmFjayEqCj4gCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+IEJlc3QgUmVnYXJkcywKPiBX
aWxsIER1YW4KPiBTaGFuZ2hhaSBZYW5ncHUgRGlzdHJpY3QgRG91WWluIE5ldyBKaWFuZ3dhbiBT
cXVhcmUgVDJCIDNGCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
