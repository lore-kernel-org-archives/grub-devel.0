Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2EE4CCAC582
	for <grub-devel@archiver.kernel.org>; Mon,  8 Sep 2025 06:53:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvVjh-0006Hi-4T; Mon, 08 Sep 2025 02:52:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvVdB-0003Mu-76
 for grub-devel@gnu.org; Mon, 08 Sep 2025 02:46:10 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvVau-0001zI-6o
 for grub-devel@gnu.org; Mon, 08 Sep 2025 02:45:18 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3df35a67434so2394053f8f.3
 for <grub-devel@gnu.org>; Sun, 07 Sep 2025 23:42:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757313746; x=1757918546; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IfZbV0nfzArcNBo+/k5ra9p4jr8yUMS11QUSCR/bJDk=;
 b=BU8dvc0mK9fYbxLsTgnqyaFCyT1cjECvTEcxHUUYjHrrbQgcMyRHWyAFBnI09NIRhy
 DyeCZ/Vn2Yf5lD1SiiLq6G9Y4dIm3waii31Xg6t1FMdR3qKECBuTo+Yh8+Q1ELMsqCmG
 fGmCJqBjWEZ/Jm/lud+6GWkVZ8DEATP/9R5U4gI+addqSNA78PfNBRezeg9kMAlqV4j9
 Bl9K7tF/W9a1ZflslJLkvrZ9jroMzNiFf4cKy5KNnIJ/fscN27xGfOR8pMcJnD/gaX3t
 1VMkXGY4td2hnsfKHnAPhMBzadBKMEkYwNiZefFzIMqqgBAt2m5TIDxp0TnxB9iOhLH3
 OjSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757313746; x=1757918546;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=IfZbV0nfzArcNBo+/k5ra9p4jr8yUMS11QUSCR/bJDk=;
 b=wixhait56xbICZv/zbVmCVPhXdknvrAvbbyJMEFuff1uvG9bPbEwABjYuV/U2Br1x0
 +GfpkBOnGxnGgASirccQJEqKzSLwAX8squ2t6K2L8jGNh5CJlljJD7QKfQ3rfHbdYqpn
 MJ2YvIsYqJzrogqBhBxAoZMwCkGab7KNRul+52MFl7u3VGTA0vBgxbP4rzLf6210JPXj
 caAEz53Hj/Zr+uHtbwCHDm2Z1TjYhd140ImbS+kms7hfEYQyChbNmmIgdqZP5itEBRNl
 UJ/h4vPFZNV5AJVhARzOx9S8LQa+bikTBKBuf8s8GbBQZswjH/vsBn6hNYN/c91eHzO+
 dOYQ==
X-Gm-Message-State: AOJu0YyID1YGrEpQFHrLWhArB5IbrM1N84bUDjYlQ0D971Ut7WtztuIz
 AY6Ee/rMi7iHP6hb5or6bxkzNzH1VyCaI+5+45MfJ6+6t34DIr28PfzZC86Xj/1pn1Y=
X-Gm-Gg: ASbGncuZOv6S7IirwPm1PP46ZGu4B88KzfAnpkPsZtQPF852CJd0cGtkyFuNgHHeVnC
 xaOQsURiExidKx4Xx13Fp4pTCCiC8L2P8OtTIgbBA829kik3vrYKvZB6EZC9zoNJvC0zEYazUUh
 7eHZKsaWojZ1yf5V0NbKHP43LnWNnGVUXM0ZeF1cIKhsn6p3HvIngw0JMnAubzNC3AW+2yBqh0I
 +ol7lCSCoNde9Aa0uIyq6buLq1QY4Dn14JBe7rnHXyH3V3F2VMKh0SEwoBY4T/eh+vpbgpmM7eB
 4kqhqdo4CdKSsM/G2AlG5hNMW7gx4aAMLEwXmAP0hnPiuk5e70RBXpsssKyYvcZHqS9UI+k58Uj
 bSv5U0gBCPYccrzo/rqLlpCbybyvhAWTebSZO0/iZQho8VIXV+feQJFxpvyaAGl4IY01KG4qBZn
 op7R9tmgh8Tc6BE8w=
