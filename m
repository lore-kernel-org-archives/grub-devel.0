Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48E99C3DA49
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jul 2024 03:41:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sTvXW-0005Nw-El; Tue, 16 Jul 2024 23:41:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTvXQ-0005Lt-Fw
 for grub-devel@gnu.org; Tue, 16 Jul 2024 23:41:08 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTvXL-00035Q-FE
 for grub-devel@gnu.org; Tue, 16 Jul 2024 23:41:08 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3683329f787so49360f8f.1
 for <grub-devel@gnu.org>; Tue, 16 Jul 2024 20:41:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1721187661; x=1721792461; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=WdN2xO7ybCyGBzIthxc5PRhSwgPSHx2xTQMXkcWS9Hc=;
 b=JWVUKPQzhz/PNJI4wPKUrLn5Qq0b9J4gYTjVJb57uOhmBDG4Ygg+5Q9wuBI/dHZ/6V
 hVy7IpBPNB412BF0C3xV42WSPz/g7AD7gXbt5H/sMVBI0qR0HmRIiQWBX4A2vo5Dl6My
 bjZgesaTq3AoZOzd0f689/jvvNuUrjx4waYDKhdRFVZKRzICqUEdIA7yUVqOwC3aKKS8
 /0kBqbBoK2lZOb3tCFVkL4EAKhIcUEOfAeMK4Sb0qUjv3pUNcMZ9mx/5L8KWlGuPP4GU
 PpZDt0OM9lWJEDQmW+zm/Q272F+5QgvQ+hcxug6P2V8nbbdlnZ+d5puo8HbMjEpMgvNB
 rycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721187661; x=1721792461;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WdN2xO7ybCyGBzIthxc5PRhSwgPSHx2xTQMXkcWS9Hc=;
 b=DGlXiYrupks9vel2dUxW6ZuVbY/3OZ8gdQVSikNV3foNZ5W2gVDlJN5DV52yI5vVwI
 JSd4m3KVrlExzFUMGSiWhYXudthkixH5Si/afYK3mPS4sqmCwFnJGVCK0h5P1AHzUgDA
 Uhx04x6ViNqZQfJd6NW540WKt1PjeOYD4XtRslVMmEHxqzEK3QfqmOC+ltETQUWUgPfk
 hVoBw/ujQGp9CCNhFVDtmOL1/4XQFDiYNQMHJ+9ZxymRgDRE8xveALBl6pIXVZj75jnw
 3vNAu5xlTA4XxexYVU+fzF842Jg0U4qNPt9BIGkiZM/6VZMm+CiQFFfHDNu8Z+hoDERb
 XZ9g==
X-Gm-Message-State: AOJu0YxT8qke9qwRoFvl1C/l279+Fr1enoNBAh8WfGmWXc+Q0ILLWWZO
 ep5GfaoAsje+ysqCfvcQKcSFOh56VCadKfygp7J39M7BB/JLfv37Smi8kMsmWsM=
X-Google-Smtp-Source: AGHT+IGLNK4MC+ooJIV2yuWS70i6zEOjdQWh9WaI5kbLGDKkgLdozglaOb73HEK7qW2asGFrxBD08w==
X-Received: by 2002:adf:f749:0:b0:367:8a20:b1be with SMTP id
 ffacd0b85a97d-368316567c1mr268825f8f.35.1721187660902; 
 Tue, 16 Jul 2024 20:41:00 -0700 (PDT)
Received: from localhost (36-229-168-76.dynamic-ip.hinet.net. [36.229.168.76])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fc0bc46bfasm66102375ad.245.2024.07.16.20.40.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jul 2024 20:41:00 -0700 (PDT)
Date: Wed, 17 Jul 2024 11:40:57 +0800
To: Oliver Steffen <osteffen@redhat.com>
Subject: Re: [PATCH] bli: Fix crash in get_part_uuid
Message-ID: <f7r6ilqyknaunpv77thmuvfdbkkuhxvirkmdamzkiqdc2i5suc@ulbhpus324v2>
References: <20240716065500.17142-1-mchang@suse.com>
 <CA+bRGFpqoa0r7vL02YTv0uDC4NjQWy+_Ltk8GdNT7PZ8FqkOTw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFpqoa0r7vL02YTv0uDC4NjQWy+_Ltk8GdNT7PZ8FqkOTw@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::435;
 envelope-from=mchang@suse.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgMTYsIDIwMjQgYXQgMDU6NDU6MTBBTSBHTVQsIE9saXZlciBTdGVmZmVuIHdy
