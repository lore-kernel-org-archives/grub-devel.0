Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OH8HY-0001IM-5V
	for mharc-grub-devel@gnu.org; Wed, 26 May 2010 00:31:52 -0400
Received: from [140.186.70.92] (port=57662 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OH8HS-0001GT-H2
	for grub-devel@gnu.org; Wed, 26 May 2010 00:31:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OH8HO-0008FY-RB
	for grub-devel@gnu.org; Wed, 26 May 2010 00:31:43 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:54159)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OH8HO-0008F9-OW
	for grub-devel@gnu.org; Wed, 26 May 2010 00:31:42 -0400
Received: by vws13 with SMTP id 13so175075vws.0
	for <grub-devel@gnu.org>; Tue, 25 May 2010 21:31:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=1jA+IuBSlh6kkQCGrqqUiFuCI548GIijCYTREOQ8x6M=;
	b=YylKI3RDfo7Qref28PiOse84FMN0dziy7coZL0Z0TedsFNV0T7kY2h5Va3vZ2aOIr5
	PXp9+/W4ojCwwd69l4zz2GxNyrFcZzoYCM5R1YrdHBYD/cQCpjqeb2U7Nf+QPvwL5v++
	qQ7cji4jBS9SWcOB4m9W+b7ikuAZHTQTjVN1c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=SEDZ+G6oSm+SF9wHnGWaIYtugqe5G5sxT3JKtGsywMI6dxFQvWhnlD3gbDEPkgSe/3
	bt48R31wvHEp38GDoslLotyMbgMVlVn9Na7IYOLVqJfkRP24bsz2F2q4OHcQtP5zUJMb
	vVGp6JnFPb5oFGBqCr4rlQmeVHRXLXaltOobw=
MIME-Version: 1.0
Received: by 10.220.59.74 with SMTP id k10mr4301205vch.259.1274848298774; Tue, 
	25 May 2010 21:31:38 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Tue, 25 May 2010 21:31:38 -0700 (PDT)
Date: Wed, 26 May 2010 10:01:38 +0530
Message-ID: <AANLkTilbiqmlTCF7H1qnD5UFSPZbDQx9hSUh3V0DNjIG@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0023543a2a80fdb241048777bf0f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Mainline build fixes for emu platform
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 May 2010 04:31:50 -0000

--0023543a2a80fdb241048777bf0f
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Attached patch fixes mainline build failures for emu platform on
sparc64-linux-gnu and freebsd platforms.  On freebsd GCC still reports
some warnings, which can be suppressed using TARGET_CFLAGS=-Wno-error
for now.  I will handle them later.


-- 
bvk.chaitanya

--0023543a2a80fdb241048777bf0f
Content-Type: text/x-diff; charset=US-ASCII; name="emu-build-fixes.patch"
Content-Disposition: attachment; filename="emu-build-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g9nng5wq0

