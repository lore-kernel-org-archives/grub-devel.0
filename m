Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWfj4-0001LB-A9
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 07:01:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54820)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <nvinson234@gmail.com>) id 1iWfj0-0001Gf-SW
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:01:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <nvinson234@gmail.com>) id 1iWfiy-0008Mc-TN
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:01:46 -0500
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844]:33898)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <nvinson234@gmail.com>)
 id 1iWfiy-0008MJ-PY
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:01:44 -0500
Received: by mail-qt1-x844.google.com with SMTP id i17so19906406qtq.1
 for <grub-devel@gnu.org>; Mon, 18 Nov 2019 04:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=dAzudPB85LtGZHxJWmms+g1T9Q4Zq1EWt0huAog3DXQ=;
 b=sFZKPNvMBeEn3B9ATkWgYKxu5nGGCVkOAq57ShtM2cx980Qf8+1fQI3t1gawSDekB+
 kcdcB6MkRYKoLjGoSiG7q11RXfS9+ZDGGnhp/VqyADRjg4ErzCbovn8LtGcnWA2ysVkw
 Um2MLPSkO+GiNmjp+vFhm7v/CniEvvhsnaP/HkGL3H0pbzTjc8vrLYArTMLpqjIVyoPQ
 sEAAwX6eW1k6KGoBAt85i8ZMaxzsCWvSn943BmYwgqEDUtEmwCKidcQ7eOPmwtoqsxty
 1AUAou5FtcVSh61DyTKj+5ccuOG6DTop6FITt8Q+ruxZrXA+dFHTQsiff519QDNHsZSu
 sM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=dAzudPB85LtGZHxJWmms+g1T9Q4Zq1EWt0huAog3DXQ=;
 b=bIHOQYWG5hQiMkZLK+5loXWbXQ07hcc90VB00N9umTdu+EDDX5PmwqxBBn+M9Z633t
 XASGKnHzf0yTlbCe99TplULiQs7HGSs7u+paNPMHnaM+u7nMZo2Tngt20A4h6llfz4Za
 aopLgJDKKB1h0ndvcorp7iITy4q1QJG/m6XK0Cj/ypVxHOl1eptvQZEQ4xrujle7Sbj+
 mI5FbaVvsiHdqo5QzHrUm+ZppgTdvKy9L3y2Jee/4rFkXG8nKVhuQywiozVqF/1O/uL5
 WcHJDFVG2ZlMWin+oA4ZFQ3C0iKbDV7r3qe9Kwd1SVmIdvwch7GdJPQnA/xHlFqz6XOi
 69Dg==
X-Gm-Message-State: APjAAAW4yTf41x/u7zRKv0tBkBNrH+IQeDac8I8QqnBa+bjl2lIdqL1o
 k3EPxsHPh8KbhjTO0bEZu0bGZiiB
X-Google-Smtp-Source: APXvYqwPBL6aUIx7LEkZ3+h5zuM7G+zbdhh35B4wqTCXRfvKim+IGC7vVXa+xpD4cgqcnJn8kyvEIg==
X-Received: by 2002:ac8:4610:: with SMTP id p16mr25848722qtn.84.1574078502648; 
 Mon, 18 Nov 2019 04:01:42 -0800 (PST)
Received: from ?IPv6:2606:a000:111d:3fe:199f:85f9:e07c:cd00?
 (2606-a000-111d-03fe-199f-85f9-e07c-cd00.inf6.spectrum.com.
 [2606:a000:111d:3fe:199f:85f9:e07c:cd00])
 by smtp.gmail.com with ESMTPSA id h24sm7982500qtn.36.2019.11.18.04.01.41
 for <grub-devel@gnu.org>
 (version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 18 Nov 2019 04:01:42 -0800 (PST)
Subject: Re: workaround for MS Windows' insanity (ignores partition types /
 hidden flag since 2018)
To: grub-devel@gnu.org
References: <3c882104-2e32-41a2-ee51-71c91a773d37@gmx.net>
From: Nicholas Vinson <nvinson234@gmail.com>
Message-ID: <05265e58-3f28-2fc5-cd2f-3a601ef16ff1@gmail.com>
Date: Mon, 18 Nov 2019 07:01:40 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.9.0
MIME-Version: 1.0
In-Reply-To: <3c882104-2e32-41a2-ee51-71c91a773d37@gmx.net>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::844
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Nov 2019 12:01:48 -0000

