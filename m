Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12BE1EEAA6E
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 20:08:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgsdH-0001BA-Sy; Thu, 14 Sep 2023 16:08:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qgsdG-00016z-1v
 for grub-devel@gnu.org; Thu, 14 Sep 2023 16:08:10 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qgsdD-00033o-Nr
 for grub-devel@gnu.org; Thu, 14 Sep 2023 16:08:09 -0400
Received: by mail-vs1-xe31.google.com with SMTP id
 ada2fe7eead31-4510101ade7so577748137.2
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 13:08:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1694722086;
 x=1695326886; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=eCn1NLi0mJt+A66sQKTEtwdE6UTn25Zk7435WxX53M8=;
 b=YBfrw86hEfBoHXXpw+e5k59P3eIy4XZAT6GGwCJFUGSpEdLOfW1neon2uypX4LQ+Nr
 PaaFYf6d1xsLv8nzKN5TsHFqoMTD25C7wsmIyQ1elwEb7Yk83polP7pZn5EwT2KSbldU
 ZTyFxXV82VWNapN8O1PDm41V1SU9Ul/DWNUY81gTPW7FqfPOZq/uqDrwKY1GQbhRzmIu
 rrAtqoGTrYUN/2knBraPFBLXF5mOX9+AGWODEf0Js4vIhX0nMoUdbXljdHHSvQCrCGbv
 rbdmwD2ihIiUXg1wJlcc/Sa6JG9Ouerboy0jZPl3Bs+OWUWWzG9pIc9zJAcXUG9bas+t
 60Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694722086; x=1695326886;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=eCn1NLi0mJt+A66sQKTEtwdE6UTn25Zk7435WxX53M8=;
 b=au4+/DMkSLFNdrf6fMkfxkNpS8vQm/gr+Ixt1beJVh8XKYYjMg7glD5PV0Evyy++fL
 DXLxRjiP3N27aLvCwpyFTEcxOnZxGkEdwNsxol+bEk/PkpBck2EodwQcbGJQd34zKFZt
 +M0wMUqb3fSCTW/nr30RCG+yHGBVwC0zPzY3wz7iskEBWlbPmQn720rT0cqXutpFUG0/
 EHxGay7K4CSjpQHNMiod+ZvRI7WgcQg28fZw0/JDQ3pTxcPz0VIwqk5ihkKGibL8bkLi
 iszaLIb1v2Cd6OZA38PS+wZI3iPPgbBOJ43i5hCnLD9Q8+XkNyk8MRUkfaFOKGy1/nby
 pXiw==
X-Gm-Message-State: AOJu0YycULZX0+jprJaRYYtbRxCwVr2Tp522nylE8CQDZJ8W/aeh8BK1
 ghYtqox5C9tnre0S35vw6mIykC7Z4IpJ9jqixo4=
X-Google-Smtp-Source: AGHT+IHvslZRwhs4no+zqD82uRXC5nzIaOglLzd2ZDAPSPWYPwL8vg+b8k3jkXMci5HuSqtjjF/T0g==
X-Received: by 2002:a67:e35a:0:b0:44d:482a:5444 with SMTP id
 s26-20020a67e35a000000b0044d482a5444mr7197671vsm.21.1694722086402; 
 Thu, 14 Sep 2023 13:08:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 v24-20020a67c898000000b0044d58c14d35sm358067vsk.14.2023.09.14.13.08.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Sep 2023 13:08:06 -0700 (PDT)
Date: Thu, 14 Sep 2023 15:08:00 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/4] More ls improvements
Message-ID: <20230914150800.2d183b58@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JN-PTdtjYpFWQGvgcpykDEzSQTP2rO==xChq2gXzJQ8fQ@mail.gmail.com>
References: <cover.1692039025.git.development@efficientek.com>
 <CAEaD8JN-PTdtjYpFWQGvgcpykDEzSQTP2rO==xChq2gXzJQ8fQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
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

