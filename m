Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5xmd-0007ts-1N
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2009 03:33:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5xma-0007sF-GX
	for grub-devel@gnu.org; Thu, 05 Nov 2009 03:33:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5xmV-0007na-S5
	for grub-devel@gnu.org; Thu, 05 Nov 2009 03:33:27 -0500
Received: from [199.232.76.173] (port=60235 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5xmV-0007nX-Lp
	for grub-devel@gnu.org; Thu, 05 Nov 2009 03:33:23 -0500
Received: from mail-px0-f183.google.com ([209.85.216.183]:33165)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N5xmV-00073H-9R
	for grub-devel@gnu.org; Thu, 05 Nov 2009 03:33:23 -0500
Received: by pxi13 with SMTP id 13so1430462pxi.28
	for <grub-devel@gnu.org>; Thu, 05 Nov 2009 00:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=zNLz0qiS6zqxIt2Kq8S6PQOEaD2B4Wc2WZwyRag8Upg=;
	b=i4MqEZ/X6DvsqLud07BmHjO1mD8aVBA5r78v0h04G4Zm69dlc14dMz8sr4yMCeZkfw
	/n6eV0vYSfkcWrkBSF7X3RSDqMuNMryVfLHTatCYqfgJ9UtD8SCKwzXLIEPyx3gx+Nj7
	/m9hl1ULJ0bEsVLOTtDqpercyb4c81bCu/lpc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=J8Qtt2Jr8i0Y55j/2B9N5v/haRgHsU56nswjlXRsWIhtNqgIO3ylOb5+5S2bovp+OI
	0RKNlgHDUH9YsxzFzfkPDrdPKUdN3wEYRHNWiGsJ78ZJYum87cZlK6PDxmr12+7wPfDA
	oFX6VIQs8qAbHKrEu62EgDsRp7/ddG58E6RM4=
MIME-Version: 1.0
Received: by 10.142.9.39 with SMTP id 39mr297568wfi.115.1257410001567; Thu, 05 
	Nov 2009 00:33:21 -0800 (PST)
Date: Thu, 5 Nov 2009 14:03:21 +0530
Message-ID: <d019d53c0911050033l3e74b3cfs42c0cea51fc1e396@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502b45f7b00a104779b947c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: bug in parsing escaped characters in dquoted string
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
X-List-Received-Date: Thu, 05 Nov 2009 08:33:28 -0000

--00504502b45f7b00a104779b947c
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Current parsers (rescue-mode and sh-mode) parses don't seem to handle
escape characters in double quoted strings like the way bash does.
For example, in bash

echo "\""

prints single double quote character with escape processing and

echo "\a"

prints two characters without escape processing.


But grub parsers are not handling the first case.  Attached patch
fixes this issue.



thanks,
-- 
bvk-chaitanya

--00504502b45f7b00a104779b947c
Content-Type: application/octet-stream; 
	name="escaped-dquote-in-dquote-string.patch"
Content-Disposition: attachment; 
	filename="escaped-dquote-in-dquote-string.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1n9cnn40

SW5kZXg6IGtlcm4vcGFyc2VyLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0ga2Vybi9wYXJzZXIuYwkocmV2aXNp
b24gMjY4MikKKysrIGtlcm4vcGFyc2VyLmMJKHdvcmtpbmcgY29weSkKQEAgLTM5LDcgKzM5LDEw
IEBACiAKICAgeyBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsIEdSVUJfUEFSU0VSX1NUQVRFX1RF
WFQsICdcIicsIDB9LAogICB7IEdSVUJfUEFSU0VSX1NUQVRFX0RRVU9URSwgR1JVQl9QQVJTRVJf
U1RBVEVfUVZBUiwgJyQnLCAwfSwKKyAgeyBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsIEdSVUJf
UEFSU0VSX1NUQVRFX0RRRVNDLCAnXFwnLCAxfSwKIAorICB7IEdSVUJfUEFSU0VSX1NUQVRFX0RR
RVNDLCBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsIDAsIDF9LAorCiAgIHsgR1JVQl9QQVJTRVJf
U1RBVEVfVkFSLCBHUlVCX1BBUlNFUl9TVEFURV9WQVJOQU1FMiwgJ3snLCAwfSwKICAgeyBHUlVC
X1BBUlNFUl9TVEFURV9WQVIsIEdSVUJfUEFSU0VSX1NUQVRFX1ZBUk5BTUUsIDAsIDF9LAogICB7
IEdSVUJfUEFSU0VSX1NUQVRFX1ZBUk5BTUUsIEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQsICcgJywg
MX0sCkBAIC0xODIsNiArMTg1LDE0IEBACiAJCSAgICAgICgqYXJnYykrKzsKIAkJICAgIH0KIAkJ
fQorCSAgICAgIGVsc2UgaWYgKHN0YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX0RRRVNDCisJCSAg
ICAgICAmJiBuZXdzdGF0ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUgJiYgdXNlID09ICci
JykKKwkJeworCQkgIC8qIElmIGVzY2FwZWQgZG91YmxlIHF1b3RlIGluIGRvdWJsZSBxdW90ZWQg
c3RyaW5nCisJCSAgICAgaXMgZm91bmQsIG92ZXJ3cml0ZSBpdCBvbiBiYWNrc2xhc2ggY2hhcmFj
dGVyIGF0CisJCSAgICAgdG9wLiAgKi8KKwkJICAqKGJwIC0gMSkgPSB1c2U7CisJCX0KIAkgICAg
ICBlbHNlIGlmICh1c2UpCiAJCSooYnArKykgPSB1c2U7CiAJICAgIH0KSW5kZXg6IGluY2x1ZGUv
Z3J1Yi9wYXJzZXIuaAo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09Ci0tLSBpbmNsdWRlL2dydWIvcGFyc2VyLmgJKHJldmlz
aW9uIDI2ODIpCisrKyBpbmNsdWRlL2dydWIvcGFyc2VyLmgJKHdvcmtpbmcgY29weSkKQEAgLTI5
LDYgKzI5LDcgQEAKICAgewogICAgIEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQgPSAxLAogICAgIEdS
VUJfUEFSU0VSX1NUQVRFX0VTQywKKyAgICBHUlVCX1BBUlNFUl9TVEFURV9EUUVTQywKICAgICBH
UlVCX1BBUlNFUl9TVEFURV9RVU9URSwKICAgICBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsCiAg
ICAgR1JVQl9QQVJTRVJfU1RBVEVfVkFSLApJbmRleDogc2NyaXB0L3NoL2xleGVyLmMKPT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PQotLS0gc2NyaXB0L3NoL2xleGVyLmMJKHJldmlzaW9uIDI2ODIpCisrKyBzY3JpcHQvc2gv
bGV4ZXIuYwkod29ya2luZyBjb3B5KQpAQCAtMjk4LDYgKzI5OCwxMyBAQAogCQkgIGlmIChicmVh
a291dCkKIAkJICAgIGJyZWFrOwogCQl9CisJICAgICAgLyogSWYgZXNjYXBlZCBkb3VibGUgcXVv
dGUgaW4gZG91YmxlIHF1b3RlZCBzdHJpbmcgaXMKKwkJIGZvdW5kLCByZW1vdmUgYmFja3NsYXNo
IGNoYXJhY3RlciBmcm9tIHRvcC4gICovCisJICAgICAgZWxzZSBpZiAobmV3c3RhdGUgPT0gR1JV
Ql9QQVJTRVJfU1RBVEVfRFFVT1RFCisJCSAgICAgICAmJiBzdGF0ZS0+c3RhdGUgPT0gR1JVQl9Q
QVJTRVJfU1RBVEVfRFFFU0MgJiYgdXNlID09ICciJykKKwkJeworCQkgIGJ1ZnBvcy0tOworCQl9
CiAKIAkgICAgICBpZiAodXNlKQogCQl7Cg==
--00504502b45f7b00a104779b947c--


