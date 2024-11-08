Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D991D64079
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 19:21:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9UXC-0007mn-6n; Fri, 08 Nov 2024 14:20:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9UX8-0007lA-6C
 for grub-devel@gnu.org; Fri, 08 Nov 2024 14:20:38 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9UX4-0003NL-NV
 for grub-devel@gnu.org; Fri, 08 Nov 2024 14:20:37 -0500
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-6d396a6f6aaso14281706d6.2
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 11:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1731093633;
 x=1731698433; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1pIeV7u3x8pnXcL3MHDEl0wyZroQKHNhxDO8dwrrR4I=;
 b=vgXIyyg2Zk9Hex3Ok2/L3x/SwtYq10apPlEm7/FLugzTJ2sGDFoOCGU47/9rhzr/7H
 +yQrE1lhBpZUd0ZDWQv1Uh6Qaaxw6HEyrExAHpaP/PJkt17ebSacj/yJqsdQFITIz61l
 264HUe76KEUCtQU2dXWENm/Y19xjmn9JNuO3EiLWKyfPjBLawlByuEJekMwRua0xiJYk
 TUee2JvCtPQauYnK1sk6fiVGbxZF7/is3/sgxaJGof5gWUxzhqyo/xr4BrBvu7/7CWkg
 D2YN70aXvWYzgNCYEdZNx0STR14PA52R4LG16dNry9i5lpoefRyQfbIJN2oW2dDCAKQs
 aHlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731093633; x=1731698433;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1pIeV7u3x8pnXcL3MHDEl0wyZroQKHNhxDO8dwrrR4I=;
 b=RrcrBbPg3LlnLfIl54PKazRF+W8Gur5HKU6n/6x402UZmiZFt8olx62ywWR3q4I6yC
 oUDS7JszfTpx1WqmIWze5q64/e3UKj80C+/ozj9LFcMYpeSGxBB265Mrss35mpOOCT0J
 Suc//zKBUcYYM4zbEA/vW3K1pNBL50S0v/p65HU0Yi51BPr7B/QUBMMbV/8kEeo2I1Yp
 pDoa2LfnEHmca1nlBq43EwY3nDGgN8hYtk6uALLPRRzMa16OmzpMuxcOLZmMhqQbWQ/g
 TJyORVZZThdiTSKDlKJnwAl+l3ACaoJSP+Ay+hSCrSxLcn4kUFxIKYJhVuz5Jiv0avCv
 /vnw==
X-Gm-Message-State: AOJu0YxR/n1fRlCGtCfDXe+uQCYV9Z6MnY6qPtHK5vyRqQ1r38p66tYw
 c7oRMaH5U2Kw+1OT7HvIwIfK4sPCXfdCgOKwaJKBqzNG2UFj784JKqHMG3OdbMF225f+gb911OT
 bFA==
X-Google-Smtp-Source: AGHT+IEs/gBJJEy4ZLZ96d5pWiJDmoq8aIVJ7If5ZLKZi9bVP3F9967G/nzKIhnbd5YHAuooOULN3Q==
X-Received: by 2002:a05:6214:498e:b0:6cb:e7eb:fcf0 with SMTP id
 6a1803df08f44-6d39e1a5315mr53136926d6.33.1731093633038; 
 Fri, 08 Nov 2024 11:20:33 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6d3961f4b51sm22429856d6.40.2024.11.08.11.20.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Nov 2024 11:20:32 -0800 (PST)
Date: Fri, 8 Nov 2024 13:20:25 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 0/3] More ls improvements
Message-ID: <20241108132025.2376dcd4@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1714214367.git.development@efficientek.com>
References: <cover.1714214367.git.development@efficientek.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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

