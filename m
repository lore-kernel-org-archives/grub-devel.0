Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGvBL-00051E-Su
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 09:28:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGvBH-0004z5-1W
	for grub-devel@gnu.org; Wed, 17 Jun 2009 09:27:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGvBC-0004vY-6z
	for grub-devel@gnu.org; Wed, 17 Jun 2009 09:27:58 -0400
Received: from [199.232.76.173] (port=57628 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGvBB-0004vH-Te
	for grub-devel@gnu.org; Wed, 17 Jun 2009 09:27:54 -0400
Received: from mail-bw0-f213.google.com ([209.85.218.213]:34081)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGvBB-0001uG-DF
	for grub-devel@gnu.org; Wed, 17 Jun 2009 09:27:53 -0400
Received: by bwz9 with SMTP id 9so514702bwz.42
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 06:27:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=EdCd4can7S/duLBBFcOlBxDVypVJ4Nv7N7GpX5qs6Jc=;
	b=iEFOoN11xhI8b28nFXONEtg1ecxv7ZnZdgrl3K2bK0sAftpO6XGpAaNEfBjn0mghqv
	e35hKLeRZUXxLPJaEj1/q10PZU/msn0ulKDLZ6OTHheMe8YNX3+A6pBQMMuamlwGnkvI
	6Njex8Dg5bUqwpG9Xnuc+/PDVoKFvKbbima7I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=F4uuBDlRZpro74dvNS/SWkHvOT3aqUgnJRxi0srZXmh6+iwZBR2nwNpABAK8LmWED5
	7+9Z+Lyza4Wu7Be11Hc8MeAz1ErgKXRTGK8q4Lq2bY260IDINnFMLsBC+bmzk6JEF++k
	d+/6x2no1N/9xOGxBAmOzLt2hQ07acDbBlumQ=
MIME-Version: 1.0
Received: by 10.204.55.199 with SMTP id v7mr128431bkg.141.1245245271231; Wed, 
	17 Jun 2009 06:27:51 -0700 (PDT)
Date: Wed, 17 Jun 2009 15:27:50 +0200
Message-ID: <d7ead6de0906170627w731eeda4mfc938d493da231c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a90c0cd005046c8b4234
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] fix building bug with --enable-grub-emu-usb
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
X-List-Received-Date: Wed, 17 Jun 2009 13:27:59 -0000

--001636c5a90c0cd005046c8b4234
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. This is a fix for problem in subject line. I believe this fix
to be correct and legitimate but as I don't know ruby well could
someone review it? If nobody knows ruby in depth I think we can commit
this even without deep review

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5a90c0cd005046c8b4234
Content-Type: text/x-diff; charset=US-ASCII; name="libusbfix.diff"
Content-Disposition: attachment; filename="libusbfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fw22tqc90

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBmM2U2MzFjLi5jNzUyNmQy
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTIgQEAK
KzIwMDktMDYtMTcgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwor
CUZpeCBsaWJ1c2IKKworCSogTWFrZWZpbGUuaW4gKExJQlVTQik6IG5ldyBtYWNybworCSogZ2Vu
bWsucmIgKFV0aWxpdHkvcHJpbnRfdGFpbCk6IG5ldyBtZXRob2QKKwkoVXRpbGl0eS9ydWxlKTog
dXNlIGludGVybWVkaWFyeSB2YXJpYWJsZSAje3ByZWZpeH1fT0JKRUNUUworCSh0b3AgbGV2ZWwp
OiBjYWxsIHV0aWwucHJpbnRfdGFpbCBhdCB0aGUgZW5kLgorCiAyMDA5LTA2LTE2ICBKYW1lcyBK
YXJ2aXMgIDxKYW1lcy5KYXJ2aXNAZWQuYWMudWs+CiAKIAkqIGNvbW1hbmRzL2hlbHAuYyBHUlVC
X01PRF9JTklUKGVjaG8pOiBGaXggdGhlIGhlbHAgb3V0cHV0IG9mCmRpZmYgLS1naXQgYS9NYWtl
ZmlsZS5pbiBiL01ha2VmaWxlLmluCmluZGV4IGY4MjU2NmEuLmNmYmRmYjggMTAwNjQ0Ci0tLSBh
L01ha2VmaWxlLmluCisrKyBiL01ha2VmaWxlLmluCkBAIC05NSw2ICs5NSw3IEBAIGVuZGlmCiBB
V0sgPSBAQVdLQAogTElCQ1VSU0VTID0gQExJQkNVUlNFU0AKIExJQkxaTyA9IEBMSUJMWk9ACitM
SUJVU0IgPSBATElCVVNCQAogWUFDQyA9IEBZQUNDQAogVU5JRk9OVF9CREYgPSBAVU5JRk9OVF9C
REZACiAKZGlmZiAtLWdpdCBhL2dlbm1rLnJiIGIvZ2VubWsucmIKaW5kZXggMzZmNDAyMC4uMzM1
NmMzZSAxMDA2NDQKLS0tIGEvZ2VubWsucmIKKysrIGIvZ2VubWsucmIKQEAgLTIyMCw2ICsyMjAs
MTMgQEAgY2xhc3MgVXRpbGl0eQogICAgIEBkaXIgPSBkaXIKICAgICBAbmFtZSA9IG5hbWUKICAg
ZW5kCisgIGRlZiBwcmludF90YWlsKCkKKyAgICBwcmVmaXggPSBAbmFtZS50b192YXIKKyAgICBw
cmludCAiI3tAbmFtZX06ICQoI3twcmVmaXh9X0RFUEVOREVOQ0lFUykgJCgje3ByZWZpeH1fT0JK
RUNUUykKKwkkKENDKSAtbyAkQCAkKCN7cHJlZml4fV9PQkpFQ1RTKSAkKExERkxBR1MpICQoI3tw
cmVmaXh9X0xERkxBR1MpCisKKyIKKyAgZW5kCiAgIGF0dHJfcmVhZGVyIDpkaXIsIDpuYW1lCiAK
ICAgZGVmIHJ1bGUoc291cmNlcykKQEAgLTIzNCw5ICsyNDEsNyBAQCBjbGFzcyBVdGlsaXR5CiAK
ICAgICAiQ0xFQU5GSUxFUyArPSAje0BuYW1lfSQoRVhFRVhUKSAje29ianNfc3RyfQogTU9TVExZ
Q0xFQU5GSUxFUyArPSAje2RlcHNfc3RyfQotCi0je0BuYW1lfTogJCgje3ByZWZpeH1fREVQRU5E
RU5DSUVTKSAje29ianNfc3RyfQotCSQoQ0MpIC1vICRAICN7b2Jqc19zdHJ9ICQoTERGTEFHUykg
JCgje3ByZWZpeH1fTERGTEFHUykKKyN7cHJlZml4fV9PQkpFQ1RTICs9ICN7b2Jqc19zdHJ9CiAK
ICIgKyBvYmpzLmNvbGxlY3Rfd2l0aF9pbmRleCBkbyB8b2JqLCBpfAogICAgICAgc3JjID0gc291
cmNlc1tpXQpAQCAtMzkzLDQgKzM5OCw1IEBAIHdoaWxlIGwgPSBnZXRzCiAgIGVuZAogCiBlbmQK
K3V0aWxzLmVhY2gge3x1dGlsfCB1dGlsLnByaW50X3RhaWwoKX0KIAo=
--001636c5a90c0cd005046c8b4234--


