Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcfRJ-00012S-AP
	for mharc-grub-devel@gnu.org; Fri, 21 Mar 2008 07:29:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcfRH-00012G-Hk
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:29:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcfRF-00011u-4g
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:29:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcfRE-00011p-VW
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:29:33 -0400
Received: from wx-out-0506.google.com ([66.249.82.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JcfRE-0007hX-J1
	for grub-devel@gnu.org; Fri, 21 Mar 2008 07:29:32 -0400
Received: by wx-out-0506.google.com with SMTP id s7so1500585wxc.24
	for <grub-devel@gnu.org>; Fri, 21 Mar 2008 04:29:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=KsZabUN0M8tDRVYa+07PaaEDPAV6FZtkPGho4MFv4fI=;
	b=rExvJ0BxAiWVfSg2eaZ1TX87A9p1LPsmZ9EFg9BkNqQxjh+G0qVnAVZJkJd/x/SMpWTrlmCXrfHl/MwoZo0sUp0fxVY4CYR4oJV0nuQ+8aGJqCKgvBrKW6Bd+GywJC3fRgQFemNWg+ANOz+lQxDliF4TGJQdPz1QDwuSyq0D9Y4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=jcMZq1sTfRLGgUOV3Y6dQQHtbu//ey7oMWVq6XMXNWr/Vi4TTmSjQwBlTCmPnZDTKvDczTEHs9M8OCB9RBrSVu24W3Qp0tGkJyp9Zd2TIDnLDuhFUiI2F9sU8p9J5kDIGKLTbuFlMx1urIcvYpX8YBrp3NNgRGSXkZER7fTBDQw=
Received: by 10.70.29.7 with SMTP id c7mr4038521wxc.77.1206098971776;
	Fri, 21 Mar 2008 04:29:31 -0700 (PDT)
Received: by 10.70.48.7 with HTTP; Fri, 21 Mar 2008 04:29:31 -0700 (PDT)
Message-ID: <5cc84b460803210429j26398ffdnd9fa3856c287bf62@mail.gmail.com>
Date: Fri, 21 Mar 2008 11:29:31 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----=_Part_573_1966739.1206098971762"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Silently ignore grub_file_read when p_filesz == 0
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
X-List-Received-Date: Fri, 21 Mar 2008 11:29:35 -0000

------=_Part_573_1966739.1206098971762
Content-Type: multipart/alternative; 
	boundary="----=_Part_574_16301763.1206098971763"

------=_Part_574_16301763.1206098971763
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

After reading through the ELF specs (
http://www.muppetlabs.com/~breadbox/software/ELF.txt) its become clear that
a PT_LOAD with p_filesz == 0,is valid - and after checking some elf binaries
ive found a number of cases where this is true (including the bootstrap of
AROS64)

please find a patch enclosed to change the behaviour of multiboot.c's elf
loader to silently ignore loading the data if p_filesz == 0

2008-03-21  Kalamatee kalamatee@gmail.com

        * loader/i386/pc/multiboot.c
        (grub_multiboot_load_elf32): If p_filesz == 0, do not attempt to
read data from the file.
        (grub_multiboot_load_elf64): If p_filesz == 0, do not attempt to
read data from the file.

------=_Part_574_16301763.1206098971763
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>After reading through the ELF specs (<a href="http://www.muppetlabs.com/~breadbox/software/ELF.txt">http://www.muppetlabs.com/~breadbox/software/ELF.txt</a>)&nbsp;its become clear that a PT_LOAD with p_filesz == 0,is valid - and after checking some elf binaries ive found a number of cases where this is true (including the bootstrap of AROS64)</div>

<div>&nbsp;</div>
<div>please find a patch enclosed to change the behaviour of multiboot.c&#39;s elf loader to silently ignore loading the data if p_filesz == 0</div>
<div>&nbsp;</div>
<div>2008-03-21&nbsp; Kalamatee <a href="mailto:kalamatee@gmail.com">kalamatee@gmail.com</a><br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * loader/i386/pc/multiboot.c</div>
<div>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (grub_multiboot_load_elf32): If p_filesz == 0, do not attempt to read data from the file.<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (grub_multiboot_load_elf64): If p_filesz == 0, do not attempt to read data from the file.</div>
<div>&nbsp;</div>

------=_Part_574_16301763.1206098971763--

------=_Part_573_1966739.1206098971762
Content-Type: application/octet-stream; name=multiboot.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fe2nzvgm
Content-Disposition: attachment; filename=multiboot.diff

ZGlmZiAtdSAtOCAtcCAtcjEuMTkgbXVsdGlib290LmMKLS0tIGxvYWRlci9pMzg2L3BjL211bHRp
Ym9vdC5jICA1IE1hciAyMDA4IDA1OjA5OjM1IC0wMDAwICAgICAgIDEuMTkKKysrIGxvYWRlci9p
Mzg2L3BjL211bHRpYm9vdC5jICAyMSBNYXIgMjAwOCAxMToyMDowMSAtMDAwMApAQCAtMTM0LDE4
ICsxMzQsMTggQEAgZ3J1Yl9tdWx0aWJvb3RfbG9hZF9lbGYzMiAoZ3J1Yl9maWxlX3QgZgogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgcGhkci0+cF9wYWRkciArIHBoZHItPnBfbWVtc3os
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX29zX2FyZWFfYWRkciArIGdydWJf
b3NfYXJlYV9zaXplKTsKIAogICAgICAgICAgIGlmIChncnViX2ZpbGVfc2VlayAoZmlsZSwgKGdy
dWJfb2ZmX3QpIHBoZHItPnBfb2Zmc2V0KQogICAgICAgICAgICAgID09IChncnViX29mZl90KSAt
MSkKICAgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICJpbnZhbGlkIG9mZnNldCBpbiBwcm9ncmFtIGhlYWRl
ciIpOwogCi0gICAgICAgICAgaWYgKGdydWJfZmlsZV9yZWFkIChmaWxlLCAodm9pZCAqKSBwaGRy
LT5wX3BhZGRyLCBwaGRyLT5wX2ZpbGVzeikKLSAgICAgICAgICAgICAgIT0gKGdydWJfc3NpemVf
dCkgcGhkci0+cF9maWxlc3opCisgICAgICAgICAgaWYgKChwaGRyLT5wX2ZpbGVzeiA+IDApICYm
IChncnViX2ZpbGVfcmVhZCAoZmlsZSwgKHZvaWQgKikgcGhkci0+cF9wYWRkciwgcGhkci0+cF9m
aWxlc3opCisgICAgICAgICAgICAgICE9IChncnViX3NzaXplX3QpIHBoZHItPnBfZmlsZXN6KSkK
ICAgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywKICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICJjb3VsZG4ndCByZWFkIHNlZ21lbnQgZnJvbSBmaWxlIik7
CiAKICAgICAgICAgICBpZiAocGhkci0+cF9maWxlc3ogPCBwaGRyLT5wX21lbXN6KQogICAgICAg
ICAgICAgZ3J1Yl9tZW1zZXQgKChjaGFyICopIHBoZHItPnBfcGFkZHIgKyBwaGRyLT5wX2ZpbGVz
eiwgMCwKICAgICAgICAgICAgICAgICAgICAgICAgIHBoZHItPnBfbWVtc3ogLSBwaGRyLT5wX2Zp
bGVzeik7CiAKICAgICAgICAgICBpZiAoKGVudHJ5ID49IHBoZHItPnBfdmFkZHIpICYmCkBAIC0y
MjEsMTggKzIyMSwxOCBAQCBncnViX211bHRpYm9vdF9sb2FkX2VsZjY0IChncnViX2ZpbGVfdCBm
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwaGRyLT5wX3BhZGRyICsgcGhkci0+cF9t
ZW1zeiwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIChncnViX3VpbnQ2NF90KSBncnVi
X29zX2FyZWFfYWRkciArIChncnViX3VpbnQ2NF90KSBncnViX29zX2FyZWFfc2l6ZSk7CiAKICAg
ICAgICAgIGlmIChncnViX2ZpbGVfc2VlayAoZmlsZSwgKGdydWJfb2ZmX3QpIHBoZHItPnBfb2Zm
c2V0KQogICAgICAgICAgICAgID09IChncnViX29mZl90KSAtMSkKICAgICAgICAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywKICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICJpbnZhbGlkIG9mZnNldCBpbiBwcm9ncmFtIGhlYWRlciIpOwogCi0gICAgICAgICBpZiAo
Z3J1Yl9maWxlX3JlYWQgKGZpbGUsICh2b2lkICopICgoZ3J1Yl91aW50MzJfdCkgcGhkci0+cF9w
YWRkciksCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBoZHItPnBfZmlsZXN6KQorICAg
ICAgICAgaWYgKChwaGRyLT5wX2ZpbGVzeiA+IDApICYmIChncnViX2ZpbGVfcmVhZCAoZmlsZSwg
KHZvaWQgKikgKChncnViX3VpbnQzMl90KSBwaGRyLT5wX3BhZGRyKSwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcGhkci0+cF9maWxlc3opKQogICAgICAgICAgICAgICAhPSAoZ3J1Yl9z
c2l6ZV90KSBwaGRyLT5wX2ZpbGVzeikKICAgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0JBRF9PUywKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJjb3VsZG4ndCBy
ZWFkIHNlZ21lbnQgZnJvbSBmaWxlIik7CiAKICAgICAgICAgICBpZiAocGhkci0+cF9maWxlc3og
PCBwaGRyLT5wX21lbXN6KQogICAgICAgICAgICBncnViX21lbXNldCAoKChjaGFyICopICgoZ3J1
Yl91aW50MzJfdCkgcGhkci0+cF9wYWRkcikKICAgICAgICAgICAgICAgICAgICAgICAgICArIHBo
ZHItPnBfZmlsZXN6KSwKICAgICAgICAgICAgICAgICAgICAgICAgIDAsCg==
------=_Part_573_1966739.1206098971762--


