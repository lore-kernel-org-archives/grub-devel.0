Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0189EC369CA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 07:44:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5JuD-0007mJ-Ji; Thu, 17 Apr 2025 03:43:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u5Ju6-0007lf-U6
 for grub-devel@gnu.org; Thu, 17 Apr 2025 03:43:24 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u5Jty-0004pf-Er
 for grub-devel@gnu.org; Thu, 17 Apr 2025 03:43:22 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3913b539aabso247737f8f.2
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 00:43:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744875790; x=1745480590; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=1JUZCvj5xgKBkKn9boJNv1NzUwa4Q2Lq+ykurG63K7s=;
 b=E3Yx+J/3QGMr0ffEwEwCWUbKHNgRQ8KmhnWwHsC3nJksLX0Ni7KMiMvzGoYqQOIn3C
 z+6UTlCkpDK+UtlN+Y5g7THAar7l/LYJqFBTwy6LncEdb9679qUOC7lCq2QjwtIv8VRh
 x49EHFTm2RWXylxUXRWCOqplGoDVKh4e8Ifw//xDuvwdldcUS6d/gGzzH0rgVx8xPf7b
 Pl4aJmgA/06jJbJepczyRComOJW7zs2lSNCHwEGEXNDhJv9AnRItKreMpzKntukTKgMB
 zzYlMYUMpXjhZ3ELf6w27WP5S6uA6gvgWS9NGLwlpT230swxM3gELTPw8rP3euEz4k3i
 yxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744875790; x=1745480590;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1JUZCvj5xgKBkKn9boJNv1NzUwa4Q2Lq+ykurG63K7s=;
 b=ODYL0zTpckGzwRHRN2UdzfKWqDF8LPxZGfFGeSQWbRhBdb3O1JUd86JTgWFBfjmCDw
 0mjIkIMxbfXUXgK12Q3Lzodv8CmRfCUooSzf5iwqEf0uyqEyn56opR4TDohhZ8ckXOo0
 eaSqV1V3rQZmATHtyBPx1kTcqT4esDDe8Ltbo+KEltgjMKpsQ7tSQ5/PulRAM1ooDege
 +ub+plh8IILpx8fEsjQxNOfkpwV6NbOfPPSDG2VbsmBvrp53/1hk5qEMR6JVbDpvwgwg
 vGrkEZt9Oyicy0yzmsU3yFq6X5XMj9Jlz1yqSPoYLrJncbwEa36+SaDb8beyLqM0tYpy
 MJNg==
X-Gm-Message-State: AOJu0Yyb9WMIkwZPF3nc7KuHmZb3lgqiP795nujDm7qtJ0rI8MX1iTjh
 BlqB1z5AFM/wH5I6kuxG7dxlEJx5T+qmW/Gc0fRYovS5Jlm9LA/YkLaJwu5Rzhg=
X-Gm-Gg: ASbGncuYnaT6pWHHwtl8GR1q8tRPxI82zgPR0StCJrDoETq5Qz6jQeDdl24m0ncOgM5
 h9UpvGYLuy00HiutgMhg+Kc1N7FfN8LLwFpC+MnWrSELe6VMMyoN5/tJH4cEcyPD48rpUBjGrmM
 IrW+Hccan/WHzwxh+X1GZaqPRGvB5TQJjirIq8A9tR58L8+JvmEboNohw4sC7wNN4M4MFPKgF3T
 ghkV4tkhnO4gXWJtxwtoZ6TEYi8sMExLRI7S2gpCFa5pmWfgg9vmRx7iGwxYHI4cKKhLWA0YlUh
 pkd1XmH1Iq4KuafXyBAJXOs6AbJrhW2GJ/112K42RJZBxVkJPf13pwOvUM0clKjY3ZhcO+vWDd7
 MRkI3J5c=
