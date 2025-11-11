Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FDF2CCFA18
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 04:36:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIg70-000585-5F; Mon, 10 Nov 2025 23:36:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg6y-00051b-9b
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:36:08 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg6w-0004jY-A5
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:36:08 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4777a9aeedaso18103725e9.3
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 20:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762835764; x=1763440564; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+Ul3NeYwj+fKcfrOihyTeTJGZX/Q0YneHU9E7lYzsOU=;
 b=X56imu2G0xhDMUCJ/RotR1j0sYbabtNtIqDk3dUjxTn/OTwcsDRnsBDo0eISLpn+QD
 7uSNIU41ypVslim4Ne+hHXcEtwP5IUQTvdG+x+iKLzm+EEqQhb6AE7Rto7NBf8zIwzmR
 no5E8TUE/wETM2IQA9w0ZfVGkZ8XGC22YvsenDVTqejjQzxFTgb0Md6uhSZgHyg/5g5i
 pigw1ITs6VtZbqpk0P24CKvxKi/YWeB+LAU/Uz5k98TSHkQsf2zfxyVLbDuZIElKHiU8
 f3gkSQcszrzUd0ol93uYBhU+KU1ON+fxHNGSNYL/jTo40ZUe/INAbrwzRGYYrda9UlJF
 PnSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762835764; x=1763440564;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=+Ul3NeYwj+fKcfrOihyTeTJGZX/Q0YneHU9E7lYzsOU=;
 b=SasEjOVVx2oGefWyMRaM0vx1RCoZ+Rgb2ETcwf73v2cLIuN0LMo0djtb4beV7gy0ob
 BTU61LlYngmx7ZBPvr6VaG6LhWu+JwCASONMa71ZeU3WH5D7t+QkejjSuoRprOl0mC4M
 hylWkQ1k5DxMMgDzfZPA9sCKknJbQkmHf/yBIPv5vF1ROJtK43U7bWp1shWn6/HRlHIZ
 kNUlG+VEV9yfneT273UGYZCL6c728tkxO3Flp8YsZMfXKf7uu/GKDZ+74SSfDCnygm7v
 yBwmJc1GZgZwY8Kk6etZIF0MgYfJ5SB7QU0sq+sgQqBFvhMQfMdtxKOzjQeJzeC7rp4n
 UJHg==
X-Gm-Message-State: AOJu0Yy4r1ROkoNO69VYje+PNfbzOz9XEqiDQw6HCu2Lr22KzPGZxsIc
 Yv6A9INHyZyodKz3wuiYa6UBbDoQ/mB6jST8hZrf+j7pnHizTzTojh6BYY3n/QbDnMRlk2clr3A
 dCjjA
X-Gm-Gg: ASbGncvv87V7qFKkBkfR246l60KNTFgBHM1KQ2MShKhQMMOWDzTEemlq1cLX0oz8Xiu
 XOZLjR98t4GYe8mO8UF7raqDtVy8MF4PVyx/5j6mEeTpNk1D2QdFfzs5l3cdmkNYsT9SZbtEuTj
 sONbElfe5aaW2b468ZjJOdIcVMkp+wf9R3xbP0QCaMy2PTtAcDyc3cVKY/chEEabGfozpq+IAcT
 r/ng8Ds9L2b/RtEQ7B8sNOSSWviZ4BsOfFbxvRIQVL1+ENjzHfEMWR/l9R4LSf1uCznDxjckyek
 +83S/eeIv9T/XGK6rL7iFvT5XZAs5aNjPZspZ0/Ls2efuWJOqLf3ZpC5QCgkRUMb1V1xzf/YLkt
 0AlFwXWkYtGQVYyZC5eSPX00LKBHLAzXA4E+7rGUmpMmPFUu+T+ZMzWveM4M5GmNfMHfH4kZJb+
 MBcJk7GvdtuSWaQdRVwZrM7aGQbyZ4X0IUPcJpa4uZ/PvncyJTDdU8f83pUzuPBdqO2w0JARnbP
 odn2/9T5RnjR85mAw==
X-Google-Smtp-Source: AGHT+IFoncrQM72hCvA9QhkSwfEla/tfauEw1zlOaFNw1JcN/zaGtSKDcRoN5b4rbUWq7sORUNkFDQ==
X-Received: by 2002:a05:600c:1992:b0:475:dd89:acb with SMTP id
 5b1f17b1804b1-4777327cb39mr87766535e9.22.1762835764326; 
 Mon, 10 Nov 2025 20:36:04 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29651c740b5sm167518635ad.70.2025.11.10.20.36.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 20:36:03 -0800 (PST)
