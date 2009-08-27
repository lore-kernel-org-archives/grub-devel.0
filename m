Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgaKm-0007iO-EN
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2009 04:27:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgaKj-0007h4-RT
	for grub-devel@gnu.org; Thu, 27 Aug 2009 04:27:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgaKg-0007ex-2v
	for grub-devel@gnu.org; Thu, 27 Aug 2009 04:27:49 -0400
Received: from [199.232.76.173] (port=38555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgaKf-0007er-OT
	for grub-devel@gnu.org; Thu, 27 Aug 2009 04:27:45 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:59297)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MgaKf-00010P-7y
	for grub-devel@gnu.org; Thu, 27 Aug 2009 04:27:45 -0400
Received: by pxi6 with SMTP id 6so962935pxi.27
	for <grub-devel@gnu.org>; Thu, 27 Aug 2009 01:27:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=FzOC87uA3v1u042BB4LDck4FT+7+Qoi4lYjx41fRTk8=;
	b=WFsabcFxEb6w1LOOqnFHhNy1zc5t3YvCtxuCQeA0a96SWmnJmCB6pTtETydSW7qyZm
	Dx2st0bpil4bUEzM5m3LWtQ4MV8qpaMqYJZR4+3yEy5CLsgfTRiIIMkqMdClJqR5EYYw
	dG/qnNqQ4/8yrbGebuhersAVXOa0z7pFyN/i0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=h4D+gVc+JKjqkkTEnT+VDFK908jJpbTr0a66vIjAwFOU3e6VYw/kQptUJfGz9Oqcl9
	YI3fE0rxBitn315mK6UBcrNmL+JgfT3P3Pl1OA1GzSxUeCHYraMxigJzKHDBpqqt4H6s
	gil2SYP+ypdnuexUzeQTGJwqwoOUeRHgLg0zI=
MIME-Version: 1.0
Received: by 10.141.44.17 with SMTP id w17mr1481170rvj.67.1251361664365; Thu, 
	27 Aug 2009 01:27:44 -0700 (PDT)
Date: Thu, 27 Aug 2009 16:27:44 +0800
Message-ID: <ca0f59980908270127o62d8d037l4c627d6abcff108d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd152807d741f04721b57ce
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Detect endian in cpio fs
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
X-List-Received-Date: Thu, 27 Aug 2009 08:27:50 -0000

--000e0cd152807d741f04721b57ce
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

This patch allows to access big/little endian cpio archive from
big/little endian machine.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/

--000e0cd152807d741f04721b57ce
Content-Type: text/x-diff; charset=US-ASCII; name="cpio.diff"
Content-Disposition: attachment; filename="cpio.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyv8gnch0

ZGlmZiAtLWdpdCBhL2ZzL2NwaW8uYyBiL2ZzL2NwaW8uYwppbmRleCAxZWM0ZWJlLi4yYWZmYTJl
IDEwMDY0NAotLS0gYS9mcy9jcGlvLmMKKysrIGIvZnMvY3Bpby5jCkBAIC03Niw2ICs3NiwyMiBA
QCBzdHJ1Y3QgZ3J1Yl9jcGlvX2RhdGEKIAogc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7CiAKKyNp
Zm5kZWYgTU9ERV9VU1RBUgorCitzdGF0aWMgdm9pZAorZ3J1Yl9jcGlvX2NvbnZlcnRfaGVhZGVy
IChzdHJ1Y3QgaGVhZCAqaGVhZCkKK3sKKyAgaWYgKGhlYWQtPm1hZ2ljICE9IE1BR0lDX0JDUElP
KQorICAgIHsKKyAgICAgIGhlYWQtPm1hZ2ljID0gZ3J1Yl9zd2FwX2J5dGVzMTYgKGhlYWQtPm1h
Z2ljKTsKKyAgICAgIGhlYWQtPm5hbWVzaXplID0gZ3J1Yl9zd2FwX2J5dGVzMTYgKGhlYWQtPm5h
bWVzaXplKTsKKyAgICAgIGhlYWQtPmZpbGVzaXplXzEgPSBncnViX3N3YXBfYnl0ZXMxNiAoaGVh
ZC0+ZmlsZXNpemVfMSk7CisgICAgICBoZWFkLT5maWxlc2l6ZV8yID0gZ3J1Yl9zd2FwX2J5dGVz
MTYgKGhlYWQtPmZpbGVzaXplXzIpOworICAgIH0KK30KKworI2VuZGlmCisKIHN0YXRpYyBncnVi
X2Vycl90CiBncnViX2NwaW9fZmluZF9maWxlIChzdHJ1Y3QgZ3J1Yl9jcGlvX2RhdGEgKmRhdGEs
IGNoYXIgKipuYW1lLAogCQkgICAgIGdydWJfdWludDMyX3QgKiBvZnMpCkBAIC04Niw2ICsxMDIs
NyBAQCBncnViX2NwaW9fZmluZF9maWxlIChzdHJ1Y3QgZ3J1Yl9jcGlvX2RhdGEgKmRhdGEsIGNo
YXIgKipuYW1lLAogICAgICAgaWYgKGdydWJfZGlza19yZWFkCiAJICAoZGF0YS0+ZGlzaywgMCwg
ZGF0YS0+aG9mcywgc2l6ZW9mIChoZCksICZoZCkpCiAJcmV0dXJuIGdydWJfZXJybm87CisgICAg
ICBncnViX2NwaW9fY29udmVydF9oZWFkZXIgKCZoZCk7CiAKICAgICAgIGlmIChoZC5tYWdpYyAh
PSBNQUdJQ19CQ1BJTykKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAiSW52
YWxpZCBjcGlvIGFyY2hpdmUiKTsKQEAgLTE1Myw2ICsxNzAsNyBAQCBncnViX2NwaW9fbW91bnQg
KGdydWJfZGlza190IGRpc2spCiAgICAgZ290byBmYWlsOwogCiAjaWZuZGVmIE1PREVfVVNUQVIK
KyAgZ3J1Yl9jcGlvX2NvbnZlcnRfaGVhZGVyICgmaGQpOyAgCiAgIGlmIChoZC5tYWdpYyAhPSBN
QUdJQ19CQ1BJTykKICNlbHNlCiAgIGlmIChncnViX21lbWNtcCAoaGQubWFnaWMsIE1BR0lDX1VT
VEFSLAo=
--000e0cd152807d741f04721b57ce--


