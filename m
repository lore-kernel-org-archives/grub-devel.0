Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NsB6X-0005Mi-A7
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2010 04:29:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NsB6V-0005Kq-C4
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:29:19 -0400
Received: from [140.186.70.92] (port=55853 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NsB6T-0005Je-RB
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:29:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsB6S-0003ic-AU
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:29:17 -0400
Received: from mail-gx0-f217.google.com ([209.85.217.217]:40462)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsB6S-0003iQ-7s
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:29:16 -0400
Received: by gxk9 with SMTP id 9so1093553gxk.8
	for <grub-devel@gnu.org>; Thu, 18 Mar 2010 01:29:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=h/VJpe5B3iUgJXmcX1i3FankpX7V0evrd63yxwCuY3U=;
	b=t0smHzJaL1C/cHockvtQ5NH7n5kTxUxfeDnwXjGRrTbsBQRq/zPRm60PlAVeYgdynl
	Ab9Nqc/GqlKbsY5UwqkaDBcl7MT6GKkMsvayU+cvL62j8bdnu+pNXdUDw29I3b4X5mBA
	c8lWe/IxmBT4H3ZQRP3tyrsojX60Q+cy6vgCM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=UrG066amRkqYavoETHaVMoYr5P+Q+GyZddSjUAI43IxZT23R9Yl/CI6HvkGrjFT1Ir
	CQ0zPocLH7s4Fpt5EOl8GygCblP0fX2rTCMdVeU5x1ylTN6OIBQWgn5Kdtg2TXXst/JZ
	GsDJ6hN+x9AtWtW/Z2smJCoqFqL1YDs+9cTo4=
MIME-Version: 1.0
Received: by 10.101.2.40 with SMTP id e40mr3393042ani.120.1268900955334; Thu, 
	18 Mar 2010 01:29:15 -0700 (PDT)
Date: Thu, 18 Mar 2010 04:29:15 -0400
Message-ID: <c2106971003180129p72b79a9bka9d5656f368d3820@mail.gmail.com>
From: Mario Vazquez <mariovazq@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016368e3073b2aaab04820f0675
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Feature Request: provide easy way to configure background images
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Mar 2010 08:29:19 -0000

--0016368e3073b2aaab04820f0675
Content-Type: text/plain; charset=ISO-8859-1

Grub 1.98 include code in 00_header.in and grub-mkconfig.in to add
theme entries to /boot/grub.cfg, but it does not provide a similar
method for adding background images (wallpapers).

The patch included adds some lines just over GRUB_THEME entriens in
00_header.in to handle the background image.  It will also look for
the image format and insert the module required by it.

I got parts of this patch (code) from somewhere else, but can't remember from.
https://savannah.gnu.org/bugs/index.php?29252

--0016368e3073b2aaab04820f0675
Content-Type: text/x-patch; charset=US-ASCII; name="background-image-in-mkconfig.patch"
Content-Disposition: attachment; 
	filename="background-image-in-mkconfig.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

ZGlmZiAtdXJOIGdydWItMS45OC5vcmlnL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiBncnViLTEu
OTgvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCi0tLSBncnViLTEuOTgub3JpZy91dGlsL2dydWIu
ZC8wMF9oZWFkZXIuaW4JMjAxMC0wMy0xMCAyMDozMDo1Ni4zMTk2MDgzMjUgLTA0MDAKKysrIGdy
dWItMS45OC91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4JMjAxMC0wMy0xMCAyMzowMToyMC44NTY2
MTI3MDEgLTA0MDAKQEAgLTEwNCw2ICsxMDQsMjAgQEAKICAgICB0ZXJtaW5hbCBnZnh0ZXJtCiAg
IGZpCiBFT0YKK2lmIFsgeCRHUlVCX0JBQ0tHUk9VTkQgIT0geCBdICYmIFsgLWYgJEdSVUJfQkFD
S0dST1VORCBdIFwKKwkmJiBpc19wYXRoX3JlYWRhYmxlX2J5X2dydWIgJEdSVUJfQkFDS0dST1VO
RDsgdGhlbgorICAgIGVjaG8gIkZvdW5kIGJhY2tncm91bmQ6ICRHUlVCX0JBQ0tHUk9VTkQiID4m
MgorICAgIGNhc2UgJEdSVUJfQkFDS0dST1VORCBpbiAKKyAgICAgICAgKi5wbmcpICAgICAgICAg
cmVhZGVyPXBuZyA7OworICAgICAgICAqLnRnYSkgICAgICAgICByZWFkZXI9dGdhIDs7CisgICAg
ICAgICouanBnfCouanBlZykgIHJlYWRlcj1qcGVnIDs7CisgICAgZXNhYworICAgIHByZXBhcmVf
Z3J1Yl90b19hY2Nlc3NfZGV2aWNlIGAke2dydWJfcHJvYmV9IC0tdGFyZ2V0PWRldmljZSAkR1JV
Ql9CQUNLR1JPVU5EYCB8IHNlZCAtZSAicy9eLyAgLyIKKyAgICBjYXQgPDwgRU9GCisgIGluc21v
ZCAkcmVhZGVyCisgIGJhY2tncm91bmRfaW1hZ2UgKFwkcm9vdClgbWFrZV9zeXN0ZW1fcGF0aF9y
ZWxhdGl2ZV90b19pdHNfcm9vdCAkR1JVQl9CQUNLR1JPVU5EYAorRU9GCitmaQogaWYgWyB4JEdS
VUJfVEhFTUUgIT0geCBdICYmIFsgLWYgJEdSVUJfVEhFTUUgXSBcCiAJJiYgaXNfcGF0aF9yZWFk
YWJsZV9ieV9ncnViICRHUlVCX1RIRU1FOyB0aGVuCiAgICAgZWNobyAiRm91bmQgdGhlbWU6ICRH
UlVCX1RIRU1FIiA+JjIKZGlmZiAtdXJOIGdydWItMS45OC5vcmlnL3V0aWwvZ3J1Yi1ta2NvbmZp
Zy5pbiBncnViLTEuOTgvdXRpbC9ncnViLW1rY29uZmlnLmluCi0tLSBncnViLTEuOTgub3JpZy91
dGlsL2dydWItbWtjb25maWcuaW4JMjAxMC0wMy0xMCAyMDozMDo1Ni4zMTk2MDgzMjUgLTA0MDAK
KysrIGdydWItMS45OC91dGlsL2dydWItbWtjb25maWcuaW4JMjAxMC0wMy0xMCAyMDozNDowMC42
ODk1ODIyNjEgLTA0MDAKQEAgLTIyMCw2ICsyMjAsNyBAQAogICBHUlVCX0RJU0FCTEVfTElOVVhf
VVVJRCBcCiAgIEdSVUJfRElTQUJMRV9MSU5VWF9SRUNPVkVSWSBcCiAgIEdSVUJfR0ZYTU9ERSBc
CisgIEdSVUJfQkFDS0dST1VORCBcCiAgIEdSVUJfVEhFTUUgXAogICBHUlVCX0dGWFBBWUxPQURf
TElOVVggXAogICBHUlVCX0RJU0FCTEVfT1NfUFJPQkVSIFwK
--0016368e3073b2aaab04820f0675--