X-Google-Smtp-Source: AGHT+IH3MUqF+pgaPQ3UNNAskyfdjDUcP1ORb//xbDpAttcGAiVlYRMXYWH33xEwHMEMXT3gYCCcbw==
X-Received: by 2002:a05:6000:40cb:b0:391:4559:8761 with SMTP id
 ffacd0b85a97d-39ee5b98edamr4079226f8f.36.1744875790189; 
 Thu, 17 Apr 2025 00:43:10 -0700 (PDT)
Received: from GaryLaptop (111-240-154-223.dynamic-ip.hinet.net.
 [111.240.154.223]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-22c33feb488sm26906235ad.254.2025.04.17.00.43.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Apr 2025 00:43:09 -0700 (PDT)
Date: Thu, 17 Apr 2025 15:43:02 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v2 20/21] appendedsig: The grub command's trusted and
 distrusted support
Message-ID: <k7hmynwo2jkvo5cnglatvwqwzon5k2bvmaxzarp42mwdzkbhch@crp7wuiln4j7>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-21-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-21-sudhakar@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6NDFBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRvIHN1cHBvcnQgdGhlIGZvbGxvd2luZyB0cnVzdGVkIGFuZCBkaXN0cnVz
dGVkIGNvbW1hbmRzCj4gCj4gICAxLiB0cnVzdGVkX2xpc3Q6Cj4gICAgICAgICBJdCB3aWxsIHNo
b3cgdGhlIGxpc3Qgb2YgdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMgYW5kIGJpbmFyeSBoYXNoZXMKPiAg
IDIuIGRpc3RydXN0ZWRfbGlzdDoKPiAgICAgICAgIEl0IHdpbGwgc2hvdyB0aGUgbGlzdCBvZiBk
aXN0cnVzdGVkIGNlcnRpZmljYXRlcyBhbmQgYmluYXJ5L2NlcnRpZmljYXRlIGhhc2hlcwo+ICAg
My4gdHJ1c3RlZF9jZXJ0aWZpY2F0ZToKPiAgICAgICAgIEl0IHdpbGwgYWRkIHRoZSB0cnVzdGVk
IGNlcnRpZmljYXRlIHRvIHRoZSB0cnVzdGVkIGxpc3QKVGhlcmUgYXJlIGEgZmV3IGJ1Z3MgaW4g
Z3J1Yl9jbWRfZGlzdHJ1c3RlZF9jZXJ0KCkuCgo+ICAgNC4gdHJ1c3RlZF9zaWduYXR1cmU6Cj4g
ICAgICAgICBJdCB3aWxsIGFkZCB0aGUgY2VydGlmaWNhdGUvYmluYXJ5IGhhc2ggdG8gdGhlIHRy
dXN0ZWQgbGlzdAo+ICAgNS4gZGlzdHJ1c3RlZF9jZXJ0aWZpY2F0ZToKPiAgICAgICAgIEl0IHdp
bGwgcmVtb3ZlIHRoZSB0cnVzdGVkIGNlcnRpZmljYXRlIGZyb20gdHJzdXRlZCBsaXN0Cj4gICA2
LiBkaXN0cnVzdGVkX3NpZ25hdHVyZToKPiAgICAgICAgIEl0IHdpbGwgYWRkIHRoZSBjZXJ0aWZp
Y2F0ZS9iaW5hcnkgaGFzaCB0byB0aGUgZGlzdHJzdXRlZCBsaXN0Cj4gCj4gTm90ZTotCj4gICAg
VGhlIGFkZGl0aW9uL2RlbGV0aW9uIG9mIHRydXN0ZWQgY2VydGlmaWNhdGVzIGFuZCBiaW5hcnkg
aGFzaGVzCj4gYXJlIG5vdCBhbGxvd2VkIGluIGdydWIgY29tbWFuZCBwcm9tcHQgd2hpbGUgc2Vj
dXJlIGJvb3QgaXMgZW5hYmxlZC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNh
bXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmMgfCA1MTggKysrKysrKysrKysrKy0tLS0tLQo+ICAxIGZpbGUg
Y2hhbmdlZCwgMzUxIGluc2VydGlvbnMoKyksIDE2NyBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+IGluZGV4IDU2MzFmMGFi
NC4uNmY2NjVhYWIyIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNp
Zy9hcHBlbmRlZHNpZy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2Fw
cGVuZGVkc2lnLmMKPiBAQCAtMTE3LDYgKzExNywzNiBAQCBzdGF0aWMgZW51bQoKLS0tLS0+OC0t
LS0tCgo+ICsKPiArc3RhdGljIGdydWJfZXJyX3QKPiArZ3J1Yl9jbWRfZGlzdHJ1c3RlZF9jZXJ0
IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXygodW51c2VkKSksIGludCBhcmdjLCBj
aGFyICoqYXJncykKPiArewo+ICsgIGdydWJfc2l6ZV90IGNlcnRfbnVtID0gMCwgaSA9IDE7Cj4g
KyAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmN1cnJlbnRfY2VydCA9IGRiLmtleXM7Cj4gKyAg
c3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKnByZXZpb3VzX2NlcnQgPSBkYi5rZXlzOwo+ICsKPiAr
ICBpZiAoYXJnYyAhPSAxKQo+ICsgICAgewo+ICsgICAgICBncnViX3ByaW50ZiAoTl8oInRydXN0
ZWQgY2VydGlmaWNhdGUgbnVtYmVyIGlzIGV4cGVjdGVkXG4iCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAiRXhhbXBsZTpcblx0ZGlzdHJ1c3RlZF9jZXJ0aWZpY2F0ZSA8Q0VSVF9OVU1FUj5cbiIp
KTsKPiArICAgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiArICAgIH0KPiArCj4g
KyAgaWYgKGNoZWNrX3NpZ3MgPT0gY2hlY2tfc2lnc19mb3JjZWQpCj4gKyAgICB7Cj4gKyAgICAg
IGdydWJfcHJpbnRmICgiV2FybmluZzogc2luY2Ugc2VjdXJlIGJvb3QgaXMgZW5hYmxlZCwgIgo+
ICsgICAgICAgICAgICAgICAgICAgInJlbW92aW5nIG9mIHRydXN0ZWQgY2VydGlmaWNhdGUgaXMg
bm90IHBlcm1pdHRlZCFcbiIpOwo+ICsgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKPiArICAgIH0K
PiArCj4gKyAgY2VydF9udW0gPSBncnViX3N0cnRvdWwgKGFyZ3NbMF0sIE5VTEwsIDEwKTsKPiAr
ICBpZiAoY2VydF9udW0gPCAxKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9BUkdVTUVOVCwKPiArICAgICAgICAgICAgICAgICAgICAgICBOXygidHJ1c3RlZCBjZXJ0aWZp
Y2F0ZSBudW1iZXIgc2hvdWxkIHRvIGJlZ2luIHdpdGggMSIpKTsKPiArCj4gKyAgaWYgKGNlcnRf
bnVtID4gZGIua2V5X2VudHJpZXMpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX0FSR1VNRU5ULAo+ICsgICAgICAgICAgICAgICAgICAgICAgIE5fKCJ0cnVzdGVkIGNlcnRp
ZmljYXRlIG51bWJlciBzaG91bGQgbm90IGV4Y2VlZCAlIiBQUkl1R1JVQl9TSVpFICIiKSwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICBkYi5rZXlfZW50cmllcyk7Cj4gKyAgZWxzZSBpZiAoY2Vy
dF9udW0gPCBkYi5rZXlfZW50cmllcykKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfQVJHVU1FTlQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgTl8oInRoZXJlIGlzIG5v
IGNlcnRpZmljYXRlIG9uIHRoZSB0cnVzdGVkIGxpc3QuIHNvLCBub3QgcGVybWl0dGVkIikpOwpU
aGUgJ2Vsc2UgaWYnIGxvb2tzIHdyb25nIHNpbmNlIGl0J3MgdG90YWxseSBmaW5lIHRvIGhhdmUg
YSBjZXJ0IG51bWJlcgpzbWFsbGVyIHRoYW4gZGIua2V5X2VudHJpZXMuIFBlciB0aGUgZXJyb3Ig
bWVzc2FnZSwgaXQgc2hvdWxkIGJlCidkYi5rZXlfZW50cmllcyA9PSAwJy4KCj4gKwo+ICsgIGZv
ciAoaSA9IDE7IGkgPCBkYi5rZXlfZW50cmllczsgaSsrKQpJdCBoYXMgdG8gYmUgJ2kgPD0gZGIu
a2V5X2VudHJpZXMnLiBPdGhlcndpc2UsIHRoZSBsYXN0IGNlcnRpZmljYXRlIGluCnRoZSBsaXN0
IGlzIGFsd2F5cyBpZ25vcmVkLgoKPiArICAgIHsKPiArICAgICAgaWYgKGNlcnRfbnVtID09IDEp
Cj4gICAgICAgICAgewo+IC0gICAgICAgICAgZ3J1Yl9wcmludGYgKCIlMDJ4OiIsIGNlcnQtPnNl
cmlhbFtpXSk7Cj4gKyAgICAgICAgICBwcmV2aW91c19jZXJ0ID0gY3VycmVudF9jZXJ0LT5uZXh0
OwpDaGFuZ2luZyAncHJldmlvdXNfY2VydCcgaGVyZSB3b24ndCBhZmZlY3QgJ2RiLmtleXMnLCBz
byB0aGUgbmV4dCB1c2VyCm9mICdkYi5rZXlzJyB3aWxsIGdldCAnY3VycmVudF9jZXJ0JyBpbnN0
ZWFkIG9mICdjdXJyZW50X2NlcnQtPm5leHQnLAphbmQgdGhpcyBsZWFkcyB0byBjcmFzaC4gSSdk
IHN1Z2dlc3QgdG8gYWRkOgoKCSAgICAgZGIua2V5cyA9IGN1cnJlbnRfY2VydC0+bmV4dDsKCj4g
KyAgICAgICAgICBicmVhazsKPiArICAgICAgICB9Cj4gKyAgICAgIGVsc2UgaWYgKGNlcnRfbnVt
ID09IGkpCj4gKyAgICAgICAgewo+ICsgICAgICAgICAgcHJldmlvdXNfY2VydC0+bmV4dCA9IGN1
cnJlbnRfY2VydC0+bmV4dDsKPiArICAgICAgICAgIGJyZWFrOwo+ICAgICAgICAgIH0KPiAtICAg
ICAgZ3J1Yl9wcmludGYgKCIlMDJ4XG4iLCBjZXJ0LT5zZXJpYWxbY2VydC0+c2VyaWFsX2xlbiAt
IDFdKTsKPiAgCj4gLSAgICAgIGdydWJfcHJpbnRmICgiXHRDTjogJXNcblxuIiwgY2VydC0+c3Vi
amVjdCk7Cj4gLSAgICAgIGNlcnRfbnVtKys7Cj4gKyAgICAgIHByZXZpb3VzX2NlcnQgPSBjdXJy
ZW50X2NlcnQ7Cj4gKyAgICAgIGN1cnJlbnRfY2VydCA9IGN1cnJlbnRfY2VydC0+bmV4dDsKPiAg
ICAgIH0KPiAgCj4gKyAgY2VydGlmaWNhdGVfcmVsZWFzZSAoY3VycmVudF9jZXJ0KTsKPiArICBn
cnViX2ZyZWUgKGN1cnJlbnRfY2VydCk7Cj4gKwonZGIua2V5X2VudHJpZXMnIHdhc24ndCB1cGRh
dGVkIGluIHRoZSB3aG9sZSBmdW5jdGlvbi4KCiAgICAgZGIua2V5X2VudHJpZXMtLTsKCj4gICAg
cmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gIH0KPiAgCgpDaGVlcnMsCgpHYXJ5IExpbgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