UGluZy4gV29uZGVyaW5nIGlmIHRoaXMgaXMgc3RpbGwgaW4gdGhlIHF1ZXVlIHRvIGJlIGxvb2tl
ZCBhdC4KCkdsZW5uCgpPbiBTYXQsICA4IEp1biAyMDI0IDE2OjU4OjMwIC0wNTAwCkdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgoKPiBDdXJyZW50bHkg
d2hlbiBnaXZlbiBhIHBhdGggdG8gYSBmaWxlLCBscyB3aWxsIG9wZW4gdGhlIGZpbGUgdG8gZGV0
ZXJtaW5lCj4gaWYgaXRzIGlzIHZhbGlkIGFuZCB0aGVuIHJ1biB0aGUgYXBwcm9wcmlhdGUgcHJp
bnQgZnVuY3Rpb24sIGluIGNvbnRyYXN0IHRvCj4gZGlyZWN0b3J5IGFyZ3VtZW50cyB0aGF0IHVz
ZSB0aGUgZGlyZWN0b3J5IGl0ZXJhdG9yIGFuZCBjYWxsYmFjayBvbiBlYWNoCj4gZmlsZS4gT25l
IGlzc3VlIHdpdGggdGhpcyBpcyB0aGF0IG9wZW5pbmcgYSBmaWxlIGRvZXMgbm90IGFsbG93IGFj
Y2VzcyB0bwo+IGl0cyBtb2RpZmljYXRpb24gdGltZSBpbmZvcm1hdGlvbiwgd2hlcmVhcyB0aGUg
aW5mbyBvYmplY3QgZnJvbSB0aGUgY2FsbGJhY2sKPiBjYWxsZWQgYnkgdGhlIGRpcmVjdG9yeSBp
dGVyYXRvciBkb2VzIGFuZCB0aGUgbG9uZ2xpc3QgcHJpbnQgZnVuY3Rpb24gd2lsbAo+IHByaW50
IHRoZSBtb2RpZmljYXRpb24gdGltZSBpZiBwcmVzZW50LiBUaGUgcmVzdWx0IGlzIHRoYXQgd2hl
biBsb25nbGlzdGluZwo+IGxzIGFyZ3VtZW50cywgZGlyZWN0b3J5IGFyZ3VtZW50cyBzaG93IG1v
ZGl0aWNhdGlvbiB0aW1lcyBidXQgZmlsZSBhcmd1bWVudHMKPiBkbyBub3QuIFBhdGNoIDEgcmVj
dGlmaWVzIHRoaXMgYW4gaW4gdGhlIHByb2Nlc3Mgc2ltcGxpZmllcyB0aGUgY29kZSBwYXRoCj4g
YnkgdXNpbmcgdGhlIGRpcmVjdG9yeSBpdGVyYXRvciBmb3IgZmlsZSBhcmd1bWVudHMgYXMgd2Vs
bC4KPiAKPiBQYXRjaGVzIDIgYW5kIDMgYWltIHRvIG1ha2UgdGhlIG91dHB1dCBvZiBHUlVCJ3Mg
bHMgbG9vayBtb3JlIGxpa2UgR05VJ3MKPiBscyBvdXRwdXQuIEFuZCBwYXRjaCAzIGFsc28gZml4
ZXMgYW4gaXNzdWUgd2hlcmUgdGhlcmUgYXJlIGJsYW5rIGxpbmVzCj4gYmV0d2VlbiBjb25zZWN1
dGl2ZSBmaWxlIGFyZ3VtZW50cy4KPiAKPiB2MjoKPiAgKiBSZW1vdmUgZmlyc3QgcGF0Y2ggb2Yg
djEKPiAgKiBSZXNldCBncnViX2Vycm5vIGluIGdydWJfbHNfbGlzdF9maWxlcyBpbnN0ZWFkCj4g
Cj4gR2xlbm4gV2FzaGJ1cm4gKDMpOgo+ICAgY29tbWFuZHMvbHM6IEFsbG93IHByaW50aW5nIG10
aW1lIGZvciBmaWxlIGFyZ3VtZW50cwo+ICAgY29tbWFuZHMvbHM6IEFkZCBkaXJlY3RvcnkgaGVh
ZGVyIGZvciBkaXIgYXJncyBhbmQgcHJpbnQgZnVsbCBwYXRocwo+ICAgICBmb3IgZmlsZSBhcmdz
Cj4gICBjb21tYW5kcy9sczogUHJvcGVyIGxpbmUgYnJlYWtzIGJldHdlZW4gYXJndW1lbnRzCj4g
Cj4gIGdydWItY29yZS9jb21tYW5kcy9scy5jIHwgMTIzICsrKysrKysrKysrKysrKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDc1IGluc2VydGlvbnMoKyksIDQ4
IGRlbGV0aW9ucygtKQo+IAo+IFJhbmdlLWRpZmYgYWdhaW5zdCB2MToKPiAxOiAgYzkwNjZhMzE0
ODBjIDwgLTogIC0tLS0tLS0tLS0tLSBkaXNrOiBSZXNldCBncnViX2Vycm5vIHVwb24gZW50ZXJp
bmcgZ3J1Yl9kaXNrX3JlYWQoKQo+IDI6ICA4OTQ3ZjUyNTc5NjIgISAxOiAgMTg3YTE3M2Q2ZThh
IGNvbW1hbmRzL2xzOiBBbGxvdyBwcmludGluZyBtdGltZSBmb3IgZmlsZSBhcmd1bWVudHMKPiAg
ICAgQEAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmM6IGdydWJfbHNfbGlzdF9maWxlcyAoY2hhciAq
ZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWwKPiAgICAgICAgICAgICBpZiAoZ3J1Yl9lcnJu
byA9PSBHUlVCX0VSUl9CQURfRklMRV9UWVBFCj4gICAgICAgCSAgJiYgcGF0aFtncnViX3N0cmxl
biAocGF0aCkgLSAxXSAhPSAnLycpCj4gICAgICAgCXsKPiAgICAgLSAJICAvKiBQQVRIIG1pZ2h0
IGJlIGEgcmVndWxhciBmaWxlLiAgKi8KPiAgICAgKy0JICAvKiBQQVRIIG1pZ2h0IGJlIGEgcmVn
dWxhciBmaWxlLiAgKi8KPiAgICAgIC0JICBjaGFyICpwOwo+ICAgICAgLQkgIGdydWJfZmlsZV90
IGZpbGU7Cj4gICAgICAtCSAgc3RydWN0IGdydWJfZGlyaG9va19pbmZvIGluZm87Cj4gICAgIEBA
IGdydWItY29yZS9jb21tYW5kcy9scy5jOiBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5h
bWUsIGludCBsb25nbGlzdCwgaW50IGFsCj4gICAgICAtCSAgICBnb3RvIGZhaWw7Cj4gICAgICAt
Cj4gICAgICAtCSAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKPiAgICAgLS0KPiAgICAgKysJICAv
Kgo+ICAgICArKwkgICAqIFJlc2V0IGVycm5vIGFzIGl0IGlzIGN1cnJlbnRseSBzZXQsIGJ1dCB3
aWxsIGNhdXNlIHN1YnNlcXVlbnQgY29kZQo+ICAgICArKwkgICAqIHRvIHRoaW5rIHRoZXJlIGlz
IGFuIGVycm9yLgo+ICAgICArKwkgICAqLwo+ICAgICArKwkgIGdydWJfZXJybm8gPSBHUlVCX0VS
Ul9OT05FOwo+ICAgICArIAo+ICAgICAgLQkgIHAgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcv
JykgKyAxOwo+ICAgICAgLQkgIGN0eC5kaXJuYW1lID0gZ3J1Yl9zdHJuZHVwIChkaXJuYW1lLCBw
IC0gZGlybmFtZSk7Cj4gICAgICsrCSAgLyogUEFUSCBtaWdodCBiZSBhIHJlZ3VsYXIgZmlsZS4g
ICovCj4gICAgICArCSAgY3R4LmZpbGVuYW1lID0gZ3J1Yl9zdHJyY2hyIChkaXJuYW1lLCAnLycp
ICsgMTsKPiAgICAgICsJICBjdHguZGlybmFtZSA9IGdydWJfc3RybmR1cCAoZGlybmFtZSwgY3R4
LmZpbGVuYW1lIC0gZGlybmFtZSk7Cj4gICAgICAgCSAgaWYgKGN0eC5kaXJuYW1lID09IE5VTEwp
Cj4gMzogIGNlNjU1MTY1ZjUwOCAhIDI6ICBjZDAyYTFmYTQ1MTIgY29tbWFuZHMvbHM6IEFkZCBk
aXJlY3RvcnkgaGVhZGVyIGZvciBkaXIgYXJncyBhbmQgcHJpbnQgZnVsbCBwYXRocyBmb3IgZmls
ZSBhcmdzCj4gICAgIEBAIGdydWItY29yZS9jb21tYW5kcy9scy5jOiBncnViX2xzX2xpc3RfZmls
ZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsCj4gICAgICAgCj4gICAgICAg
ICAgICAgKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGVzLCAmY3R4KTsKPiAgICAg
IEBAIGdydWItY29yZS9jb21tYW5kcy9scy5jOiBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRp
cm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQo+ICAgICAtIAkgICYmIHBh
dGhbZ3J1Yl9zdHJsZW4gKHBhdGgpIC0gMV0gIT0gJy8nKQo+ICAgICAtIAl7Cj4gICAgICsgCSAg
Z3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7Cj4gICAgICsgCj4gICAgICAgCSAgLyogUEFUSCBt
aWdodCBiZSBhIHJlZ3VsYXIgZmlsZS4gICovCj4gICAgICArCSAgY3R4LnByaW50X2RpcmhkciA9
IDA7Cj4gICAgICAgCSAgY3R4LmZpbGVuYW1lID0gZ3J1Yl9zdHJyY2hyIChkaXJuYW1lLCAnLycp
ICsgMTsKPiA0OiAgMWExNDIyMDgyNWMyID0gMzogIDY5ODgzMjE0NDdiZSBjb21tYW5kcy9sczog
UHJvcGVyIGxpbmUgYnJlYWtzIGJldHdlZW4gYXJndW1lbnRzCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