Date: Tue, 11 Nov 2025 12:36:01 +0800
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <pjtpveitpwoo74eaqtofyjwrqlxdgcowqrbucey4g7lntbwouf@35e4sfnssmnt>
Mail-Followup-To: Alec Brown <alec.r.brown@oracle.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20251110073813.20146-1-mchang@suse.com>
 <CH3PR10MB6834F6B68862589844A0211EBCCEA@CH3PR10MB6834.namprd10.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CH3PR10MB6834F6B68862589844A0211EBCCEA@CH3PR10MB6834.namprd10.prod.outlook.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mchang@suse.com; helo=mail-wm1-x331.google.com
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

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMDU6MjY6MDJQTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBPbiBNb24sIE5vdiAxMCwgMjAyNSBhdCAyOjM4IEFNLCBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+IHdyb3RlOgo+ID4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lf
aXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubwo+ID4gdG8gR1JVQl9FUlJfQkFE
X05VTUJFUiBpZiB0aGUgaW5wdXQgc3RyaW5nIGNhbm5vdCBiZSBjb252ZXJ0ZWQgaW50byBhbnkK
PiA+IHZhbGlkIGRpZ2l0cy4KPiA+IAo+ID4gVGhpcyBlcnJubyB2YWx1ZSBpcyBjdXJyZW50bHkg
bGVmdCB1bmNsZWFyZWQsIHdoaWNoIGNhbiBsZWFkIHRvCj4gPiB1bmV4cGVjdGVkIGJlaGF2aW9y
IGluIHN1YnNlcXVlbnQgbG9naWMgdGhhdCB0ZXN0cyB0aGUgcmVzdWx0IG9mIGEKPiA+IGZ1bmN0
aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCj4gPiAKPiA+IENsZWFyIGdydWJfZXJybm8gYW5k
IHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIgaXMgc2V0LCBhcwo+ID4gdGhp
cyBzcGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQuCj4gCj4g
Z3J1Yl9zdHJ0b2woKSBjYW4gYWxzbyBzZXQgZ3J1Yl9lcnJubyB0byBHUlVCX0VSUl9PVVRfT0Zf
UkFOR0UuIFdvdWxkIGl0IG1ha2UKPiBzZW5zZSB0byBjaGVjayBmb3IgdGhhdCBhcyB3ZWxsPyBX
ZSBkbyByZXR1cm4gZmFsc2UgaWYgZGVmX2lkeCBpcyBuZWdhdGl2ZQo+IG9yIGxhcmdlciB0aGFu
IEdSVUJfSU5UX01BWCwgYnV0IEkgZG9uJ3Qga25vdyBpZiB3ZSB3b3VsZCB3YW50IHRvIHN1c3Rh
aW4KPiBHUlVCX0VSUl9PVVRfT0ZfUkFOR0UgaW4gZ3J1Yl9lcnJubyBwYXN0IHRoaXMgZnVuY3Rp
b24gc2hvdWxkIHRoZSAiZGVmX2VudHJ5Igo+IHBhc3NlZCBpbnRvIHRoaXMgZnVuY3Rpb24gY29u
dGFpbiBhIGJhZCB2YWx1ZSB0aGF0IGNhdXNlcyBncnViX3N0cnRvbCgpIHRvIGdpdmUKPiBhbiBl
cnJvci4KClllcywgeW91IGFyZSByaWdodCB0aGF0IEdSVUJfRVJSX09VVF9PRl9SQU5HRSBjb3Vs
ZCBwYXNzIHRocm91Z2ggdGhlCmZ1bmN0aW9uIGFuZCBjYXVzZSB0aGUgc2FtZSBpc3N1ZSBhcyBs
ZWFrZWQgZ3J1Yl9lcnJuby4gSSdsbCBhZGQgYSBjaGVjawpmb3IgdGhpcyBjYXNlIGluIHRoZSBu
ZXh0IHZlcnNpb24uCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gQWxlYyBCcm93bgo+IAo+ID4gCj4g
PiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gPiAtLS0K
PiA+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA2ICsrKysrKwo+ID4gIDEgZmlsZSBj
aGFuZ2VkLCA2IGluc2VydGlvbnMoKykKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ID4gaW5kZXgg
MjFkNzY3ZjA1Li5kZjI1YjZmYmMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMv
YmxzdWtpLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ID4gQEAgLTE1
MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSAoY29uc3QgY2hhciAqZGVm
X2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRyeSwKPiA+IGludAo+ID4gICAgICByZXR1
cm4gdHJ1ZTsKPiA+IAo+ID4gICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnksICZk
ZWZfZW50cnlfZW5kLCAwKTsKPiA+ICsgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9O
VU1CRVIpCj4gPiArICAgIHsKPiA+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsK
PiA+ICsgICAgICByZXR1cm4gZmFsc2U7Cj4gPiArICAgIH0KPiA+ICsKPiA+ICAgIGlmICgqZGVm
X2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRlZl9pZHggPCAwIHx8IGRlZl9pZHggPiBHUlVCX0lOVF9N
QVgpCj4gPiAgICAgIHJldHVybiBmYWxzZTsKPiA+IAo+ID4gLS0KPiA+IDIuNTEuMQo+ID4gCj4g
PiAKPiA+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4g
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBodHRw
czovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi0KPiA+IGRldmVsX187ISFBQ1dWNU45TTJSVjk5aFEhUFQwN1ZkYVpwQnh3YUlm
b3JOMGlYUkwxT0cydkM2eE9WMlNRNmNnbjVlVlF2SHhHRnBFdHgzYzllTldfQXBUNGltbDZGbm9q
Cj4gPiBGTmpWeGFydkN1MUMkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
