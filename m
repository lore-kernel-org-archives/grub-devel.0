Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E11E7CA1013
	for <grub-devel@archiver.kernel.org>; Mon,  8 Sep 2025 07:29:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvWIW-0003QH-CB; Mon, 08 Sep 2025 03:28:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvWIC-0003K2-6p
 for grub-devel@gnu.org; Mon, 08 Sep 2025 03:28:00 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uvWI6-00022z-La
 for grub-devel@gnu.org; Mon, 08 Sep 2025 03:27:59 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-3dad6252eacso1731370f8f.1
 for <grub-devel@gnu.org>; Mon, 08 Sep 2025 00:27:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757316467; x=1757921267; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=whZbF/Tz7UqnAdflT4koVg+VWt4g6JUo91cZT6ZMUUM=;
 b=dGJNyEiohx5DsTG1Ej9NFiqxYF+NdTkb7/CXjROHd4LnCeuLi9Qa6lj6Aesbx1IdGK
 QcfrHZISvngMp5LtX9jzW2aYyd/ygh0Bxr+dxOxN1IcoFjQdUiqeUwNHoM68agTJzKar
 GY6RGxYHvCJVnA3byymdWSp2AoOBU9+pMlk7OE3LGKT6IcD5sxvozrmv4gryn1X+pP7F
 onsIMJsOQD8J4oygMigbULbk0E2iYW7KM/oYD28GEMHnNuDGScSc6wH9oiJ+A467m54D
 DRy6APX4nLRjBuT8BLN0Ys47XYaO9hvHNfPle/oTfOZ7/Af5m8Ohj3DLVylpguoSFssT
 WeWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757316467; x=1757921267;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=whZbF/Tz7UqnAdflT4koVg+VWt4g6JUo91cZT6ZMUUM=;
 b=untjyOOCf8EOoKC7ImsD7JaC33vJZ0JBQ4ZCifkNHuPFP6wtevXz0DAcOsw3ZnxO8F
 U6NCkWI/b1Mcmws5RIDjSnjfRbEvguHXSrxw0XfH4lHg+9eSy/mBRkj0vMbE3IN04wIw
 Vi0ZpUqowtf7pgNxHeb2lkPyyRC9Jy2uaMfrA5PkUBffHoyz3LN0CVpjz0NtKv1oogdr
 8UWN4f5tDrXvbS1Dqqp8tuilRu4SRKwzgp2giUHHAnAFkwLajLyG1Ag8feeyKANP/8jd
 0wgO3fY7tQo14XwFXOnwkSEakoIoU3FoW5z3EGjFCkgrIeLqQ7Q9519ED4edWMKLB5j9
 q5Hw==
X-Gm-Message-State: AOJu0YwYkSAHcNrRCNGD3Yz3ewyCkX0LuCC4UChIIyDR1bxwEDsX0too
 9Zn/fblpswlG7/4Uv4Hn37+2eUyBn7mviCIM650k3q6N684Rt0GnvqdsczXn8ANHZIX1jef4Hq2
 vO2EV
X-Gm-Gg: ASbGncv4QMcyq9l3IrPlBTUPCK9O/xoLIo6YqSnJtKLWuNp95EZjSqBWABEx38Wirgi
 NU6GL2YuJfraaMuJznHj7HmO6+eg/7ZZ/cpq2yyZqtNcujk9IbRWS5w5cBF/UDS/FaQDhtzCtPX
 w92mEvK1eCaqakrFVZWYyz/XSMohhBFUVdfb7K+DZTuiIauv151Dou1NJP0vSaMIu4/JB1WTAIQ
 tZ+SgFKeFw4RRru4t362+CAMtFmQ6d4YFvOnCkyTUH1Qm39GKbijwwFjOBrkrwcX/VQKYA0z7nB
 jUKcYtqXQcrfjquMq+NaPL33lgkCOQiuEIp2eVOFMiW8ajPcYiLycXgq7nblMAejjH21gjkJjTS
 dPO5h1GN32eRL80jtN7U+amfJL0DDSdTsd4k0wYKjW/b8jFjLzlVSr+T1M5kPvIArzZSI+wZhLI
 vrcOtJFZ9qyepS8pHqrUgRD+m1Dg==
