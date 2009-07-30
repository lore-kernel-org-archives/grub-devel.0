Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWeOc-0001rK-3q
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2009 18:46:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWeOY-0001oT-CN
	for grub-devel@gnu.org; Thu, 30 Jul 2009 18:46:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWeOS-0001dw-T5
	for grub-devel@gnu.org; Thu, 30 Jul 2009 18:46:41 -0400
Received: from [199.232.76.173] (port=39074 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWeOS-0001di-NX
	for grub-devel@gnu.org; Thu, 30 Jul 2009 18:46:36 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:41489)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWeOS-00020X-5q
	for grub-devel@gnu.org; Thu, 30 Jul 2009 18:46:36 -0400
Received: by fxm26 with SMTP id 26so1030226fxm.42
	for <grub-devel@gnu.org>; Thu, 30 Jul 2009 15:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=v8tHSmd3lNGSy3yDnZrGZtcU4dj21QFPmxX2OJTpS8M=;
	b=DZy3ej4QJikdhaoAxE6AgDvW1B09l4S91wo275qI0e6gi0DmOxVnCeTDFDowHhvbdl
	0GhTVPl4qBqTScypzWyoTsUHej7hOf/udyrX1ZXErq1C9P/tiJEK8+U+ICuZninUdNy1
	Nj9hGytxUTp/O7o2nrWnQwHzMChA74YUiKZEQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=FCkml0DyY/HgmYLnEHvCbl6eYW7Oik9H1J7HQla5LjZPn+U4PJWcToLiCRtgABekKe
	hf6LeQXIViu7niP7tDlAy1MB3ACvYIoF+V341j5D3DOtQL0HLCFuAKFo4skCWSOHSYH/
	x9XpDUmIk8FBveNTUareJ78gM8x41MrKod7Fk=
MIME-Version: 1.0
Received: by 10.204.114.194 with SMTP id f2mr1833100bkq.17.1248993995325; Thu, 
	30 Jul 2009 15:46:35 -0700 (PDT)
Date: Fri, 31 Jul 2009 00:46:35 +0200
Message-ID: <d7ead6de0907301546g72c5a8bv7201e1a7321cc3f6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d7ef776b03d5046ff413dc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BUGFIX] Incorrect count of argument with rescue parser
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
X-List-Received-Date: Thu, 30 Jul 2009 22:46:43 -0000

--0016e6d7ef776b03d5046ff413dc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

This patch fixes the parsing of two strings like following ones:
"echo 1 " was parsed into "echo", "1", ""
"echo $root" was parsed into "echo" (variable just disappeared)

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016e6d7ef776b03d5046ff413dc
Content-Type: text/plain; charset=US-ASCII; name="argcfix.diff"
Content-Disposition: attachment; filename="argcfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxs2rnr70

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA1MTgzYjU1Li41NTM3MmM0
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTAgQEAK
IDIwMDktMDctMzAgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CSoga2Vybi9wYXJzZXIuYyAoZ3J1Yl9wYXJzZXJfc3BsaXRfY21kbGluZSk6IEZpeCBpbmNvcnJl
Y3QgY291bnRpbmcKKwlvZiBhcmd1bWVudHMuCisKKzIwMDktMDctMzAgIFZsYWRpbWlyIFNlcmJp
bmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwogCSogdXRpbC9pMzg2L3BjL2dydWItc2V0dXAu
YyAoc2V0dXApOiBDaGVjayB0aGF0IG5vIHBhcnRpdGlvbiBpcyBpbgogCWVtYmVkaW5nIHpvbmUs
IG5vdCBvbmx5IHRoZSBmaXJzdCBvbmUuCiAKZGlmZiAtLWdpdCBhL2tlcm4vcGFyc2VyLmMgYi9r
ZXJuL3BhcnNlci5jCmluZGV4IGRiNTlhZjAuLjRmNTAxMzYgMTAwNjQ0Ci0tLSBhL2tlcm4vcGFy
c2VyLmMKKysrIGIva2Vybi9wYXJzZXIuYwpAQCAtMTQyLDcgKzE0Miw3IEBAIGdydWJfcGFyc2Vy
X3NwbGl0X2NtZGxpbmUgKGNvbnN0IGNoYXIgKmNtZGxpbmUsIGdydWJfcmVhZGVyX2dldGxpbmVf
dCBnZXRsaW5lLAogCSooYnArKykgPSAqdmFsOwogICAgIH0KIAotICAqYXJnYyA9IDE7CisgICph
cmdjID0gMDsKICAgZG8KICAgICB7CiAgICAgICBpZiAoISAqcmQpCkBAIC0xODgsMTIgKzE4OCwx
NiBAQCBncnViX3BhcnNlcl9zcGxpdF9jbWRsaW5lIChjb25zdCBjaGFyICpjbWRsaW5lLCBncnVi
X3JlYWRlcl9nZXRsaW5lX3QgZ2V0bGluZSwKIAkgIHN0YXRlID0gbmV3c3RhdGU7CiAJfQogICAg
IH0gd2hpbGUgKHN0YXRlICE9IEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQgJiYgIWNoZWNrX3ZhcnN0
YXRlIChzdGF0ZSkpOwotICAqKGJwKyspID0gJ1wwJzsKIAogICAvKiBBIHNwZWNpYWwgY2FzZSBm
b3Igd2hlbiB0aGUgbGFzdCBjaGFyYWN0ZXIgd2FzIHBhcnQgb2YgYQogICAgICB2YXJpYWJsZS4g
ICovCiAgIGFkZF92YXIgKEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQpOwogCisgIGlmIChicCAhPSBi
dWZmZXIgJiYgKihicCAtIDEpKQorICAgIHsKKyAgICAgICooYnArKykgPSAnXDAnOworICAgICAg
KCphcmdjKSsrOworICAgIH0KIAogICAvKiBSZXNlcnZlIG1lbW9yeSBmb3IgdGhlIHJldHVybiB2
YWx1ZXMuICAqLwogICBhcmdzID0gZ3J1Yl9tYWxsb2MgKGJwIC0gYnVmZmVyKTsK
--0016e6d7ef776b03d5046ff413dc--