X-Google-Smtp-Source: AGHT+IHEnZP4vSTaBTlxh0onp574wn1Dj+r9pclLaRB/mwaDPG0vpVybnmauxEflE4ZNvJWsz5xpDg==
X-Received: by 2002:a05:6000:1a88:b0:3c7:df1d:3d9 with SMTP id
 ffacd0b85a97d-3e64392d1b6mr4100415f8f.39.1757313745634; 
 Sun, 07 Sep 2025 23:42:25 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1eb2-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1eb2:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7727bce1b58sm14945108b3a.9.2025.09.07.23.42.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 07 Sep 2025 23:42:25 -0700 (PDT)
Date: Mon, 8 Sep 2025 14:42:22 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 3/8] util/grub-editenv: add fs_envblk write helper
Message-ID: <f343xybpq5ovivubkd5ctofmrkm3ly7vmfowue6g4qiko36h3r@rw5i55faoejd>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20250902064605.206895-1-mchang@suse.com>
 <20250902064605.206895-4-mchang@suse.com>
 <20250905201548.t4ttufh53txmnfpj@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250905201548.t4ttufh53txmnfpj@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42f.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBTZXAgMDUsIDIwMjUgYXQgMTA6MTU6NDhQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAyOjQ1OjU5UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIGFkZHMgdGhlIGZ1bmN0
