Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McmWk-000471-5F
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 16:40:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McmWi-000467-5d
	for grub-devel@gnu.org; Sun, 16 Aug 2009 16:40:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McmWh-00045f-Bp
	for grub-devel@gnu.org; Sun, 16 Aug 2009 16:40:27 -0400
Received: from [199.232.76.173] (port=34611 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McmWh-00045X-4C
	for grub-devel@gnu.org; Sun, 16 Aug 2009 16:40:27 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:35207)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1McmWg-0003sv-Iy
	for grub-devel@gnu.org; Sun, 16 Aug 2009 16:40:26 -0400
Received: by fg-out-1718.google.com with SMTP id 22so540177fge.7
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 13:40:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=NTc3ZfReKa9bw8B/cckVG7wsF3DeNVAe5aYqDY/BOCk=;
	b=CsH8ZAUrAGeqhupU7HyRAH/BRGlGJJOYjAnEEt5HjM8WaWxhHrbwRUVBLu6MzJacU0
	9fS6TAyswnwRym1S8nrATGhc6YTNjiLxMZ8BZHSoagXW+/ItNRvYVFRSq/0T4hq1WjCn
	ty+eiXjZ8bjVEoBszARGuHAEj4sC5jFlCdDlo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=aRfgzeRXBUqdhV8ds2i7LUgRViCBM4zhIKSanIUC6PuPKU5aez2S0mWAWAB6dxKLty
	n1tz528YwBCGVQA7RrHJoh+J+cT0fZeyr9cGzz+vKyVmh2MvDhO7pmacTYrgHyFYSuN4
	93ja3tTOo595o/kWMEI7AgleN6uHWslxhebe0=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.230.30 with SMTP id c30mr1998569fgh.68.1250455224346; Sun, 
	16 Aug 2009 13:40:24 -0700 (PDT)
In-Reply-To: <d7ead6de0908160859v51f53ee1w90a79b8a3a04c0ec@mail.gmail.com>
References: <a5d587fb0908140704i2674ccf4r3422f5c0ba9aaf24@mail.gmail.com>
	<d7ead6de0908140745m2dfc27cfn1615043e4eddbdb8@mail.gmail.com>
	<a5d587fb0908141544j5a8a81bdxb62cad9cd733f244@mail.gmail.com>
	<d7ead6de0908160859v51f53ee1w90a79b8a3a04c0ec@mail.gmail.com>
Date: Sun, 16 Aug 2009 22:40:24 +0200
X-Google-Sender-Auth: 6148157f60b224ce
Message-ID: <a5d587fb0908161340v71dc9324y6dc17a9dcf8e760@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485e29a4c7468b30471484b24
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minor framebuffer cleanup patches
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 16 Aug 2009 20:40:28 -0000

--001485e29a4c7468b30471484b24
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

2009/8/16 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

> I comitted three patches to branches michal[123] on my git. If
> maintainer confirms it's ok for inclusion (legal reasons) I'll commit
> to mainstream. You can see on my git how Changelog entries for you
> changes should look like

Looking at these changelog entries makes the format quite clear.

> Patch move-memarch-comment.patch is garbled
Sorry, attaching un-garbled patch.

Thanks

Michal

--001485e29a4c7468b30471484b24
Content-Type: text/x-diff; charset=US-ASCII; name="move-memarch-comment.patch"
Content-Disposition: attachment; filename="move-memarch-comment.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyg8fh5u0