PT09IG1vZGlmaWVkIGZpbGUgJ2NvbmYvYW55LWVtdS5ybWsnCi0tLSBjb25mL2FueS1lbXUucm1r
CTIwMTAtMDUtMDYgMDM6MTU6MzkgKzAwMDAKKysrIGNvbmYvYW55LWVtdS5ybWsJMjAxMC0wNS0y
NiAwNDoxNjoyOSArMDAwMApAQCAtMSw2ICsxLDggQEAKICMgLSotIG1ha2VmaWxlIC0qLQogCi1D
T01NT05fQ0ZMQUdTICs9IC1ub3N0ZGluYyAtaXN5c3RlbSAkKHNoZWxsICQoVEFSR0VUX0NDKSAt
cHJpbnQtZmlsZS1uYW1lPWluY2x1ZGUpCitpZmVxICgkKHRhcmdldF9jcHUpLCBzcGFyYzY0KQor
Q09NTU9OX0xERkxBR1MgKz0gLW1uby1yZWxheAorZW5kaWYKIAoga2VybmVsX2ltZ19SRUxPQ0FU
QUJMRSA9IHllcwogcGtnbGliX1BST0dSQU1TID0ga2VybmVsLmltZwpAQCAtNDUsNiArNDcsOSBA
QAogZW5kaWYKIAogZ3J1Yl9lbXVfTERGTEFHUyA9ICQoTElCQ1VSU0VTKQoraWZlcSAoJCh0YXJn
ZXRfY3B1KSwgc3BhcmM2NCkKK2dydWJfZW11X0xERkxBR1MgKz0gLW02NCAtbW5vLXJlbGF4Citl
bmRpZgogCiBpZmVxICgkKGVuYWJsZV9ncnViX2VtdV91c2IpLCB5ZXMpCiBrZXJuZWxfaW1nX0hF
QURFUlMgKz0gbGlidXNiLmgKCj09PSBtb2RpZmllZCBmaWxlICdpbmNsdWRlL2dydWIvY2FjaGUu
aCcKLS0tIGluY2x1ZGUvZ3J1Yi9jYWNoZS5oCTIwMTAtMDItMDYgMjM6NTI6MzEgKzAwMDAKKysr
IGluY2x1ZGUvZ3J1Yi9jYWNoZS5oCTIwMTAtMDUtMjYgMDM6NTU6MzUgKzAwMDAKQEAgLTIzLDcg
KzIzLDggQEAKICNpbmNsdWRlIDxncnViL3N5bWJvbC5oPgogI2luY2x1ZGUgPGdydWIvdHlwZXMu
aD4KIAotI2lmIGRlZmluZWQgKF9faTM4Nl9fKSB8fCBkZWZpbmVkIChfX3g4Nl82NF9fKQorI2lm
IGRlZmluZWQgKF9faTM4Nl9fKSB8fCBkZWZpbmVkIChfX3g4Nl82NF9fKSB8fCBcCisgIChkZWZp
bmVkIChHUlVCX01BQ0hJTkVfRU1VKSAmJiBHUlVCX01BQ0hJTkVfRU1VKQogc3RhdGljIGlubGlu
ZSB2b2lkCiBncnViX2FyY2hfc3luY19jYWNoZXMgKHZvaWQgKmFkZHJlc3MgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAogCQkgICAgICAgZ3J1Yl9zaXplX3QgbGVuIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSkKCj09PSBtb2RpZmllZCBmaWxlICdpbmNsdWRlL2dydWIvZW11L21pc2MuaCcKLS0t
IGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCTIwMTAtMDUtMDYgMDM6MTU6MzkgKzAwMDAKKysrIGlu
Y2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCTIwMTAtMDUtMjYgMDM6Mzk6MTUgKzAwMDAKQEAgLTQ2LDUg
KzQ2LDYgQEAKICNlbmRpZgogCiBjaGFyICogRVhQT1JUX0ZVTkMoeGFzcHJpbnRmKSAoY29uc3Qg
Y2hhciAqZm10LCAuLi4pOworY2hhciAqIGNhbm9uaWNhbGl6ZV9maWxlX25hbWUgKGNvbnN0IGNo
YXIgKnBhdGgpOwogCiAjZW5kaWYgLyogR1JVQl9FTVVfTUlTQ19IICovCgo9PT0gbW9kaWZpZWQg
ZmlsZSAndXRpbC9taXNjLmMnCi0tLSB1dGlsL21pc2MuYwkyMDEwLTA1LTIwIDIyOjE2OjEwICsw
MDAwCisrKyB1dGlsL21pc2MuYwkyMDEwLTA1LTI2IDAzOjE4OjEyICswMDAwCkBAIC0yMTQsMTQg
KzIxNCw2IEBACiAKICNlbmRpZgogCi0jaWYgIShkZWZpbmVkIChfX2kzODZfXykgfHwgZGVmaW5l
ZCAoX194ODZfNjRfXykpICYmIEdSVUJfTk9fTU9EVUxFUwotdm9pZAotZ3J1Yl9hcmNoX3N5bmNf
Y2FjaGVzICh2b2lkICphZGRyZXNzIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKLQkJICAgICAg
IGdydWJfc2l6ZV90IGxlbiBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCi17Ci19Ci0jZW5kaWYK
LQogI2lmZGVmIF9fTUlOR1czMl9fCiAKIHZvaWQgc3luYyAodm9pZCkKCg==
--0023543a2a80fdb241048777bf0f--