X-Google-Smtp-Source: AGHT+IHtVscHYQRN/RycGRVLs7bmhNx7GxkrTtyy0j/Slwg36bptq7IpkND7CoAN9QQItusJBmmiSQ==
X-Received: by 2002:a05:6000:3109:b0:3dc:f2f:d43f with SMTP id
 ffacd0b85a97d-3e641a60681mr5018592f8f.15.1757316466656; 
 Mon, 08 Sep 2025 00:27:46 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1eb2-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1eb2:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24cd5092951sm102031755ad.18.2025.09.08.00.27.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 08 Sep 2025 00:27:46 -0700 (PDT)
Date: Mon, 8 Sep 2025 15:27:43 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 4/8] util/grub-editenv: wire set_variables to optional
 fs_envblk
Message-ID: <bjspbeawcti5nje5uhhglezxpkj56r3ls4byzbfvirtkdrfa2i@6gi2sxaaubtf>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20250902064605.206895-1-mchang@suse.com>
 <20250902064605.206895-5-mchang@suse.com>
 <20250905202458.lwqfh2zhq2s6hwhm@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250905202458.lwqfh2zhq2s6hwhm@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBTZXAgMDUsIDIwMjUgYXQgMTA6MjQ6NThQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAyOjQ2OjAwUE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIGNoYW5nZXMgc2V0X3Zh
