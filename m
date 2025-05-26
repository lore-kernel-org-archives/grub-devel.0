Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C5B5C54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 14:22:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJvBZ-0002TP-RK; Tue, 27 May 2025 10:21:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jwo@jwo.cz>) id 1uJtyD-0005ym-MN
 for grub-devel@gnu.org; Tue, 27 May 2025 09:03:53 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jwo@jwo.cz>) id 1uJty8-0004l6-HN
 for grub-devel@gnu.org; Tue, 27 May 2025 09:03:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748350616; bh=MhHzI2kL6OQk8DODUsAahCbZMxpVh2wsuuznsYGKsl4=;
 h=From:In-Reply-To:References:Date:Subject:To:Cc:From;
 b=SomYWJdYVT7n4jqT6DTEJ2IjUCPcM8HKOFc+T9PDiWp4B5DnR09qtyBsMv5lcYXO1
 VuPP1ZqKV1tJMuh/vgwiiuoKH1ogilunkFnJGm46/1HFwTLfgNUQ1sQR9+GZ1FePJp
 bRTEP202oiyra55kK8m1WNMNdemP3A9i7GR40loR+bQETz0mEhk78xYD5ky2rVBiwR
 Kyin+ktYCRX/QfPQAgwf0XBmZSPYzEE/2/82HN64Dr0Fm0iO31nhm0ULamzPwkBc9m
 fCYVVs9J2JgUiqrkcrDZ77pi6R4SiG7D2Jgz9rGmKSeVxcMlu0jsp57prNDcAynbQQ
 BeJKfz/mcYenQ==
