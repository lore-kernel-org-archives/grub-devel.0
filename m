Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C867ECDE032
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 19:20:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stu1b-00055d-L5; Thu, 26 Sep 2024 15:19:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1stu1Z-000559-BL
 for grub-devel@gnu.org; Thu, 26 Sep 2024 15:19:37 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1stu1W-0003qg-Me
 for grub-devel@gnu.org; Thu, 26 Sep 2024 15:19:37 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6cb2a6d3144so7061906d6.2
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 12:19:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727378373;
 x=1727983173; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=gw5+Bn5Q9OPOi3YvvoqL67bVpHlKGpojjt3pq5hOiTI=;
 b=CJ/dzFHJq6TCU8hYYMiBDwuDHJykmPXnv/Fe9X/5eYZAYAnwmVxUWKVwiGysOx6Bmq
 c2v95I9sNEJEjuZj5+i+lim4NhIQwuZ47jhhBHwWfQ5gXbYaJxQGliE1JPT6yVjhX5OL
 pS43bYcwevlwzHbqrUEuV1hS05NvwxNyTvKcxZZUaSAJAMf+1KFxMPnh2vIJS3eG6PIw
 bhNtitipyRzvSkSkzXL/76Gy7lVNUk6EXL7VklRKm1znG/pEWH5cuqn4RxhMI+I/wR1s
 iq0UdD5hTiQe3mdqZAfsgUL+6eXOvcj9DW8Mirokuraln61ngbHP/J7rsnuyYgAfWDR3
 Br6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727378373; x=1727983173;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=gw5+Bn5Q9OPOi3YvvoqL67bVpHlKGpojjt3pq5hOiTI=;
 b=RbvXjfRXjurxP2VuM3QQxNNDPfTMhg7llk7YlpQAAbgwm9OCEgwQCUPebP46rRaVpw
 wxuWK5hQ1EjHXzIvofz/Dn6l4AP+WH9tXr1G9KmBOYGmzWcNVgFuzVKjFvusHXSs169t
 fN04mGI7ECziP3AhqSWNYdIEbMhttOraouXBEw6sChgCjxb81xqu4mOBuEF7pVqppyFW
 UsfI8Y7PgEY4RgO1dZmRpIah9iK90i3YS7fQhhpVtoqqWHKIIR+/w+2PR2V2L34LuxS1
 rdQhuEDrauDjf/N9/wP6Gyj3mynQWM13x33WMN+uc3tw2lXWtE8fFWjbB0m90W/C3DYW
 r3ew==
X-Gm-Message-State: AOJu0Ywn9t1Xa8+Zm4bRcKz68izYQyoTZbdSQEbbpOncb9TL+9aQo7jR
 3udyYjAhfbTiTGpiCpYC0axPz3ErZIK35NQivHPQX+tcLNGlDffqaC9G8PyrQw==
X-Google-Smtp-Source: AGHT+IHOCPW6oC0lPnKxG+yVgIqQK6FO+7wPibdsDuF2m67cnYg6Si3JCM6C9KIPQvEwBidVCRFyxg==
X-Received: by 2002:a05:6214:5d8d:b0:6c1:6e3a:6d17 with SMTP id
 6a1803df08f44-6cb3b5b906amr11301866d6.6.1727378372918; 
 Thu, 26 Sep 2024 12:19:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6cb3b681ad8sm1980576d6.124.2024.09.26.12.19.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Sep 2024 12:19:32 -0700 (PDT)
Date: Thu, 26 Sep 2024 14:19:26 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
Message-ID: <20240926141926.53dd7ae0@crass-HP-ZBook-15-G2>
In-Reply-To: <14434307537308637808@scdbackup.webframe.org>
References: <cover.1727070469.git.development@efficientek.com>
 <14434307537308637808@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001,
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

