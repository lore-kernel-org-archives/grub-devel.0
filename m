Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28403E6F07C
	for <grub-devel@archiver.kernel.org>; Tue, 23 Dec 2025 10:01:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXzCq-0001X3-70; Tue, 23 Dec 2025 05:01:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1vXzCo-0001Wi-JG
 for grub-devel@gnu.org; Tue, 23 Dec 2025 05:01:26 -0500
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1vXzCm-00070Y-Vh
 for grub-devel@gnu.org; Tue, 23 Dec 2025 05:01:26 -0500
Received: from [10.71.113.21] (static-176-183-134-0.ncc.abo.bbox.fr
 [176.183.134.0])
 by darkstar.slint.fr (Postfix) with ESMTPSA id E8C4B1602D6
 for <grub-devel@gnu.org>; Tue, 23 Dec 2025 08:54:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1766476475; bh=FbZYcO3l/M+OiO9r9LrYpw5XPh8X/ZvGm0XyyCZbIS4=;
 h=Date:Subject:From:To:References:In-Reply-To:From;
 b=Ygm+pmpvmkJPfDu7LIjkt/E0x9EQDxNYveHngSezMGUtEqlcBoGwlRA44gk9CPPvl
 QarwQYZsk+XfJIBbdTqNmTXOKQ9fC8PtdMrYyN0UZ+45EUo5RRvebYJxBduJV1sngN
 E0Xo0rBj1/hS+D4hHENgUJ+46lduV7a5a9LfhKwpqbsX0l1R2LMuIbGLGZm6UcSXls
 DOKOQ2jLf5K2R/CwHFUXeFqQ4EBiwC3NSLCEoCjdNMRCje5+0fnDrsbLT+5wqWlnEs
 kqa51wdu5v0mZU9t1X1ZEvurMi7+9sAdJQPSnBGxj7JpWo9KhivHOxFoYOuCr/jdfU
 rCqo0/PLFEMag==
Message-ID: <511de9fe-c03c-4d72-b95c-8d0bc08c12ab@slint.fr>
Date: Tue, 23 Dec 2025 11:01:22 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: grub-install EFI default --bootloader-id derived from os-release
 is undocumented
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <a0728a47-5146-4a59-9635-20ddf8366370@slint.fr>
Content-Language: en-US
Autocrypt: addr=didier@slint.fr; keydata=
 xsBNBFY6fG8BCADH4Hf/OaE2MwXRFMrU/9oDd+YPqR/wkhmIv0veDio84fsWA5qMz1De7TEv
 dNuxIVYTznuVOd/9lpdfxQ1KV9rgD7yoBPLmjbQA1vVjB+1QylIQUV0B9AYFUsxZP32Ic2pg
 TS3US/WiZyx+/jS50ri4kvT9iDtIEu7WBWFr8YMOoq3oLkHI8Y7gBG0WsK9XYN09glhtI+bA
 jLPr/ezwEg5M3FDb4U7XFq7GcA6EEzanKMAOHdZl3lta7dv5gpgdj+38j5jPfV1cJW+J1fha
 63X72xxXGs7V6J7NGpnW7SAKfTAMXsPXZwwGIuqMQs1Z89I+2ZPJPOoV8zMncTsWzHStABEB
 AAHNH0RpZGllciBTcGFpZXIgPGRpZGllckBzbGludC5mcj7CwHkEEwEKACMCGwMHCwkIBwMC
 AQYVCAIJCgsEFgIDAQIeAQIXgAUCYZVPGAAKCRDVAgLvYMA+6pOxCADB2pKmm/LgncWREzob
 Z6M+RsvgzvGS/48ik/E/TH2KyPO/hn+Fzbj4MmMwQdqz5YPfdBmkcM7WyDzkPaukzfS8QUvl
 VKyWQ92pqpbI/JUeShI+DLMKV7LZxiPinMBuKmpyLdpxuhk08g2+6F8X6ztbl8mbXQy5jcIZ
 zKQ442N0D4wnn8VXM0tb0uonmqc6ly7dcmkQ/GI7Q0tF/hkn4n3g1Lh6+K1jBqEIC9vn/c6X
 yf67ec+CwbE0GtgVM1FR1R0J1y/6vkYWr7gZHhnzgwKr6k1wzCGkVUyCSpFwB2oeANT9c0qP
 rgn4YjoYQIHS3vMWd630vRyOfqwetWXmVjPxzsBNBFY6fG8BCACqDQKHSw0ElDkwPPpNguL0
 ujOyygO30xlLyfW9pWOEycHSLhLzvDTlFkvr5IxvyCDBIFBdzpkeQqh1+ZxrFliwWyj+9/ro
 JlIjxeAyNs2xQZ7tQM6K5xtbUs8O5YtkCCO3OegAiLgmzzgxes79Qy+V3ciKbl+vrsNu7T9r
 o3zZhyinci1eOCcKEtXFPQW5P4woB+6+JheN9pIiDkjojmdC+xkvDadP7kJYKp19Itys/CbN
 vxEoOLsgeJhsZSmNU2QNhXkLfr7+AC99fb/c5ZDTNPRBqgLJCp+gTxn1QVJrAbq2OP3refmS
 RxdA3yUDMjxEeHwDNZJL9aEtTDlTzPk5ABEBAAHCwF8EGAEKAAkCGwwFAmGVT44ACgkQ1QIC
 72DAPuqjhwgApl0pdNIrbU+8Hn0mr3CTEXxPaTbAU2bYFPDiBaEvXsBGoz8xJ6EZQnywbC7o
 l5wFtVT08LKDewLHaL78zS+Q8rv5sNmWwzMAaipFtZg67e/rU3V5tw4E12nUghyMzQpngUur
 lZPMFlB9IZN9681cXuv2sZzAZlR2+3PsSAftpPQxReoSC7hj3dfiCiAis19G3A184HClA5MB
 I5heGinSz7R/AXhkiej8HZZzz9ZPkS7aeL8HsZKqCwZvViutbGmpm+V70JnbRAHLFjYb+Se3
 rdUWWAXcca4Ry8HCLTo5iK9xCTQh5gEuJ7ROdOXeY4SvMiqWjYhlrsR0qhTv9q/gfg==