T24gVGh1LCAxNCBTZXAgMjAyMyAxNzozNzoxMCArMDIwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IExlIGx1bi4gMTQgYW/Du3Qg
MjAyMywgMjA6NTgsIEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+
IGEKPiDDqWNyaXQgOgo+IAo+ID4gQ3VycmVudGx5IHdoZW4gZ2l2ZW4gYSBwYXRoIHRvIGEgZmls
ZSwgbHMgd2lsbCBvcGVuIHRoZSBmaWxlIHRvIGRldGVybWluZQo+ID4gaWYgaXRzIGlzIHZhbGlk
IGFuZCB0aGVuIHJ1biB0aGUgYXBwcm9wcmlhdGUgcHJpbnQgZnVuY3Rpb24sIGluIGNvbnRyYXN0
IHRvCj4gPiBkaXJlY3RvcnkgYXJndW1lbnRzIHRoYXQgdXNlIHRoZSBkaXJlY3RvcnkgaXRlcmF0
b3IgYW5kIGNhbGxiYWNrIG9uIGVhY2gKPiA+IGZpbGUuIE9uZSBpc3N1ZSB3aXRoIHRoaXMgaXMg
dGhhdCBvcGVuaW5nIGEgZmlsZSBkb2VzIG5vdCBhbGxvdyBhY2Nlc3MgdG8KPiA+IGl0cyBtb2Rp
ZmljYXRpb24gdGltZSBpbmZvcm1hdGlvbiwgd2hlcmVhcyB0aGUgaW5mbyBvYmplY3QgZnJvbSB0
aGUKPiA+IGNhbGxiYWNrCj4gPiBjYWxsZWQgYnkgdGhlIGRpcmVjdG9yeSBpdGVyYXRvciBkb2Vz
IGFuZCB0aGUgbG9uZ2xpc3QgcHJpbnQgZnVuY3Rpb24gd2lsbAo+ID4gcHJpbnQgdGhlIG1vZGlm
aWNhdGlvbiB0aW1lIGlmIHByZXNlbnQuIFRoZSByZXN1bHQgaXMgdGhhdCB3aGVuIGxvbmdsaXN0
aW5nCj4gPiBscyBhcmd1bWVudHMsIGRpcmVjdG9yeSBhcmd1bWVudHMgc2hvdyBtb2RpdGljYXRp
b24gdGltZXMgYnV0IGZpbGUKPiA+IGFyZ3VtZW50cwo+ID4gZG8gbm90LiBQYXRjaCAyIHJlY3Rp
ZmllcyB0aGlzIGFuIGluIHRoZSBwcm9jZXNzIHNpbXBsaWZpZXMgdGhlIGNvZGUgcGF0aAo+ID4g
YnkgdXNpbmcgdGhlIGRpcmVjdG9yeSBpdGVyYXRvciBmb3IgZmlsZSBhcmd1bWVudHMgYXMgd2Vs
bC4KPiA+Cj4gPiBUaGUgaW1wbGVtZW50YXRpb24gb2YgcGF0Y2ggMiBleHBvc2VkIGEgYnVnIGlu
IGdydWJfZGlza19yZWFkKCkgd2hpY2ggaXMKPiA+IGZpeGVkIGluIHBhdGNoIDEuCj4gPgo+ID4g
UGF0Y2hlcyAzIGFuZCA0IGFpbSB0byBtYWtlIHRoZSBvdXRwdXQgb2YgR1JVQidzIGxzIGxvb2sg
bW9yZSBsaWtlIEdOVSdzCj4gPiBscyBvdXRwdXQuIEFuZCBwYXRjaCA0IGFsc28gZml4ZXMgYW4g
aXNzdWUgd2hlcmUgdGhlcmUgYXJlIGJsYW5rIGxpbmVzCj4gPiBiZXR3ZWVuIGNvbnNlY3V0aXZl
IGZpbGUgYXJndW1lbnRzLgo+ID4KPiA+IEdsZW5uCj4gPgo+ID4gR2xlbm4gV2FzaGJ1cm4gKDQp
Ogo+ID4gICBkaXNrOiBSZXNldCBncnViX2Vycm5vIHVwb24gZW50ZXJpbmcgZ3J1Yl9kaXNrX3Jl
YWQoKQo+ID4KPiBXaGVyZSBkb2VzIHRoZSBlcnJvciBjb21lIGZyb20/IFdlIGdlbmVyYWxseSBw
cmVmZXIgdG8gaGF2ZQo+IGdydWJfcHJpbnRfZXJyb3IoKSAoYmV0dGVyKSBvciByZXNldHRpbmcg
Z3JpYl9lcnJubyBhZnRlciB0aGUgZXJyb3IgaXMKPiBwcm9kdWNlZCByYXRoZXIgdGhhbiBibGFu
a2V0bHkgcmVzZXQgZ3J1Yl9lcnJubyBhdCB0aGUgYmVnaW5uaW5nCgpUYWtlIGEgbG9vayBhdCBw
YXRjaCAyLCB5b3UnbGwgc2VlIHRoYXQgdGhlIGNoYW5nZXMgYWRkIGFub3RoZXIKKGZzLT5mc19k
aXIpKC4uLikuIFRoaXMgYWRkZWQgbGluZSBpcyBpbiBhbiAiaWYiIGJsb2NrIHRoYXQgaXMgb25s
eQplbnRlcmVkIHdoZW4gZ3J1Yl9lcnJubyBpcyBub3QgR1JVQl9FUlJfU1VDQ0VTUy4gU28gdW5k
ZXIgbm9ybWFsIGFuZApleHBlY3RlZCBjb25kaXRpb25zLCBncnViX2Vycm5vIHdpbGwgYmUgc2V0
ICh3aGVuIHRoZXJlIGFyZQpub24tZGlyZWN0b3J5IGFyZ3VtZW50cykuIFRoaXMgZXJyb3IgaXMg
bW9yZSBvZiBhIGZsYWcgdGhhbiBhIHJlYWwKZXJyb3IgdGhhdCBzaG91bGQgYmUgc2hvd24gdGhl
IHVzZXIuCgpUaGUgcHJlZmVycmVkIHVzYWdlIHBvbGljeSBvZiBncnViX2Vycm5vIHRoYXQgeW91
IHN1Z2dlc3QgaXMgYWxpZ25lZAp3aXRoICJtYW4gZXJybm8iLiBTbyBpdCBoYXMgdGhhdCBnb2lu
ZyBmb3IgaXQuIEkgZG9uJ3QgcGFydGljdWxhcmx5Cmxpa2UgaXQgYmVjYXVzZSwgZm9yIG9uZSwg
SSd2ZSBzZWVuIG9kZCByZWFkIGZhaWx1cmVzIGluIHRoZSBwYXN0IHRoYXQKSSBzdXNwZWN0IGFy
ZSBkdWUgdG8gcmVhZCByZXR1cm5pbmcgd2l0aCBhbiBlcnJvciwgd2hlbiBpdCBhY3R1YWxseQpz
dWNjZWVkLiBTbyBpdCBjYW4gZ2l2ZSBmYWxzZSBwb3NpdGl2ZXMgdGhhdCBkb2Vzbid0IG1ha2Ug
c2Vuc2UgYW5kIGFyZQpoYXJkIHRvIHRyYWNrIGRvd24uIEkgc2VlIGEgZmV3IG9wdGlvbnMgaGVy
ZToKCjEuIEhhdmUgcmVhZCgpIHJldHVybiBlcnIsIGluc3RlYWQgb2YgZ3J1Yl9lcnJubywgYnV0
IHRoYXQgaGFzIGEgY291cGxlCnByb2JsZW1zLiBGaXJzdCwgaXQgcHJvYmFibHkgd2lsbCB0aGVu
IGlnbm9yZSBlcnJvciBmcm9tIHRoZSBjYWNoZQpjb2RlLiBBbmQgc2Vjb25kLCBJJ3ZlIG5vdCBj
aGVja2VkIGZvciB1c2FnZXMgb2YgcmVhZCgpIHdoZXJlCmdydWJfZXJybm8gaXMgY2hlY2tlZCBp
bnN0ZWFkIG9mIHRoZSByZXR1cm4gdmFsdWUgZm9yIGVycm9yLCBidXQgdGhvc2UKbWlnaHQgZXhp
c3QgYXMgd2VsbC4KCjIuIFNldCBncnViX2Vycm5vIGJlZm9yZSBldmVyeSBjYWxsIHRvIHJlYWQo
KS4gQnV0IHRoZW4gdGhhdCdzIG5vdApyZWFsbHkgZGlmZmVyZW50IHRoYXQgZG9pbmcgdGhhdCBh
dCB0aGUgc3RhcnQgb2YgdGhlIGZ1bmN0aW9uLgoKMy4gQSBjb21wcm9taXNlIG9wdGlvbiBjb3Vs
ZCBiZSB0byBvdXRwdXQgdG8gdGhlIGRlYnVnIGxvZyBhIG1lc3NhZ2UKc2F5aW5nIHRoYXQgcmVh
ZCB3YXMgY2FsbGVkIHdpdGggZ3J1Yl9lcnJubyBzZXQuIEJ1dCB0aGF0IGNhbiBlYXNpbHkgYmUK
b3ZlcmZsb3dlZCwgc28gaXQgbWlnaHQgbm90IGJlIG5vdGljZWQuIEFuZCBldmVuIGlmIGl0IGlz
IHNlZW4sIHdoYXQgeW91CnJlYWxseSBjYXJlIGFib3V0IGlzIHRoZSBjYWxsZXIsIGJ1dCBpcyB0
aGVyZSBhIGdvb2Qgd2F5IHRvIGdldCB0aGF0CndpdGhvdXQgaGF2aW5nIGEgZGVidWdnZXIgYWxy
ZWFkeSBhdHRhY2hlZD8gV2hlbiB0aGUgYmFja3RyYWNlCmZ1bmN0aW9uYWxpdHkgd29ya3MgYWdh
aW4gKHBlcmhhcHMgc29vbiksIHRoYXQgY291bGQgYmUgdXNlZCwgYnV0IG9ubHkKb24geDg2LgoK
NC4gSW4gdGhpcyBzcGVjaWZpYyBpbnN0YW5jZSBzZXQgZ3J1Yl9lcnJubyBiZWZvcmUgY2FsbGlu
ZyBmcy0+ZnNfZGlyLApidXQgdGhlbiB3ZSBzdGlsbCBoYXZlIHRoZSBwb3RlbnRpYWwgZm9yIHRo
aXMgaXNzdWUgdG8gZXhpc3QgZWxzZXdoZXJlLgpJIGJlbGlldmUgSSBzYXcgdGhpcyBoYXBwZW5p
bmcgb24gcHBjIHdoZW4gcnVubmluZyBvbmUgb2YgdGhlIHRlc3RzIChJCnRoaW5rIHRoZSBmdW5j
dGlvbmFsIHRlc3QpLiBCdXQgY291bGRuJ3QgZ2V0IHRvIHRoZSBib3R0b20gb2YgaXQgYW5kIG5v
dwpJIGNhbid0IHJlcHJvZHVjZSBpdCAoaWUgaXQgcHJvYmFibHkgZ290IGhpZGRlbiByYXRoZXIg
dGhhbiBmaXhlZCkuCgpJZiB0aGUgY29uY2VybiBpcyBicmVha2luZyB0aGluZ3MgdGhhdCBjdXJy
ZW50bHkgd29yaywgd2UgY291bGQgb3B0IGZvcgpvcHRpb24gKDQpIHdpdGggYW4gZXllIHRvIHVz
aW5nIG9wdGlvbiAoMSkgYWZ0ZXIgdGhlIHJlbGVhc2UsIGdpdmluZwptb3JlIGZvY3VzZWQgdGVz
dGluZy4gRldJVywgSSByYW4gdGhlIHRlc3RzIGZvciBuZWFybHkgYWxsIHN1cHBvcnRlZAphcmNo
aXRlY3R1cmVzIChub3RhYmx5IG5vdCBNSVAsIExvb25nc29uLCBvciBJQTY0KSBhbmQgbm8gdGVz
dHMgZmFpbHMKYmVjYXVzZSBvZiB0aGlzIGNoYW5nZS4gQWxzbywgSSd2ZSBiZWVuIHVzaW5nIHRo
aXMgb24geDg2IGFuZCBzZWVuIG5vCmlzc3VlcyBiZWNhdXNlIG9mIGl0LgoKR2xlbm4KCj4gPiAg
IGNvbW1hbmRzL2xzOiBBbGxvdyBwcmludGluZyBtdGltZSBmb3IgZmlsZSBhcmd1bWVudHMKPiA+
ICAgY29tbWFuZHMvbHM6IEFkZCBkaXJlY3RvcnkgaGVhZGVyIGZvciBkaXIgYXJncyBhbmQgcHJp
bnQgZnVsbCBwYXRocwo+ID4gICAgIGZvciBmaWxlIGFyZ3MKPiA+ICAgY29tbWFuZHMvbHM6IFBy
b3BlciBsaW5lIGJyZWFrcyBiZXR3ZWVuIGFyZ3VtZW50cwo+ID4KPiA+ICBncnViLWNvcmUvY29t
bWFuZHMvbHMuYyB8IDExNyArKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0t
Cj4gPiAgZ3J1Yi1jb3JlL2tlcm4vZGlzay5jICAgfCAgIDIgKwo+ID4gIDIgZmlsZXMgY2hhbmdl
ZCwgNzEgaW5zZXJ0aW9ucygrKSwgNDggZGVsZXRpb25zKC0pCj4gPgo+ID4gLS0KPiA+IDIuMzQu
MQo+ID4KPiA+Cj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+IEdydWItZGV2ZWxAZ251Lm9yZwo+
ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+ID4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
