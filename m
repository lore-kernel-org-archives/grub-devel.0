Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXEYM-0007F1-0I
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 09:23:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXEYJ-0007CE-PL
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:23:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXEYE-00075o-Kg
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:23:10 -0400
Received: from [199.232.76.173] (port=54883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXEYE-00075V-GP
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:23:06 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:41593)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXEYE-0001P5-0v
	for grub-devel@gnu.org; Sat, 01 Aug 2009 09:23:06 -0400
Received: by fxm26 with SMTP id 26so694126fxm.42
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 06:23:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=3Zfv8TjVzaHEklP2CKapZmIwkem7io+3f4IcORCg17I=;
	b=TOJN+zLCsMQq4eVIEGrWOSv0JLqAeqLVodiiAxIXTtkHUEr4gYEp0MZ7EseJPfnZ5N
	tDCQcekAO956TnSuWfouzwRu6CEEinX8M76H5QF7n/1vFRlC6tHbVECVxpGtA07cUMzZ
	5bgCFQwe9GFmCknTBmVMJNHO6HNKYkJNuu2UU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=rg58ffyhJ4k1ae55a2lEgsg2c+eXy1l7ngVf8jlb47lytgnS0RluJNY7N+nisjQVu+
	MXZ15OQQrKUAwwd5xDtG6BDGpDZf4eWSyKy1nf9MBEjgZEkxdKI+MvUiawgQ9IM5dBlv
	YyN+OyZu4DfFbB9XLtUyDgAyktguzqhEcG7Ek=
MIME-Version: 1.0
Received: by 10.204.60.194 with SMTP id q2mr4507285bkh.150.1249132984338; Sat, 
	01 Aug 2009 06:23:04 -0700 (PDT)
Date: Sat, 1 Aug 2009 15:23:04 +0200
Message-ID: <d7ead6de0908010623v530b0796i40812926456ba996@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a6b8cf09290470146fa7
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] Don't pass filename in multiboot command line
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
X-List-Received-Date: Sat, 01 Aug 2009 13:23:12 -0000

--001636c5a6b8cf09290470146fa7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