aW9uIGZzX2VudmJsa193cml0ZSB0byB1cGRhdGUgdGhlIHJlc2VydmVkCj4gPiBlbnZpcm9ubWVu
dCBibG9jayBvbiBkaXNrLiBUaGUgaGVscGVyIHRha2VzIGFuIGluIG1lbW9yeSBlbnZibGsgYnVm
ZmVyCj4gPiBhbmQgd3JpdGVzIGl0IGJhY2sgdG8gdGhlIGRldmljZSBhdCB0aGUgbG9jYXRpb24g
ZGVmaW5lZCBieSB0aGUKPiA+IGZzX2VudmJsayBzcGVjaWZpY2F0aW9uLiBJdCBwZXJmb3JtcyBz
aXplIGNoZWNrcyBhbmQgdXNlcyBmaWxlIHN5bmMgdG8KPiA+IGVuc3VyZSB0aGF0IHRoZSB1cGRh
dGVkIGRhdGEgaXMgZmx1c2hlZC4KPiA+Cj4gPiBUaGUgaGVscGVyIGlzIGFsc28gYWRkZWQgaW50
byB0aGUgZnNfZW52YmxrIG9wcyB0YWJsZSwgdG9nZXRoZXIgd2l0aCB0aGUKPiA+IG9wZW4gaGVs
cGVyIGZyb20gdGhlIHByZXZpb3VzIHBhdGNoLiBXaXRoIHRoaXMgY2hhbmdlIHRoZSBiYXNpYyBp
bnB1dAo+ID4gYW5kIG91dHB1dCBwYXRoIGZvciBhbiBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9j
ayBpcyBjb21wbGV0ZS4gVGhlCj4gPiBjaG9pY2Ugb2Ygd2hpY2ggdmFyaWFibGVzIHNob3VsZCBi
ZSB3cml0dGVuIGV4dGVybmFsbHkgd2lsbCBiZSBoYW5kbGVkCj4gPiBieSBsYXRlciBwYXRjaGVz
Lgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4K
PiA+IFJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+Cj4gPiAtLS0K
PiA+ICB1dGlsL2dydWItZWRpdGVudi5jIHwgMzcgKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dy
dWItZWRpdGVudi5jCj4gPiBpbmRleCA3YmM4NzJkYzcuLmEzMTlkMDFiNyAxMDA2NDQKPiA+IC0t
LSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+
IEBAIC0xMzMsMTEgKzEzMywxNCBAQCBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgewo+ID4gIH07Cj4g
Pgo+ID4gIHN0YXRpYyBncnViX2VudmJsa190IGZzX2VudmJsa19vcGVuIChncnViX2VudmJsa190
IGVudmJsayk7Cj4gPiArc3RhdGljIHZvaWQgZnNfZW52YmxrX3dyaXRlIChncnViX2VudmJsa190
IGVudmJsayk7Cj4gPgo+ID4gIHN0cnVjdCBmc19lbnZibGtfb3BzIHsKPiA+ICAgIGdydWJfZW52
YmxrX3QgKCpvcGVuKSAoZ3J1Yl9lbnZibGtfdCk7Cj4gPiArICB2b2lkICgqd3JpdGUpIChncnVi
X2VudmJsa190KTsKPiA+ICB9IGZzX2VudmJsa19vcHMgPSB7Cj4gPiAtICAub3BlbiA9IGZzX2Vu
dmJsa19vcGVuCj4gPiArICAub3BlbiA9IGZzX2VudmJsa19vcGVuLAo+ID4gKyAgLndyaXRlID0g
ZnNfZW52YmxrX3dyaXRlCj4gPiAgfTsKPiA+Cj4gPiAgc3RydWN0IGZzX2VudmJsayB7Cj4gPiBA
QCAtMzU2LDYgKzM1OSwzOCBAQCB3cml0ZV9lbnZibGsgKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJf
ZW52YmxrX3QgZW52YmxrKQo+ID4gICAgZmNsb3NlIChmcCk7Cj4gPiAgfQo+ID4KPiA+ICtzdGF0
aWMgdm9pZAo+ID4gK2ZzX2VudmJsa193cml0ZSAoZ3J1Yl9lbnZibGtfdCBlbnZibGspCj4gPiAr
ewo+ID4gKyAgRklMRSAqZnA7Cj4gPiArICBjb25zdCBjaGFyICpkZXZpY2U7Cj4gPiArICBpbnQg
b2Zmc2V0LCBzaXplOwo+IAo+IEFnYWluLCBwbGVhc2UgdXNlIHByb3BlciB0eXBlcyBmb3Igb2Zm
c2V0IGFuZCBzaXplLgoKT0suIFdpbGwgZG8gaXQuCgo+IAo+ID4gKyAgaWYgKGVudmJsayA9PSBO
VUxMKQo+ID4gKyAgICByZXR1cm47Cj4gPiArCj4gPiArICBkZXZpY2UgPSBmc19lbnZibGstPmRl
djsKPiA+ICsgIG9mZnNldCA9IGZzX2VudmJsay0+c3BlYy0+b2Zmc2V0Owo+ID4gKyAgc2l6ZSA9
IGZzX2VudmJsay0+c3BlYy0+c2l6ZTsKPiA+ICsKPiA+ICsgIGlmIChncnViX2VudmJsa19zaXpl
IChlbnZibGspID4gc2l6ZSkKPiA+ICsgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJlbnZp
cm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7Cj4gPiArCj4gPiArICBmcCA9IGdydWJfdXRpbF9m
b3BlbiAoZGV2aWNlLCAicitiIik7Cj4gCj4gV2h5IGRvIHlvdSB1c2UgImIiIGhlcmU/IEVudmly
b25tZW50IGJsb2NrIGlzIG5vdCBhIGJpbmFyeSAoZmlsZSkuLi4KCkp1c3QgaW4gY2FzZSB0aGVy
ZSBhcmUgc2lkZSBlZmZlY3RzIHdpdGggbmV3bGluZSBjaGFyYWN0ZXJzIG9uIG5vbi1QT1NJWApz
eXN0ZW1zIGxpa2UgTVMgV2luZG93cy4gQWxzbyBleGlzdGluZyBncnViZW52IHVzZXMgImIiIHdo
ZW4gb3BlbmluZwpmaWxlcyBpbiB3cml0ZV9lbnZibGsoKS4KCj4gCj4gQW5kIHMvcisvdysvPwoK
SU1ITyAicisiIGlzIG1vcmUgc3VpdGFibGUgaGVyZSBhcyBpdCB3aWxsIHNpbXBseSBmYWlsIGlm
IHRoZSBkZXZpY2UKZmlsZSBkb2VzIG5vdCBleGlzdCBhbmQgdW5saWtlICJ3KyIgaXQgd2lsbCBu
b3QgYXR0ZW1wdCB0byBjcmVhdGUgb3IKdHJ1bmNhdGUgdGhlIGZpbGUuCgpUaGFua3MsCk1pY2hh
ZWwKCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