In-Reply-To: <a0728a47-5146-4a59-9635-20ddf8366370@slint.fr>
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Didier Spaier via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Didier Spaier <didier@slint.fr>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWZ0ZXIgbW9yZSB0ZXN0aW5nIGl0IGxvb2tzIGxpa2UgIEkgd2FzIHBsYW4gd3JvbmcsIDxJRD4g
aXMganVzdCB0aGUgdmFsdWUgb2YKR1JVQl9ESVNUUklCVVRPUiBhcyBmb3VuZCBpbiAvZXRjL2Rl
ZmF1bHQvZ3J1YiBwdXQgaW4gbG93ZXIgY2FzZSBsZXR0ZXJzLgoKRGlkaWVyCgpPbiAxMi8yMi8y
NSAyMzowOSwgRGlkaWVyIFNwYWllciB3cm90ZToKPiBIZWxsbywKPiAKPiB3aGlsZSB0ZXN0aW5n
IEdSVUIgMi4xNC1yYyBvbiBTbGludCwgSSBub3RpY2VkIGEgY2hhbmdlIGluIHRoZSBkZWZhdWx0
Cj4gYmVoYXZpb3Igb2YgYGdydWItaW5zdGFsbGAgb24gRUZJIHN5c3RlbXMgdGhhdCBkb2VzIG5v
dCBzZWVtIHRvIGJlCj4gZG9jdW1lbnRlZC4KPiAKPiBXaGVuIGAtLWJvb3Rsb2FkZXItaWRgIGlz
IG5vdCBleHBsaWNpdGx5IHNwZWNpZmllZCwgYGdydWItaW5zdGFsbGAKPiBub3cgaW5zdGFsbHMg
dGhlIEVGSSBiaW5hcnkgdW5kZXI6Cj4gCj4gRUZJLzxJRD4vZ3J1Yng2NC5lZmkKPiAKPiB3aGVy
ZSBgPElEPmAgaXMgdGFrZW4gZnJvbSBgL2V0Yy9vcy1yZWxlYXNlYCAoZS5nLiBJRD1zbGludCks
IGkuZS4gdGhlCj4gYmVoYXZpb3IgaXMgZXF1aXZhbGVudCB0byBwYXNzaW5nIGAtLWJvb3Rsb2Fk
ZXItaWQ9PElEPmAuCj4gCj4gVGhpcyBiZWhhdmlvciBpcyBwZXJmZWN0bHkgZmluZSBhbmQgYWN0
dWFsbHkgZGVzaXJhYmxlIChpdCBhdm9pZHMKPiBjb2xsaXNpb25zIGluIG11bHRpLWJvb3Qgc2V0
dXBzKSwgYnV0IEkgY291bGQgbm90IGZpbmQgaXQgZG9jdW1lbnRlZAo+IGluOgo+IAo+ICogYGlu
Zm8gZ3J1YmAKPiAqIGBtYW4gZ3J1Yi1pbnN0YWxsYAo+ICogYGdydWItaW5zdGFsbCAtLWhlbHBg
Cj4gCj4gQXMgYSByZXN1bHQsIGRpc3RyaWJ1dGlvbiBtYWludGFpbmVycyBvciB1c2VycyB1cGdy
YWRpbmcgR1JVQiBtYXkgYmUKPiBzdXJwcmlzZWQgYnkgdGhlIGNoYW5nZSBpbiB0aGUgRUZJIGRp
cmVjdG9yeSBuYW1lIGlmIHRoZXkgcmVsaWVkIG9uIHRoZQo+IHByZXZpb3VzIGltcGxpY2l0IGRl
ZmF1bHQuCj4gCj4gSSB0aGluayBpdCB3b3VsZCBiZSBoZWxwZnVsIHRvIGV4cGxpY2l0bHkgZG9j
dW1lbnQgdGhpcyBkZWZhdWx0LCBmb3IKPiBleGFtcGxlIGluIGBtYW4gZ3J1Yi1pbnN0YWxsYCwg
YWxvbmcgdGhlIGxpbmVzIG9mOgo+IAo+IOKAnElmIC0tYm9vdGxvYWRlci1pZCBpcyBub3Qgc3Bl
Y2lmaWVkLCBncnViLWluc3RhbGwgdXNlcyB0aGUgb3BlcmF0aW5nCj4gc3lzdGVtIElEIGZyb20g
L2V0Yy9vcy1yZWxlYXNlIHdoZW4gYXZhaWxhYmxlLuKAnQo+IAo+IElmIHRoaXMgYmVoYXZpb3Ig
aXMgaW50ZW50aW9uYWwgKHdoaWNoIGl0IGFwcGVhcnMgdG8gYmUpLCB3b3VsZCB5b3UKPiBhY2Nl
cHQgYSBkb2N1bWVudGF0aW9uIHVwZGF0ZSwgb3Igc2hvdWxkIHRoaXMgYmUgZG9jdW1lbnRlZCBl
bHNld2hlcmU/Cj4gCj4gVGhhbmsgeW91IGZvciB5b3VyIHdvcmsgb24gR1JVQi4KPiAKPiBCZXN0
IHJlZ2FyZHMsCj4gRGlkaWVyIFNwYWllcgo+IFNsaW50IG1haW50YWluZXIKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