Received: from gnat.jwo.cz (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1)
 server-digest SHA256) (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id BB0254F5144;
 Tue, 27 May 2025 12:56:56 +0000 (UTC)
Message-Id: <878qmixllx.fsf@jwo.cz>
In-Reply-To: <87plfuz2bb.fsf@gnat.mail-host-address-is-not-set>
References: <87plfuz2bb.fsf@gnat.mail-host-address-is-not-set>
Date: Mon, 26 May 2025 18:21:11 +0200
Subject: [PATCH v2 3/3] Documentation for the --menutitle option
To: grub-devel@gnu.org
MIME-version: 1.0
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=jwo@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DATE_IN_PAST_12_24=1.049,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 27 May 2025 10:21:42 -0400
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
From: =?utf-8?b?SmnFmcOtIOKAmGJpbmRpZmbigJkgV29sa2VyIHZpYSBHcnViLWRldmVs?=
 <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?utf-8?B?SmnFmcOtIOKAmGJpbmRpZmbigJkgV29sa2Vy?= <jwo@jwo.cz>,
 projects@jwo.cz
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LS0tCiBkb2NzL2dydWIudGV4aSB8IDEzICsrKysrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAx
MCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50
ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggMzRiMzQ4NGRjLi41YjVlNDBjNDkgMTAwNjQ0Ci0t
LSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0xODQ1LDcgKzE4NDUs
NyBAQCBkZWZpbml0aW9ucyBkbyBub3QgYWZmZWN0IHRoZSBleGl0IHN0YXR1cyBpbiBAY29kZXsk
P30uICBXaGVuIGV4ZWN1dGVkLCB0aGUKIGV4aXQgc3RhdHVzIG9mIGEgZnVuY3Rpb24gaXMgdGhl
IGV4aXQgc3RhdHVzIG9mIHRoZSBsYXN0IGNvbW1hbmQgZXhlY3V0ZWQgaW4KIHRoZSBib2R5Lgog
Ci1AaXRlbSBtZW51ZW50cnkgQHZhcnt0aXRsZX0gW0BvcHRpb257LS1jbGFzcz1jbGFzc30gQGRv
dHN7fV0gW0BvcHRpb257LS11c2Vycz11c2Vyc31dIFtAb3B0aW9uey0tdW5yZXN0cmljdGVkfV0g
W0BvcHRpb257LS1ob3RrZXk9a2V5fV0gW0BvcHRpb257LS1pZD1pZH1dIEB7IEB2YXJ7Y29tbWFu
ZH07IEBkb3Rze30gQH0KK0BpdGVtIG1lbnVlbnRyeSBAdmFye3RpdGxlfSBbQG9wdGlvbnstLWNs
YXNzPWNsYXNzfSBAZG90c3t9XSBbQG9wdGlvbnstLXVzZXJzPXVzZXJzfV0gW0BvcHRpb257LS11
bnJlc3RyaWN0ZWR9XSBbQG9wdGlvbnstLWhvdGtleT1rZXl9XSBbQG9wdGlvbnstLWlkPWlkfV0g
W0BvcHRpb257LS1tZW51dGl0bGU9dGV4dH1dIEB7IEB2YXJ7Y29tbWFuZH07IEBkb3Rze30gQH0K
IEB4cmVme21lbnVlbnRyeX0uCiBAZW5kIHRhYmxlCiAKQEAgLTYwMzQsNyArNjAzNCw3IEBAIFRo
ZXNlIGNvbW1hbmRzIGNhbiBvbmx5IGJlIHVzZWQgaW4gdGhlIG1lbnU6CiAKIEBkZWZmbiBDb21t
YW5kIG1lbnVlbnRyeSBAdmFye3RpdGxlfSBACiAgW0BvcHRpb257LS1jbGFzcz1jbGFzc30gQGRv
dHN7fV0gW0BvcHRpb257LS11c2Vycz11c2Vyc31dIEAKLSBbQG9wdGlvbnstLXVucmVzdHJpY3Rl
ZH1dIFtAb3B0aW9uey0taG90a2V5PWtleX1dIFtAb3B0aW9uey0taWQ9aWR9XSBACisgW0BvcHRp
b257LS11bnJlc3RyaWN0ZWR9XSBbQG9wdGlvbnstLWhvdGtleT1rZXl9XSBbQG9wdGlvbnstLWlk
PWlkfV0gW0BvcHRpb257LS1tZW51dGl0bGU9dGV4dH1dIEAKICBbQHZhcnthcmd9IEBkb3Rze31d
IEB7IEB2YXJ7Y29tbWFuZH07IEBkb3Rze30gQH0KIFRoaXMgZGVmaW5lcyBhIEdSVUIgbWVudSBl
bnRyeSBuYW1lZCBAdmFye3RpdGxlfS4gIFdoZW4gdGhpcyBlbnRyeSBpcwogc2VsZWN0ZWQgZnJv
bSB0aGUgbWVudSwgR1JVQiB3aWxsIHNldCB0aGUgQHZhcntjaG9zZW59IGVudmlyb25tZW50IHZh
cmlhYmxlCkBAIC02MDYwLDYgKzYwNjAsMTMgQEAgVGhlIEBvcHRpb257LS1pZH0gbWF5IGJlIHVz
ZWQgdG8gYXNzb2NpYXRlIHVuaXF1ZSBpZGVudGlmaWVyIHdpdGggYSBtZW51IGVudHJ5LgogQHZh
cntpZH0gaXMgc3RyaW5nIG9mIEFTQ0lJIGFwaGFudW1lcmljIGNoYXJhY3RlcnMsIHVuZGVyc2Nv
cmUgYW5kIGh5cGhlbgogYW5kIHNob3VsZCBub3Qgc3RhcnQgd2l0aCBhIGRpZ2l0LgogCitUaGUg
QG9wdGlvbnstLW1lbnV0aXRsZX0gY2FuIG92ZXJyaWRlIHRoZSB0ZXh0IGRpc3BsYXllZCBhYm92
ZSB0aGUKK2ZyYW1lIGluIHdoaWNoIHRoZSBtZW51IGlzIHNob3duLiBUaGlzIGlzIHVzZWZ1bCBl
c3BlY2lhbGx5IGZvciB0aGUKK0Bjb21tYW5ke3N1Ym1lbnV9LCB3aGljaCBzaGFyZXMgb3B0aW9u
cyB3aXRoCitAY29tbWFuZHttZW51ZW50cnl9LiBOZXN0ZWQgbWVudXMgd2lsbCBpbmhlcml0IHRo
ZSBtZW51IHRpdGxlLCB1bmxlc3MKK2V4cGxpY2l0bHkgcmVwbGFjZXMuIFVzaW5nIGFuIGVtcHR5
IHN0cmluZyBjYXVzZXMgdGhlIEB2YXJ7dGl0bGV9IG9mCit0aGUgb3B0aW9uIHRvIGJlIHVzZWQg
YXMgdGhlIG1lbnUgdGl0bGUuCisKIEFsbCBvdGhlciBhcmd1bWVudHMgaW5jbHVkaW5nIEB2YXJ7
dGl0bGV9IGFyZSBwYXNzZWQgYXMgcG9zaXRpb25hbCBwYXJhbWV0ZXJzCiB3aGVuIGxpc3Qgb2Yg
Y29tbWFuZHMgaXMgZXhlY3V0ZWQgd2l0aCBAdmFye3RpdGxlfSBhbHdheXMgYXNzaWduZWQgdG8g
QGNvZGV7JDF9LgogQGVuZCBkZWZmbgpAQCAtNjA3MSw3ICs2MDc4LDcgQEAgd2hlbiBsaXN0IG9m
IGNvbW1hbmRzIGlzIGV4ZWN1dGVkIHdpdGggQHZhcnt0aXRsZX0gYWx3YXlzIGFzc2lnbmVkIHRv
IEBjb2RleyQxfS4KIEBkZWZmbiBDb21tYW5kIHN1Ym1lbnUgQHZhcnt0aXRsZX0gQAogIFtAb3B0
aW9uey0tY2xhc3M9Y2xhc3N9IEBkb3Rze31dIFtAb3B0aW9uey0tdXNlcnM9dXNlcnN9XSBACiAg
W0BvcHRpb257LS11bnJlc3RyaWN0ZWR9XSBbQG9wdGlvbnstLWhvdGtleT1rZXl9XSBbQG9wdGlv
bnstLWlkPWlkfV0gQAotIEB7IEB2YXJ7bWVudSBlbnRyaWVzfSBAZG90c3t9IEB9CisgW0BvcHRp
b257LS1tZW51dGl0bGU9dGV4dH1dIEB7IEB2YXJ7bWVudSBlbnRyaWVzfSBAZG90c3t9IEB9CiBU
aGlzIGRlZmluZXMgYSBzdWJtZW51LiAgQW4gZW50cnkgY2FsbGVkIEB2YXJ7dGl0bGV9IHdpbGwg
YmUgYWRkZWQgdG8gdGhlCiBtZW51OyB3aGVuIHRoYXQgZW50cnkgaXMgc2VsZWN0ZWQsIGEgbmV3
IG1lbnUgd2lsbCBiZSBkaXNwbGF5ZWQgc2hvd2luZyBhbGwKIHRoZSBlbnRyaWVzIHdpdGhpbiB0
aGlzIHN1Ym1lbnUuCi0tIAoyLjQ1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