T24gMTEvMTMvMTkgMTg6MTMsIE1hcmNlbCBQYXJ0YXAgd3JvdGU6DQo+IERlYXIgZ3J1YiBk
ZXZzLA0KPiBhcyB3ZSBoYXZlIGp1c3QgbGFzdCB3ZWVrIHJlbGVhc2VkIGEgaHVuZHJlZCBv
ZiBvdXIgZGViaWFuLWJhc2VkIGh0dHBzOi8vZ2l0aHViLmNvbS9mc2Z3LWRyZXNkZW4vdXNi
LWxpdmUtbGludXgvIHN0aWNrcyAuLiBhbmQgYXQgdGhlIG1vbWVudCBhcmUgcm9sbGluZyBv
dXQgYSB2ZXJzaW9uIGZvciBwcmltYXJ5IHNjaG9vbHMsIEkgaGF2ZSBzdHVtYmxlZCBvdmVy
IHRoZSBwdXJlIHN0dXBpZGl0eSB0aGF0IGlzIFdpbmRvd3MgMTAncyBoYW5kbGluZyBvZiBw
YXJ0aXRpb25lZCB1c2IgZHJpdmVzLiBBcyBzZWVtcyBhYnVuZGFudGx5IGRvY3VtZW50ZWQs
IHdpbmRvd3MgY2hhbmdlZCBpdHMgYmVoYXZpb3VyIHNvbWV0aW1lIGxhc3QgeWVhciBhbmQg
bm93IGJsYXRhbnRseSBpZ25vcmVzIHRoZSBoaWRkZW4gZmxhZywgZGlzcGxheWluZyBwYXJ0
aXRpb25zIHJlZ2FyZGxlc3Mgb2YgdHlwZSBhbmQgcHJvbWluZW50bHkgb2ZmZXJpbmcgdG8g
Zm9ybWF0IG5vbi13aW5kb3dzIGZpbGVzeXN0ZW1zLiBJIHdhcyBzb21ld2hhdCBzaG9ja2Vk
IGF0IHRoaXMgcmlkaWN1bG91cyBkZW1lYW5vdXIuLiBBZnRlciBhbiBob3VyIG9mIGludmVz
dGlnYXRpbmcgdGhpcyBJIGZvdW5kIHRoZSB2ZXJ5IHNvbGUgd29ya2Fyb3VuZCB3YXMgdG8g
c2V0IHRoZSBwYXJ0aXRpb24gdHlwZSB0byAwIC0gZW1wdHkvbm9uZS4gVGhpcyB3YXMgdGhl
IG9ubHkgd2F5IHRvIHdpbmRvd3Mgbm90IHNob3cgYW5kIG9mZmVyIHRvIGZvcm1hdCBwYXJ0
aXRpb25zIGJleW9uZCB0aGUgZXhjaGFuZ2UgRkFUIHBhcnRpdGlvbi4gUmVqb2ljaW5nLCBv
biByZXN0YXJ0IEkgZm91bmQgb3V0IHRoYXQgZ3J1YiB3b3VsZCBub3QgcHJvY2VlZCBib290
aW5nIGZyb20gYSBwYXJ0aXRpb24gb2YgdHlwZSAiZW1wdHkiLiBOb3cgc2VtYW50aWNhbGx5
LCB0aGF0IGlzIHRvdGFsbHkgY29ycmVjdC4gSG93ZXZlciwgaW4gb3JkZXIgdG8gcHJvdmlk
ZSB1cyB3aXRoIGEgY29waW5nIG1lY2hhbmlzbSBmb3Igc3VjaCBsaXZlIGxpbnV4IHVzZSBz
Y2VuYXJpb3MsIEkgcHJvcG9zZSB0byBhZGQgYSBmbGFnIHRoYXQgb3ZlcnJpZGVzIHRoaXMg
Y29kZToNCldoeSB3b3VsZG4ndCB0aGUgZm9sbG93aW5nIHdvcms/DQoNClBhcnRpdGlvbiAx
OiB0eXBlOiBGQVQzMglMaW51eCBtb3VudCBwb2ludDoJL2Jvb3QNClBhcnRpdGlvbiAyOiB0
eXBlOiAwCQlMaW51eCBtb3VudCBwb2ludDoJLw0KDQpUaGUga2VybmVsIGltYWdlLCBpbml0
cmFtZnMsIGFuZCBhbGwgdGhlIGZpbGVzIEdSVUIgbmVlZHMgdG8gYm9vdCBhcmUgDQpwbGFj
ZWQgaW4gcGFydGl0aW9uIDEsIHRoZSByZXN0IG9mIExpbnV4IGluIHBhcnRpdGlvbiAyLiAg
QXQgdGhhdCBwb2ludCANCnlvdSB3b24ndCBiZSByZWx5aW5nIG9uIEdSVUIgdG8gbW91bnQg
cGFydGl0aW9uIDIgYXMgeW91ciBpbml0cmFtZnMgDQp3b3VsZCBiZSBoYW5kbGluZyBpdC4N
Cg0KUmVnYXJkcywNCk5pY2hvbGFzIFZpbnNvbg0KDQo+PiAgICBzdGF0aWMgaW5saW5lIGlu
dA0KPj4gICAgZ3J1Yl9tc2Rvc19wYXJ0aXRpb25faXNfZW1wdHkgKGludCB0eXBlKQ0KPj4g
ICAgew0KPj4gICAgICByZXR1cm4gKHR5cGUgPT0gR1JVQl9QQ19QQVJUSVRJT05fVFlQRV9O
T05FKTsNCj4+ICAgIH0NCj4gdG8gYWxsb3cgYm9vdGluZyBmcm9tIHBhcnRpdGlvbnMgb2Yg
dHlwZSAwIGVtcHR5L25vbmUuDQo+IFRoaXMgc2hvdWxkIGNhdXNlIGxlc3MgY29uZnVzaW9u
IHRvIHRoZSBodW5kcmVkcyBvZiB5b3VuZyBzdHVkZW50cyBhdG0gd29uZGVyaW5nIGFib3V0
ICJ3aGF0IHRoZSBoZWxsIGlzIGZvcm1hdHRpbmciIC4uDQo+IA0KPiBCZXN0IFJlZ2FyZHMs
DQo+ICNtYXJjZWwNCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18NCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QNCj4gR3J1Yi1kZXZlbEBnbnUu
b3JnDQo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwNCj4gDQo=

