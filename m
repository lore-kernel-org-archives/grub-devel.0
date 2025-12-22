Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98E23E6ADF9
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 22:28:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXoOF-00030J-D9; Mon, 22 Dec 2025 17:28:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1vXo5k-00007i-2G
 for grub-devel@gnu.org; Mon, 22 Dec 2025 17:09:24 -0500
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1vXo5i-0000xD-Cd
 for grub-devel@gnu.org; Mon, 22 Dec 2025 17:09:23 -0500
Received: from [10.71.113.85] (128-79-193-9.hfc.dyn.abo.bbox.fr [128.79.193.9])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 6902E1602BF
 for <grub-devel@gnu.org>; Mon, 22 Dec 2025 21:02:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1766433752; bh=0b/agdgMtXtr91hcvw4Z1k0iFA4AH2MAla8JdmAd8y8=;
 h=Date:To:From:Subject:From;
 b=nwF2Ko9pqkziZWsuAYWFsb1mlhW6zeiT5bvBaSseE5t70umn/3hcjZANJ+kQBzPN2
 c+GbJJlo5uh2BnzU+H0vxHRSiwEDNzdRUyenuHl+xrrwfItemc5XXYJS08VOxJssEk
 NcH72pcnd6sUfvVpEr2gRZgt4P+TNGtu/muEOjt8p1twtEE3jXiepPwEeqFo4LMn6r
 57+Vv/2qlSZOE4AMa56O1r65IMCsm/Ms+bUiDy1JvzXQvtmUlXxP8Inf9y/xmuEYS/
 cq/JojEPMz7XF8yjpNvD87CS0PthsojBKxrTQHCaNzaL1E02mpzpFMUkL2RZWNknID
 CLbNRfuKtaVRw==
Message-ID: <a0728a47-5146-4a59-9635-20ddf8366370@slint.fr>
Date: Mon, 22 Dec 2025 23:09:19 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: grub-install EFI default --bootloader-id derived from os-release is
 undocumented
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
X-Mailman-Approved-At: Mon, 22 Dec 2025 17:28:29 -0500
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

SGVsbG8sCgp3aGlsZSB0ZXN0aW5nIEdSVUIgMi4xNC1yYyBvbiBTbGludCwgSSBub3RpY2VkIGEg
Y2hhbmdlIGluIHRoZSBkZWZhdWx0CmJlaGF2aW9yIG9mIGBncnViLWluc3RhbGxgIG9uIEVGSSBz
eXN0ZW1zIHRoYXQgZG9lcyBub3Qgc2VlbSB0byBiZQpkb2N1bWVudGVkLgoKV2hlbiBgLS1ib290
bG9hZGVyLWlkYCBpcyBub3QgZXhwbGljaXRseSBzcGVjaWZpZWQsIGBncnViLWluc3RhbGxgCm5v
dyBpbnN0YWxscyB0aGUgRUZJIGJpbmFyeSB1bmRlcjoKCkVGSS88SUQ+L2dydWJ4NjQuZWZpCgp3
aGVyZSBgPElEPmAgaXMgdGFrZW4gZnJvbSBgL2V0Yy9vcy1yZWxlYXNlYCAoZS5nLiBJRD1zbGlu
dCksIGkuZS4gdGhlCmJlaGF2aW9yIGlzIGVxdWl2YWxlbnQgdG8gcGFzc2luZyBgLS1ib290bG9h
ZGVyLWlkPTxJRD5gLgoKVGhpcyBiZWhhdmlvciBpcyBwZXJmZWN0bHkgZmluZSBhbmQgYWN0dWFs
bHkgZGVzaXJhYmxlIChpdCBhdm9pZHMKY29sbGlzaW9ucyBpbiBtdWx0aS1ib290IHNldHVwcyks
IGJ1dCBJIGNvdWxkIG5vdCBmaW5kIGl0IGRvY3VtZW50ZWQKaW46CgoqIGBpbmZvIGdydWJgCiog
YG1hbiBncnViLWluc3RhbGxgCiogYGdydWItaW5zdGFsbCAtLWhlbHBgCgpBcyBhIHJlc3VsdCwg
ZGlzdHJpYnV0aW9uIG1haW50YWluZXJzIG9yIHVzZXJzIHVwZ3JhZGluZyBHUlVCIG1heSBiZQpz
dXJwcmlzZWQgYnkgdGhlIGNoYW5nZSBpbiB0aGUgRUZJIGRpcmVjdG9yeSBuYW1lIGlmIHRoZXkg
cmVsaWVkIG9uIHRoZQpwcmV2aW91cyBpbXBsaWNpdCBkZWZhdWx0LgoKSSB0aGluayBpdCB3b3Vs
ZCBiZSBoZWxwZnVsIHRvIGV4cGxpY2l0bHkgZG9jdW1lbnQgdGhpcyBkZWZhdWx0LCBmb3IKZXhh
bXBsZSBpbiBgbWFuIGdydWItaW5zdGFsbGAsIGFsb25nIHRoZSBsaW5lcyBvZjoKCuKAnElmIC0t
Ym9vdGxvYWRlci1pZCBpcyBub3Qgc3BlY2lmaWVkLCBncnViLWluc3RhbGwgdXNlcyB0aGUgb3Bl
cmF0aW5nCnN5c3RlbSBJRCBmcm9tIC9ldGMvb3MtcmVsZWFzZSB3aGVuIGF2YWlsYWJsZS7igJ0K
CklmIHRoaXMgYmVoYXZpb3IgaXMgaW50ZW50aW9uYWwgKHdoaWNoIGl0IGFwcGVhcnMgdG8gYmUp
LCB3b3VsZCB5b3UKYWNjZXB0IGEgZG9jdW1lbnRhdGlvbiB1cGRhdGUsIG9yIHNob3VsZCB0aGlz
IGJlIGRvY3VtZW50ZWQgZWxzZXdoZXJlPwoKVGhhbmsgeW91IGZvciB5b3VyIHdvcmsgb24gR1JV
Qi4KCkJlc3QgcmVnYXJkcywKRGlkaWVyIFNwYWllcgpTbGludCBtYWludGFpbmVyCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