T24gTW9uLCAyMyBTZXAgMjAyNCAxNzo1MjowMCArMDIwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IFRoZSBwYXRjaGVzIGFwcGx5IHdpdGhv
dXQgY29tcGxhaW50cyBieSAiZ2l0IGFtIi4KPiAKPiBCdXQgd2hlbiBpIHJ1biAoYWdhaW4gYXMg
c3VwZXJ1c2VyLCBzaHVkZGVyKToKPiAKPiAgIG1ha2UgY2hlY2sgVEVTVFM9Z3J1Yl9jbWRfY3J5
cHRvbW91bnQKPiAKPiBpIHN0aWxsIGdldCBpbiAvdG1wIHRoZSBlbXB0eSBkaXJlY29yaWVzIC90
bXAvMTcqLkxVS1MyXyouCj4gCj4gCj4gTWlub3Igbml0cGljazoKPiA+IFtQQVRDSCAyLzRdIHRl
c3RzOiBDbGVhdXAgdGhlIGNyeXB0c2V0dXAgc2NyaXB0IGluIGdydWJfY21kX2NyeXB0b21vdW50
IHVubGVzcyBkZWJ1ZyBpcyBlbmFibGVkCj4gCj4gVHlwbyBpbiBzdWJqZWN0OiAiQ2xlYXVwIi4K
ClRoYW5rcywgSSdsbCBmaXggdGhhdC4KCj4gCj4gCj4gSSB0aGluayB0aGUgcmVhc29uIGZvciB0
aGUgcmVtYWluaW5nIGVtcHR5IGRpcmVjdG9yaWVzIGlzIHRoYXQgaSBkbyBub3QKPiBmaW5kIGlu
IHRoZSBwYXRjaGVzIGFueSBlcXVpdmFsZW50IG9mIHRoaXMgcHJvcG9zYWwgb2YgbWluZToKPiAK
PiAtLS0gYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgo+ICsrKyBiL3Rlc3RzL2dydWJf
Y21kX2NyeXB0b21vdW50LmluCj4gQEAgLTQ2LDEwICs0OCwyMiBAQCBfdGVzdGNhc2UoKSB7Cj4g
Li4uCj4gPiAgICAgbWtkaXIgLXAgIiRUTVBESVIiCj4gPgo+ID4gICAgIG91dHB1dD1gIiRAIiAy
PiYxYCB8fCByZXM9JD8KPiA+ICsKPiA+ICsgICAgaWYgWyAteiAiJGRlYnVnIiBdOyB0aGVuCj4g
PiArICAgICAgICBpZiAhIHJtZGlyICIkVE1QRElSIiA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiA+
ICsgICAgICAgICAgICBlY2hvCj4gPiArICAgICAgICAgICAgZWNobyAiTm90ZTogVGVtcG9yYXJ5
IGRpcmVjdG9yeSBjYW5ub3QgYmUgcmVtb3ZlZDoiCj4gPiArICAgICAgICAgICAgZWNobyAiICAg
ICAgICAkVE1QRElSIgo+ID4gKyAgICAgICAgICAgIGVjaG8gIiAgICAgIFBsZWFzZSBpbnNwZWN0
IGFuZCByZW1vdmUgbWFudWFsbHkuIgo+ID4gKyAgICAgICAgICAgIGVjaG8KPiA+ICsgICAgICAg
IGZpCj4gPiArICAgIGZpCj4gPiArICAgIHVuc2V0IFRNUERJUgo+ID4gICAgICBUTVBESVI9JF9U
TVBESVIKPiA+Cj4gPiAgICAgaWYgWyAiJHJlcyIgLWVxICIkRVhQRUNURURSRVMiIF07IHRoZW4K
PiAKPiBFc3NlbnRpYWwgd291bGQgYmUgc29tZSAgcm1kaXIgIHRvIHJlbW92ZSB0aGUgZGlyZWN0
b3J5IGNyZWF0ZWQgYnkKPiAgICAgbWtkaXIgLXAgIiRUTVBESVIiCgpZZXMsIEkgZm9yZ290IGFi
b3V0IHRoZSBybWRpci4gSSB3YXNuJ3QgY29udmluY2VkIEkgd2FudGVkIHRoYXQgbWVzc2FnZSwK
YnV0IEknbSB3YXJtaW5nIHVwIHRvIHRoZSBpZGVhLgoKPiAKPiAKPiBJZiBpIGFkZCBhYm92ZSBw
cm9wb3NlZCBjb2RlIHRvIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIHRoZW4gbm8KPiBl
bXB0eSBkaXJlY3RvcmllcyBvZiBmb3JtIC90bXAvMTcqLkxVS1MyXyogcmVtYWluLgo+IFNlZSBi
ZWxvdyBmb3Igbm9uLWVtcHR5IC90bXAvMTcyNzEwNTk0MC5MVUtTMl90ZXN0X3dpdGhfYXJnb24y
X3Bia2RmIC4KPiAKPiBJIG1lYW53aGlsZSBmb3Jnb3Qgd2h5IGkgcHJvcG9zZWQKPiA+ICsgICAg
dW5zZXQgVE1QRElSCj4gYnV0IHRoZXJlIHdhcyBzb21lIHRoZW9yZXRpY2FsIHJlYXNvbiBmb3Ig
dGhpcyAuLi4KCk15IGd1ZXNzIHdhcyB0aGF0IHlvdSB3YW50ZWQgdG8gdW5leHBvcnQgVE1QRElS
LiBJJ20gbm90IGNvbnZpbmNlZCBJCndhbnQgdG8gZG8gdGhhdC4KCj4gCj4gLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LQo+IFBvc3NpYmx5IGFub3RoZXIgcHJvYmxlbSB0byB0YWNrbGU6Cj4gCj4gT25lIG9mIHRoZSBk
ZWJyaXMgZGlyZWN0b3JpZXMgaXMgbm90IGVtcHR5IGFuZCB0aHVzIHdvdWxkIHRyaWdnZXIgdGhl
Cj4gImNhbm5vdCBiZSByZW1vdmVkIiB3YXJuaW5nOgo+ICAgL3RtcC8xNzI3MTA0MjA3LkxVS1My
X3Rlc3Rfd2l0aF9hcmdvbjJfcGJrZGYKPiBjb250YWlucwo+ICAgZ3J1Yi1zaGVsbC1sdWtzLXRl
c3Rlci5QYjZ5cWhnWlNyCj4gCj4gVGhlIG9mZmVuZGVyIGlzIGl0c2VsZiBhIGRpcmVjdG9yeSB3
aXRoIHRoaXMgY29udGVudDoKPiAKPiAgIC1ydy1yLS1yLS0gMSByb290IHJvb3QgMjA5NzE1MjAg
U2VwIDIzIDE3OjEwIGx1a3MuZGlzawo+ICAgLXJ3LXItLXItLSAxIHJvb3Qgcm9vdCAgICAgICAg
OCBTZXAgMjMgMTc6MTAgbHVrcy5rZXkKPiAgIGRyd3hyLXhyLXggMiByb290IHJvb3QgICAgIDQw
OTYgU2VwIDIzIDE3OjEwIG1udAo+ICAgLXJ3LXItLXItLSAxIHJvb3Qgcm9vdCAgICAgMTIwMyBT
ZXAgMjMgMTc6MTAgdGVzdGNhc2UuY2ZnCj4gICAtcnctci0tci0tIDEgcm9vdCByb290ICAgICAg
IDIzIFNlcCAyMyAxNzoxMCB0ZXN0b3V0cHV0Cj4gICAtcnctci0tci0tIDEgcm9vdCByb290ICAg
ICAgMjQzIFNlcCAyMyAxNzoxMCB0ZXN0dmFycwo+IAo+IFN1YmRpcmVjdG9yeSAuL21udCBpcyBl
bXB0eS4KClllcywgdGhlIG1udCBzdWJkaXIgaXMgY3JlYXRlZCBieSBncnViLXNoZWxsLWx1a3Mt
dGVzdGVyIGlzIG5vdCBkZWxldGVkCmJ5IGl0LiBJJ2xsIGFkZCB0aGF0IHRvIHRoZSBuZXh0IHBh
dGNoIHNlcmllcyBpdGVyYXRpb24uCgo+IAo+IEZpbGUKPiAgIGdydWJfY21kX2NyeXB0b21vdW50
LmxvZwo+IGNvbnRhaW5zIGFtb25nIG1hbnkgIlBBU1MiIGxpbmVzOgo+IAo+ICAgTFVLUzIgdGVz
dCB3aXRoIGFyZ29uMiBwYmtkZjogWEZBSUwKClhGQUlMIG1lYW5zICJleHBlY3RlZCBmYWlsIiwg
c28gaXRzIG9rYXkuCgpUaGFua3MgZm9yIGxvb2tpbmcgYXQgdGhpcy4KCkdsZW5uCgo+IAo+IGJ1
dCBub3RoaW5nIG1vcmUgZW5saWdodGVuaW5nLgo+IFRoZSBsYXN0IGxpbmUgc2F5cwo+ICAgUEFT
UyBncnViX2NtZF9jcnlwdG9tb3VudCAoZXhpdCBzdGF0dXM6IDApCj4gCj4gLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0KPiAKPiAKPiBIYXZlIGEgbmljZSBkYXkgOikKPiAKPiBUaG9tYXMKPiAKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
