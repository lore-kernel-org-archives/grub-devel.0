Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfBl2-0006MR-7J
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 08:01:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfBl0-0006Ke-4M
	for grub-devel@gnu.org; Sun, 23 Aug 2009 08:01:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfBkz-0006Jg-Gh
	for grub-devel@gnu.org; Sun, 23 Aug 2009 08:01:09 -0400
Received: from [199.232.76.173] (port=60599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfBky-0006JA-N8
	for grub-devel@gnu.org; Sun, 23 Aug 2009 08:01:09 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:62373)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfBky-0007Cm-7U
	for grub-devel@gnu.org; Sun, 23 Aug 2009 08:01:08 -0400
Received: by ey-out-1920.google.com with SMTP id 5so500197eyb.24
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 05:01:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=qy62aB1CZuqK/gxfr/fqzJLdOTaU322ecJjSwJsm49I=;
	b=cbqg7FsrrG2dHHOUU6Oi95FAytgUCnXX+eK7LMvIXt8kBikrZOK7dCtFOLlvCu8XE0
	I6RMFDczwzB40o30foQ+wT7z6Rmw5X9NdYAg2f6JHjykk3GuQCdlWrsK8HzhZBmb0Wqm
	q0mfGdzmQIatFCsNf4Cd7aqo8mzHFvuIMUhDA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=nKDlcjZKsn8cHBs8+iJYZ4q+MsOVm7yZPhmedB6KQt64R46hvjDtbAvhRwpX6FcIvg
	DKvBfO2rKd/sstYHMfkzkl2jgZISQJdvYz4khvEByIvz2bdn5h+HXjyXDFr/IGAG3Mx2
	IqdKVQUDBX3I9IqNO/5T64wP3Qgjd4A9f1Mws=
MIME-Version: 1.0
Received: by 10.210.17.14 with SMTP id 14mr3553343ebq.11.1251028866970; Sun, 
	23 Aug 2009 05:01:06 -0700 (PDT)
Date: Sun, 23 Aug 2009 14:01:06 +0200
Message-ID: <d7ead6de0908230501y6d140cb0y1d9bdc8f24bd43c4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174be6ea3832e40471cddb55
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] NetBSD64 support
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
X-List-Received-Date: Sun, 23 Aug 2009 12:01:10 -0000

--0015174be6ea3832e40471cddb55
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015174be6ea3832e40471cddb55
Content-Type: text/plain; charset=US-ASCII; name="netbsd64.diff"
Content-Disposition: attachment; filename="netbsd64.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fypqa4kl0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA2Y2YxMWE2Li42YzM2OTAx
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTIgQEAK
IDIwMDktMDgtMjMgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CVN1cHBvcnQgZm9yIDY0LWJpdCBOZXRCU0QuCisKKwkqIGxvYWRlci9pMzg2L2JzZC5jIChncnVi
X2JzZF9sb2FkX2VsZik6IEFwcGx5IGNvcnJlY3QgbWFzayB0byBlbnRyeQorCXBvaW50IHdoZW4g
Ym9vdGluZyBub24tRnJlZUJTRC4KKworMjAwOS0wOC0yMyAgVmxhZGltaXIgU2VyYmluZW5rbyAg
PHBoY29kZXJAZ21haWwuY29tPgorCiAJKiBsb2FkZXIvaTM4Ni9ic2QuYyAoZnJlZWJzZF9vcHRz
KTogUmV3cml0dGVuIHRvIHVzZSBleHRjbWQuCiAJKG9wZW5ic2Rfb3B0cyk6IExpa2V3aXNlLgog
CShuZXRic2Rfb3B0cyk6IExpa2V3aXNlLgpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvYnNkLmMg
Yi9sb2FkZXIvaTM4Ni9ic2QuYwppbmRleCBkNWY2NzdhLi5kOWQ2MjhjIDEwMDY0NAotLS0gYS9s
b2FkZXIvaTM4Ni9ic2QuYworKysgYi9sb2FkZXIvaTM4Ni9ic2QuYwpAQCAtNzc2LDggKzc3Niwx
OCBAQCBncnViX2JzZF9sb2FkX2VsZiAoZ3J1Yl9lbGZfdCBlbGYpCiAgIGVsc2UgaWYgKGdydWJf
ZWxmX2lzX2VsZjY0IChlbGYpKQogICAgIHsKICAgICAgIGlzXzY0Yml0ID0gMTsKLSAgICAgIGVu
dHJ5ID0gZWxmLT5laGRyLmVoZHI2NC5lX2VudHJ5ICYgMHhmZmZmZmZmZjsKLSAgICAgIGVudHJ5
X2hpID0gKGVsZi0+ZWhkci5laGRyNjQuZV9lbnRyeSA+PiAzMikgJiAweGZmZmZmZmZmOworCisg
ICAgICAvKiBGcmVlQlNEIGhhcyA2NC1iaXQgZW50cnkgcG9pbnQuICAqLworICAgICAgaWYgKGtl
cm5lbF90eXBlID09IEtFUk5FTF9UWVBFX0ZSRUVCU0QpCisJeworCSAgZW50cnkgPSBlbGYtPmVo
ZHIuZWhkcjY0LmVfZW50cnkgJiAweGZmZmZmZmZmOworCSAgZW50cnlfaGkgPSAoZWxmLT5laGRy
LmVoZHI2NC5lX2VudHJ5ID4+IDMyKSAmIDB4ZmZmZmZmZmY7CisJfQorICAgICAgZWxzZQorCXsK
KwkgIGVudHJ5ID0gZWxmLT5laGRyLmVoZHI2NC5lX2VudHJ5ICYgMHgwZmZmZmZmZjsKKwkgIGVu
dHJ5X2hpID0gMDsKKwl9CiAgICAgICByZXR1cm4gZ3J1Yl9lbGY2NF9sb2FkIChlbGYsIGdydWJf
YnNkX2VsZjY0X2hvb2ssIDAsIDApOwogICAgIH0KICAgZWxzZQo=
--0015174be6ea3832e40471cddb55--