b3RlOgo+IFF1b3RpbmcgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCAoMjAyNC0wNy0xNiAw
ODo1NTowMCkKPiA+IFRoZSBnZXRfcGFydF91dWlkKCkgZnVuY3Rpb24gbWFkZSBhbiBhc3N1bXB0
aW9uIHRoYXQgdGhlIHRhcmdldCBncnViCj4gPiBkZXZpY2UgaXMgYSBwYXJ0aXRpb24gZGV2aWNl
IGFuZCBhY2Nlc3NlZCBkZXZpY2UtPmRpc2stPnBhcnRpdGlvbgo+ID4gd2l0aG91dCBjaGVja2lu
ZyBmb3IgTlVMTC4gVGhlcmUgYXJlIGZvdXIgc2l0dWF0aW9ucyB3aGVyZSB0aGlzCj4gPiBhc3N1
bXB0aW9uIGlzIHByb2JsZW1hdGljOgo+ID4KPiA+IDEuIFRoZSBkZXZpY2UgaXMgYSBuZXQgZGV2
aWNlIGluc3RlYWQgb2YgYSBkaXNrLgo+ID4gMi4gVGhlIGRldmljZSBpcyBhbiBhYnN0cmFjdGlv
biBkZXZpY2UsIGxpa2UgTFZNLCBSQUlELCBvciBDUllQVE8sIHdoaWNoCj4gPiAgICBpcyBtb3N0
bHkgbG9naWNhbCAiZGlzayIgKChsdm1pZC88VVVJRD4pIGFuZCBzbyBvbikuCj4gPiAzLiBGaXJt
d2FyZSBSQUlEIG1heSBwcmVzZW50IHRoZSBFU1AgdG8gZ3J1YiBhcyBhbiBFRkkgZGlzayAoaGQw
KSBkZXZpY2UKPiA+ICAgIGlmIGl0IGlzIGNvbnRhaW5lZCB3aXRoaW4gYSBMaW51eCBzb2Z0d2Fy
ZSBSQUlELgo+ID4gNC4gV2hlbiBib290aW5nIGZyb20gYW4gSVNPLCB0aGUgRVNQIGlzIHRyZWF0
ZWQgYXMgYW4gRWwgVG9yaXRvIGltYWdlIGluCj4gPiAgICB0aGUgYm9vdCBjYXRhbG9nLiBJdCBp
cyB0aGVyZWZvcmUgcHJlc2VudGVkIGJ5IGZpcm13YXJlIGFuZAo+ID4gICAgaW50ZXJwcmV0ZWQg
YnkgZ3J1YiBhcyBhIGRpc2sgKGNkMCkuCj4gPgo+ID4gQXMgYSByZXN1bHQsIGdldF9wYXJ0X3V1
aWQoKSBjb3VsZCBsZWFkIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlCj4gPiBhbmQgdHJp
Z2dlciBhIHN5bmNocm9ub3VzIGV4Y2VwdGlvbiBkdXJpbmcgYm9vdCBpZiB0aGUgRVNQIGZhbGxz
IGludG8KPiA+IG9uZSBvZiB0aGVzZSBjYXRlZ29yaWVzLiBUaGlzIHBhdGNoIGZpeGVzIHRoZSBw
cm9ibGVtIGJ5IGFkZGluZyB0aGUKPiA+IG5lY2Vzc2FyeSBjaGVja3MgdG8gaGFuZGxlIGNhc2Vz
IHdoZXJlIHRoZSBFU1AgaXMgbm90IGEgcGFydGl0aW9uCj4gPiBkZXZpY2UuCj4gPgo+ID4gQWRk
aXRpb25hbGx5LCB0byBhdm9pZCBkaXNydXB0aW5nIHRoZSBib290IHByb2Nlc3MsIHRoaXMgcGF0
Y2ggcmVsYXhlcwo+ID4gdGhlIHNldmVyaXR5IG9mIHRoZSBlcnJvcnMgaW4gdGhpcyBjb250ZXh0
IHRvIG5vbi1jcml0aWNhbC4gRXJyb3JzIHdpbGwKPiA+IGJlIGxvZ2dlZCwgYnV0IHRoZXkgd2ls
bCBub3QgcHJldmVudCB0aGUgYm9vdCBwcm9jZXNzIGZyb20gY29udGludWluZy4KPiA+Cj4gPiBG
aXhlczogZTBmYTdkYzg0IChibGk6IEFkZCBhIG1vZHVsZSBmb3IgdGhlIEJvb3QgTG9hZGVyIElu
dGVyZmFjZSkKPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNv
bT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9jb21tYW5kcy9ibGkuYyB8IDIwICsrKysrKysrKysr
KysrKysrKystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4gPiBpbmRleCBlMGQ4YTU0ZjcuLjI5OGM1ZjcwYSAxMDA2
NDQKPiA+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+ID4gKysrIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2JsaS5jCj4gPiBAQCAtNDgsNiArNDgsMjIgQEAgZ2V0X3BhcnRfdXVpZCAoY29u
c3QgY2hhciAqZGV2aWNlX25hbWUsIGNoYXIgKipwYXJ0X3V1aWQpCj4gPiAgICBpZiAoZGV2aWNl
ID09IE5VTEwpCj4gPiAgICAgIHJldHVybiBncnViX2Vycm9yIChncnViX2Vycm5vLCBOXygiY2Fu
bm90IG9wZW4gZGV2aWNlOiAlcyIpLCBkZXZpY2VfbmFtZSk7Cj4gPgo+ID4gKyAgaWYgKGRldmlj
ZS0+ZGlzayA9PSBOVUxMKQo+ID4gKyAgICB7Cj4gPiArICAgICAgZ3J1Yl9kcHJpbnRmICgiYmxp
IiwgIiVzIGlzIG5vdCBhIGRpc2sgZGV2aWNlLCBwYXJ0dXVpZCBza2lwcGVkXG4iLCBkZXZpY2Vf
bmFtZSk7Cj4gPiArICAgICAgKnBhcnRfdXVpZCA9IE5VTEw7Cj4gPiArICAgICAgZ3J1Yl9kZXZp
Y2VfY2xvc2UgKGRldmljZSk7Cj4gPiArICAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gPiAr
ICAgIH0KPiA+ICsKPiA+ICsgIGlmIChkZXZpY2UtPmRpc2stPnBhcnRpdGlvbiA9PSBOVUxMKQo+
ID4gKyAgICB7Cj4gPiArICAgICAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgIiVzIGhhcyBubyBwYXJ0
aXRpb24sIHBhcnR1dWlkIHNraXBwZWRcbiIsIGRldmljZV9uYW1lKTsKPiA+ICsgICAgICAqcGFy
dF91dWlkID0gTlVMTDsKPiA+ICsgICAgICBncnViX2RldmljZV9jbG9zZSAoZGV2aWNlKTsKPiA+
ICsgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiA+ICsgICAgfQo+ID4gKwo+ID4gICAgZGlz
ayA9IGdydWJfZGlza19vcGVuIChkZXZpY2UtPmRpc2stPm5hbWUpOwo+ID4gICAgaWYgKGRpc2sg
PT0gTlVMTCkKPiA+ICAgICAgewo+ID4gQEAgLTk5LDcgKzExNSw3IEBAIHNldF9sb2FkZXJfZGV2
aWNlX3BhcnRfdXVpZCAodm9pZCkKPiA+Cj4gPiAgICBzdGF0dXMgPSBnZXRfcGFydF91dWlkIChk
ZXZpY2VfbmFtZSwgJnBhcnRfdXVpZCk7Cj4gPgo+ID4gLSAgaWYgKHN0YXR1cyA9PSBHUlVCX0VS
Ul9OT05FKQo+ID4gKyAgaWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FICYmIHBhcnRfdXVpZCkK
PiA+ICAgICAgc3RhdHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRl
ckRldmljZVBhcnRVVUlEIiwgJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+ID4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxF
X0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1MpOwo+ID4gQEAg
LTExNyw0ICsxMzMsNiBAQCBHUlVCX01PRF9JTklUIChibGkpCj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8
Cj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxF
X1JVTlRJTUVfQUNDRVNTKTsKPiA+ICAgIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVpZCAoKTsK
PiA+ICsgIC8qIE5vIGVycm9yIGhlcmUgaXMgY3JpdGljYWwsIG90aGVyIHRoYW4gYmVpbmcgbG9n
Z2VkICovCj4gPiArICBncnViX3ByaW50X2Vycm9yICgpOwo+ID4gIH0KPiA+IC0tCj4gPiAyLjQ1
LjIKPiA+Cj4gPgo+IAo+IFJldmlld2VkLUJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVk
aGF0LmNvbT4KClRoYW5rIHlvdSEgSSdsbCBhZGQgeW91ciBSZXZpZXdlZC1CeSBpbiBuZXh0IHJl
dmlzaW9uLgoKUmVnYXJkcywKTWljaGFlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