According to multiboot specification "It should be possible to write
compliant boot loaders that load the OS image from a variety of
sources, including floppy disk, hard disk, and across a network. "
It implicitly says that kernel shouldn't care about filename used by
bootloader. About commandline it's only said:
"If bit 2 of the `flags' longword is set, the `cmdline' field is
valid, and contains the physical address of the command line to be
passed to the kernel. The command line is a normal C-style
zero-terminated string"
Currently grub however passes filename as first argument of command line.
Felix Zielcke did a series of tests and it revealed that OSes
subdivide into two categories:
1) Ones that don't care whether this argument is omitted altogether or
not (e.g. the don't ignore second argument even if filename is
omitted)
2) Solaris (for kernel name) and AROS (for module name) both assume
that filename is the same under grub and OS. This assumption isn't
necessarily true. These OSes are broken one way or another. If we omit
the first argument user can workaround the problem by supplying
kernel/module OS  image name as first argument of multiboot/module
command line
E.g.
multiboot /RPOOL/opensolaris/@/platform/i86pc/kernel /platform/i86pc/kernel
-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a6b8cf09290470146fa7
Content-Type: text/plain; charset=US-ASCII; name="mbcmd.diff"
Content-Disposition: attachment; filename="mbcmd.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxud6jw50

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBlNTUzODI4Li40MjliYjc1
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOSBAQAor
MjAwOS0wOC0wMSAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBsb2FkZXIvaTM4Ni9tdWx0aWJvb3QuYyAoZ3J1Yl9tdWx0aWJvb3QpOiBEb24ndCBwYXNzIGZp
bGVuYW1lIHRvCisJcGF5bG9hZC4KKwkoZ3J1Yl9tb2R1bGUpOiBMaWtld2lzZS4KKwogMjAwOS0w
Ny0zMSAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgogCiAJKiBwYXJ0
bWFwL3BjLmMgKHBjX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSk6IENoZWNrIHRoYXQgYm9vdCBmbGFn
cyBhcmUKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L211bHRpYm9vdC5jIGIvbG9hZGVyL2kzODYv
bXVsdGlib290LmMKaW5kZXggODdmZmNhZS4uZjI1Zjc3YiAxMDA2NDQKLS0tIGEvbG9hZGVyL2kz
ODYvbXVsdGlib290LmMKKysrIGIvbG9hZGVyL2kzODYvbXVsdGlib290LmMKQEAgLTI1Nyw5ICsy
NTcsMTIgQEAgZ3J1Yl9tdWx0aWJvb3QgKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgIG1tYXBf
bGVuZ3RoID0gZ3J1Yl9nZXRfbXVsdGlib290X21tYXBfbGVuICgpOwogCiAgIC8qIEZpZ3VyZSBv
dXQgY21kbGluZSBsZW5ndGguICAqLwotICBmb3IgKGkgPSAwLCBjbWRsaW5lX2xlbmd0aCA9IDA7
IGkgPCBhcmdjOyBpKyspCisgIGZvciAoaSA9IDEsIGNtZGxpbmVfbGVuZ3RoID0gMDsgaSA8IGFy
Z2M7IGkrKykKICAgICBjbWRsaW5lX2xlbmd0aCArPSBncnViX3N0cmxlbiAoYXJndltpXSkgKyAx
OwogCisgIGlmIChjbWRsaW5lX2xlbmd0aCA9PSAwKQorICAgIGNtZGxpbmVfbGVuZ3RoID0gMTsK
KwogICBib290X2xvYWRlcl9uYW1lX2xlbmd0aCA9IHNpemVvZihQQUNLQUdFX1NUUklORyk7CiAK
ICNkZWZpbmUgY21kbGluZV9hZGRyKHgpCQkoKHZvaWQgKikgKCh4KSArIGNvZGVfc2l6ZSkpCkBA
IC0zNTEsMTQgKzM1NCwxNiBAQCBncnViX211bHRpYm9vdCAoaW50IGFyZ2MsIGNoYXIgKmFyZ3Zb
XSkKICAgaWYgKCEgY21kbGluZSkKICAgICBnb3RvIGZhaWw7CiAKLSAgZm9yIChpID0gMDsgaSA8
IGFyZ2M7IGkrKykKKyAgZm9yIChpID0gMTsgaSA8IGFyZ2M7IGkrKykKICAgICB7CiAgICAgICBw
ID0gZ3J1Yl9zdHBjcHkgKHAsIGFyZ3ZbaV0pOwogICAgICAgKihwKyspID0gJyAnOwogICAgIH0K
IAogICAvKiBSZW1vdmUgdGhlIHNwYWNlIGFmdGVyIHRoZSBsYXN0IHdvcmQuICAqLwotICAqKC0t
cCkgPSAnXDAnOworICBpZiAocCAhPSBjbWRsaW5lKQorICAgIHAtLTsKKyAgKnAgPSAwOwogCiAg
IG1iaS0+ZmxhZ3MgfD0gTVVMVElCT09UX0lORk9fQ01ETElORTsKICAgbWJpLT5jbWRsaW5lID0g
KGdydWJfdWludDMyX3QpIGNtZGxpbmVfYWRkciAoZ3J1Yl9tdWx0aWJvb3RfcGF5bG9hZF9kZXN0
KTsKQEAgLTQyMiw5ICs0MjcsMTIgQEAgZ3J1Yl9tb2R1bGUgIChpbnQgYXJnYywgY2hhciAqYXJn
dltdKQogICAgICAgZ290byBmYWlsOwogICAgIH0KIAotICBmb3IgKGkgPSAwOyBpIDwgYXJnYzsg
aSsrKQorICBmb3IgKGkgPSAxOyBpIDwgYXJnYzsgaSsrKQogICAgIGxlbiArPSBncnViX3N0cmxl
biAoYXJndltpXSkgKyAxOwogCisgIGlmIChsZW4gPT0gMCkKKyAgICBsZW4gPSAxOworCiAgIGNt
ZGxpbmUgPSBwID0gZ3J1Yl9tYWxsb2MgKGxlbik7CiAgIGlmICghIGNtZGxpbmUpCiAgICAgZ290
byBmYWlsOwpAQCAtNDM2LDcgKzQ0NCw5IEBAIGdydWJfbW9kdWxlICAoaW50IGFyZ2MsIGNoYXIg
KmFyZ3ZbXSkKICAgICB9CiAKICAgLyogUmVtb3ZlIHRoZSBzcGFjZSBhZnRlciB0aGUgbGFzdCB3
b3JkLiAgKi8KLSAgKigtLXApID0gJ1wwJzsKKyAgaWYgKHAgIT0gY21kbGluZSkKKyAgICBwLS07
CisgICpwID0gJ1wwJzsKIAogICBpZiAobWJpLT5mbGFncyAmIE1VTFRJQk9PVF9JTkZPX01PRFMp
CiAgICAgewo=
--001636c5a6b8cf09290470146fa7--