ZGlmZiAtLWdpdCBpbmNsdWRlL2dydXZpZGVvX2ZiLmggaW5jbHVkZS9ncnV2aWRlb19mYi5oCmlu
ZGV4IDE3ZGViZDYuLjg1MDk0NmQgMTAwNjQ0Ci0tLSBpbmNsdWRlL2dydWIvdmlkZW9fZmIuaAor
KysgaW5jbHVkZS9ncnViL3ZpZGVvX2ZiLmgKQEAgLTE2LDYgKzE2LDEyIEBACiAgKiAgYWxvbmcg
d2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Lgog
ICovCiAKKy8qIFNQRUNJQUwgTk9URSEKKworICAgLSBJbiB0aGlzIGRyaXZlciB3ZSBhc3N1bWUg
dGhhdCBldmVyeSBtZW1vcnkgY2FuIGJlIGFjY2Vzc2VkIGJ5IHNhbWUgbWVtb3J5CisgICAgIGJ1
cy4gIElmIHRoZXJlIGFyZSBkaWZmZXJlbnQgYWRkcmVzcyBzcGFjZXMgZG8gbm90IHVzZSB0aGlz
IGNvZGUgYXMgYSBiYXNlCisgICAgIGNvZGUgZm9yIG90aGVyIGFyY2hzLiAgKi8KKwogI2lmbmRl
ZiBHUlVCX1ZJREVPX0ZCX0hFQURFUgogI2RlZmluZSBHUlVCX1ZJREVPX0ZCX0hFQURFUgkxCiAK
ZGlmZiAtLWdpdCB2aWRlby9mZmJibGl0LmMgdmlkZW8vZmZiYmxpdC5jCmluZGV4IDViNjEzYmMu
LjcwNWRhODMgMTAwNjQ0Ci0tLSB2aWRlby9mYi9mYmJsaXQuYworKysgdmlkZW8vZmIvZmJibGl0
LmMKQEAgLTE2LDEzICsxNiw3IEBACiAgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUg
PGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgogICovCiAKLS8qIFNQRUNJQUwgTk9URVMh
Ci0KLSAgIFBsZWFzZSBub3RlIGZvbGxvd2luZyB3aGVuIHJlYWRpbmcgdGhlIGNvZGUgYmVsb3c6
Ci0KLSAgIC0gSW4gdGhpcyBkcml2ZXIgd2UgYXNzdW1lIHRoYXQgZXZlcnkgbWVtb3J5IGNhbiBi
ZSBhY2Nlc3NlZCBieSBzYW1lIG1lbW9yeQotICAgYnVzLiAgSWYgdGhlcmUgYXJlIGRpZmZlcmVu
dCBhZGRyZXNzIHNwYWNlcyBkbyBub3QgdXNlIHRoaXMgY29kZSBhcyBhIGJhc2UKLSAgIGNvZGUg
Zm9yIG90aGVyIGFyY2hzLgorLyogU1BFQ0lBTCBOT1RFIQogCiAgICAtIEV2ZXJ5IGZ1bmN0aW9u
IGluIHRoaXMgY29kZSBhc3N1bWVzIHRoYXQgYm91bmRzIGNoZWNraW5nIGhhcyBiZWVuIGRvbmUg
aW4KICAgIHByZXZpb3VzIHBoYXNlIGFuZCB0aGV5IGFyZSBvcHRlZCBvdXQgaW4gaGVyZS4gICov
CmRpZmYgLS1naXQgdmlkZW8vZmZiZmlsbC5jIHZpZGVvL2ZmYmZpbGwuYwppbmRleCBhNGNhN2My
Li5kYmE4Y2ViIDEwMDY0NAotLS0gdmlkZW8vZmIvZmJmaWxsLmMKKysrIHZpZGVvL2ZiL2ZiZmls
bC5jCkBAIC0xNiwxMyArMTYsNyBAQAogICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2Vl
IDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KICAqLwogCi0vKiBTUEVDSUFMIE5PVEVT
IQotCi0gICBQbGVhc2Ugbm90ZSBmb2xsb3dpbmcgd2hlbiByZWFkaW5nIHRoZSBjb2RlIGJlbG93
OgotCi0gICAtIEluIHRoaXMgZHJpdmVyIHdlIGFzc3VtZSB0aGF0IGV2ZXJ5IG1lbW9yeSBjYW4g
YmUgYWNjZXNzZWQgYnkgc2FtZSBtZW1vcnkKLSAgICAgYnVzLiAgSWYgdGhlcmUgYXJlIGRpZmZl
cmVudCBhZGRyZXNzIHNwYWNlcyBkbyBub3QgdXNlIHRoaXMgY29kZSBhcyBhIGJhc2UKLSAgICAg
Y29kZSBmb3Igb3RoZXIgYXJjaHMuCisvKiBTUEVDSUFMIE5PVEUhCiAKICAgIC0gRXZlcnkgZnVu
Y3Rpb24gaW4gdGhpcyBjb2RlIGFzc3VtZXMgdGhhdCBib3VuZHMgY2hlY2tpbmcgaGFzIGJlZW4g
ZG9uZSBpbgogICAgICBwcmV2aW91cyBwaGFzZSBhbmQgdGhleSBhcmUgb3B0ZWQgb3V0IGluIGhl
cmUuICAqLwpkaWZmIC0tZ2l0IHZpZGVvL2ZmYnV0aWwuYyB2aWRlby9mZmJ1dGlsLmMKaW5kZXgg
MWZhNDhlYy4uZGIyOGU5NyAxMDA2NDQKLS0tIHZpZGVvL2ZiL2ZidXRpbC5jCisrKyB2aWRlby9m
Yi9mYnV0aWwuYwpAQCAtMTYsMTMgKzE2LDcgQEAKICAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBu
b3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCiAgKi8KIAotLyogU1BFQ0lB
TCBOT1RFUyEKLQotICAgUGxlYXNlIG5vdGUgZm9sbG93aW5nIHdoZW4gcmVhZGluZyB0aGUgY29k
ZSBiZWxvdzoKLQotICAgLSBJbiB0aGlzIGRyaXZlciB3ZSBhc3N1bWUgdGhhdCBldmVyeSBtZW1v
cnkgY2FuIGJlIGFjY2Vzc2VkIGJ5IHNhbWUgbWVtb3J5Ci0gICAgIGJ1cy4gIElmIHRoZXJlIGFy
ZSBkaWZmZXJlbnQgYWRkcmVzcyBzcGFjZXMgZG8gbm90IHVzZSB0aGlzIGNvZGUgYXMgYSBiYXNl
Ci0gICAgIGNvZGUgZm9yIG90aGVyIGFyY2hzLgorLyogU1BFQ0lBTCBOT1RFIQogCiAgICAtIEV2
ZXJ5IGZ1bmN0aW9uIGluIHRoaXMgY29kZSBhc3N1bWVzIHRoYXQgYm91bmRzIGNoZWNraW5nIGhh
cyBiZWVuIGRvbmUgaW4KICAgICAgcHJldmlvdXMgcGhhc2UgYW5kIHRoZXkgYXJlIG9wdGVkIG91
dCBpbiBoZXJlLiAgKi8K
--001485e29a4c7468b30471484b24--


