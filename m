Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 823E7C021AA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Feb 2025 12:49:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkjVZ-0008Hx-Gg; Wed, 19 Feb 2025 07:48:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1tkjVU-0008D0-He
 for grub-devel@gnu.org; Wed, 19 Feb 2025 07:48:54 -0500
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1tkjVS-0003Wn-Kz
 for grub-devel@gnu.org; Wed, 19 Feb 2025 07:48:52 -0500
Received: from [192.168.1.186] (212-194-64-62.abo.bbox.fr [212.194.64.62])
 by darkstar.slint.fr (Postfix) with ESMTPSA id EF5426261D;
 Wed, 19 Feb 2025 12:47:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1739965666; bh=U9npQiHRRW38a+NtEU6YHQyG9FWBltD21Wi/EaH3RVo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=Grj7IRjVI/+pZIsrKNg+elSPOnxU08l4BlHb71GZDKkbHV8E9mkDAapQP02hPPGW3
 RCCgX3zEvgBSpItpFZdy4/doEsSryk+unU+7s6aKutXlUabdh6q9l8fNHMU9qfBHUw
 qKeYzVK/a0mzAX5JY4htNiha5b9iMKYrqUyLw/g7OdHJGNv8NPpNQDtjosxtu4h5Kb
 fHGaxQ9Fa0UzipLvojk5sWnuKW0YAQx2Fug82Sw++roi/KYapKqVrJQxTXoeA74zaZ
 v1gC4hjSWmFiDxqLOlERGjMIa9HdUXb33vd2fs4SaK9EUfwQUtRTxC+uhT53x/fZLs
 8yI2S7jLt5ZAw==
Message-ID: <8d6c9569-6fcb-4ca7-96c3-00958e4bd85c@slint.fr>
Date: Wed, 19 Feb 2025 13:48:15 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <c0641ba4-a20f-4276-a4f5-19c2e4f2272a@slint.fr>
 <Z7XIriA8BbIe/fWb@tomti.i.net-space.pl>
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
In-Reply-To: <Z7XIriA8BbIe/fWb@tomti.i.net-space.pl>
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
Cc: Didier Spaier <didier@slint.fr>, Daniel Kiper <daniel.kiper@oracle.com>,
 alec.r.brown@oracle.com, b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com,
 jonathanbaror@gmail.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, nils@langius.de, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpPbiAxOS8wMi8yMDI1IDEyOjAzLCBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwgd3Jv
dGU6Cj4gSGkgRGlkaWVyLAo+IAo+IE9uIFR1ZSwgRmViIDE4LCAyMDI1IGF0IDA3OjMzOjAzUE0g
KzAwMDAsIERpZGllciBTcGFpZXIgd3JvdGU6Cj4+IEhpIERhbmllbCBhbmQgYWxsLAo+Pgo+PiBz
b3JyeSBmb3IgdG9wIHBvc3RpbmcgYnV0IHRoaXMgaXMgYSBxdWVzdGlvbiBhbmQgYSByZXF1ZXN0
LCBub3QgYSBjb21tZW50Lgo+Pgo+PiBtYWludGFpbmluZyBhIGRpc3RyaWJ1dGlvbiBhbG9uZSBJ
IGNhbid0IGFmZm9yZCB0byBjYXJyeSBhcyBtYW55IHBhdGNoZXMgYXMKPj4gRGViaWFuLCBzbzog
Y291bGQgcGxlYXNlIG1lbnRpb24gdGhlIGNvbW1pdCB0byB3aGljaCBjaGVja291dCB3aGVuIGFs
bCB0aGVzZQo+PiBwYXRjaGVzIHdpbGwgYmUgYXBwbGllZCB1cHN0cmVhbT8KPiAKPiBBcyBJIHNh
aWQgaW4gdGhlIGVtYWlsLCBhbGwgcGF0Y2hlcyBhcmUgImluIHRoZSBHUlVCMiBnaXQgcmVwb3Np
dG9yeSIuLi4KCk1heWJlIEkgbmVlZCBiZXR0ZXIgZ2xhc3Nlcy4uLgoKVGhhbmtzIGFuZCBzb3Jy
eSBmb3IgdGhlIG5vaXNlLgoKRGlkaWVyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