cmlhYmxlcyBzbyB0aGF0IGl0IGNhbiB1c2UgYW4gZXh0ZXJuYWwKPiA+IGVudmlyb25tZW50IGJs
b2NrIHdoZW4gb25lIGlzIHByZXNlbnQuIFRoZSB2YXJpYWJsZSBuZXh0X2VudHJ5IGlzCj4gPiB3
cml0dGVuIGludG8gdGhlIGV4dGVybmFsIGJsb2NrLCBlbnZfYmxvY2sgaXMgdHJlYXRlZCBhcyBy
ZWFkIG9ubHksIGFuZAo+ID4gYWxsIG90aGVyIHZhcmlhYmxlcyBhcmUgd3JpdHRlbiBpbnRvIHRo
ZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsuCj4gPgo+ID4gQSBjbGVhbnVwIHN0ZXAgaXMgYWRk
ZWQgdG8gaGFuZGxlIGNhc2VzIHdoZXJlIEdSVUIgYXQgcnVudGltZSB3cml0ZXMKPiA+IHZhcmlh
YmxlcyBpbnRvIHRoZSBleHRlcm5hbCBibG9jayBiZWNhdXNlIGZpbGUgYmFzZWQgdXBkYXRlcyBh
cmUgbm90Cj4gPiBzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRy
ZnMuIEZvciBleGFtcGxlLCB0aGUKPiA+IHNhdmVkZWZhdWx0IGNvbW1hbmQgY2FuIHVwZGF0ZSBz
YXZlZF9lbnRyeSwgYW5kIG9uIEJ0cmZzIEdSVUIgd2lsbCBwbGFjZQo+ID4gdGhhdCB1cGRhdGUg
aW4gdGhlIGV4dGVybmFsIGJsb2NrIGluc3RlYWQgb2YgdGhlIGZpbGUgZW52YmxrLiBJZiBhbgo+
ID4gb2xkZXIgY29weSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3Zl
cnJpZGUgdGhlIG5ld2VyCj4gPiB2YWx1ZSBmcm9tIHRoZSBmaWxlIGVudmJsayB3aGVuIEdSVUIg
Zmlyc3QgbG9hZHMgdGhlIGZpbGUgYW5kIHRoZW4KPiA+IGFwcGxpZXMgdGhlIGV4dGVybmFsIGJs
b2NrIG9uIHRvcCBvZiBpdC4gVG8gYXZvaWQgdGhpcywgd2hlbmV2ZXIgYQo+ID4gdmFyaWFibGUg
aXMgdXBkYXRlZCBpbiB0aGUgZmlsZSBlbnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUK
PiA+IGV4dGVybmFsIGJsb2NrIGlzIGRlbGV0ZWQuCj4gCj4gU29ycnksIEkgZG8gbm90IHVuZGVy
c3RhbmQgdGhhdC4gV2h5IGRvIHlvdSB1c2UgdHdvIGVudmlyb25tZW50IGJsb2Nrcwo+IGluc3Rl
YWQgb2Ygb25lPyBJIHRoaW5rIG9ubHkgb25lIHNob3VsZCBiZSB1c2VkLiBXaGVuIGVudiBibG9j
ayBpcyBtb3ZlZAo+IHRvIEJydGZzIGJvb3Rsb2FkZXIgYmxvY2sgdGhlbiBlbnZpcm9ubWVudCBm
aWxlIHNob3VsZCBiZSBpbW1lZGlhdGVseQo+IGRlbGV0ZWQgZnJvbSB0aGUgZmlsZXN5c3RlbS4K
ClRoZSBncnViZW52IGZpbGUgaXMgc3RpbGwgdXNlZCBhcyBpdCBpcyB0aGUgZGVzdGluYXRpb24g
Zm9yCmdydWItc2V0LWRlZmF1bHQsIGdydWItcmVib290LCBhbmQgb3RoZXIgY29tbWFuZHMgdGhh
dCBzZXQgYW5kIGxpc3QKZW52aXJvbm1lbnQgdmFyaWFibGVzIHZpYSBncnViLWVkaXRlbnYuIFRo
ZSBpZGVhIGlzIHRoYXQgYnkgaW50cm9kdWNpbmcKdGhlIGVudl9ibG9jayB2YXJpYWJsZSBpbiB0
aGUgZ3J1YmVudiBmaWxlLCBpdCBjYW4gcG9pbnQgdG8gYSB3cml0YWJsZQpkZXZpY2UgYmxvY2sg
dmlhIGJsb2NrbGlzdCBzeW50YXggdGhhdCBhIHBhdGNoZWQgZ3J1Yi5jZmcgbWF5IHVzZSB0bwpy
ZWFkIGFuZCB3cml0ZSBzZXR0aW5ncyBpbiBhZGRpdGlvbiB0byB0aGUgcmVhZC1vbmx5IGdydWJl
bnYgZmlsZSBhdApncnViIHJ1bnRpbWUuCgpJdCBpcyBub3QgaW50ZW5kZWQgdG8gcmVwbGFjZSB0
aGUgZ3J1YmVudiBmaWxlLCBidXQgcmF0aGVyIHRvIGV4dGVuZCBpdAp0byBwcm92aWRlIGEgc3Rh
dGljIFJXIGJsb2NrIGZvciBmaWxlc3lzdGVtcyBsaWtlIGJ0cmZzLCBpbiBvcmRlciB0bwp3b3Jr
YXJvdW5kIGNhc2VzIHN1Y2ggYXMgZ3J1Yi1yZWJvb3QgYW5kIHNhdmVkZWZhdWx0IHRoYXQgcmVx
dWlyZXMgYQp3cml0YWJsZSBlbnZibGsgdG8gd29yay4KCj4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBN
aWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogTmVhbCBHb21w
YSA8bmdvbXBhMTNAZ21haWwuY29tPgo+ID4gLS0tCj4gPiAgdXRpbC9ncnViLWVkaXRlbnYuYyB8
IDU1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQo+ID4gIDEg
ZmlsZSBjaGFuZ2VkLCA1MyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRp
ZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwo+ID4g
aW5kZXggYTMxOWQwMWI3Li5jYTM3ODdjOTggMTAwNjQ0Cj4gPiAtLS0gYS91dGlsL2dydWItZWRp
dGVudi5jCj4gPiArKysgYi91dGlsL2dydWItZWRpdGVudi5jCj4gPiBAQCAtMzkxLDEyICszOTEs
MzMgQEAgZnNfZW52YmxrX3dyaXRlIChncnViX2VudmJsa190IGVudmJsaykKPiA+ICAgIGZjbG9z
ZSAoZnApOwo+ID4gIH0KPiA+Cj4gPiArc3RydWN0IHZhcl9sb29rdXBfY3R4IHsKPiA+ICsgIGNv
bnN0IGNoYXIgKnZhcm5hbWU7Cj4gPiArICBpbnQgZm91bmQ7Cj4gCj4gYm9vbCBwbGVhc2UuLi4K
Ck9LLgoKVGhhbmtzLApNaWNoYWVsCgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
