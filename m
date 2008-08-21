Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWE6R-0003Uk-UU
	for mharc-grub-devel@gnu.org; Thu, 21 Aug 2008 13:37:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWE6P-0003Tz-L1
	for grub-devel@gnu.org; Thu, 21 Aug 2008 13:37:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWE6N-0003TX-QR
	for grub-devel@gnu.org; Thu, 21 Aug 2008 13:37:41 -0400
Received: from [199.232.76.173] (port=59734 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWE6N-0003TC-GH
	for grub-devel@gnu.org; Thu, 21 Aug 2008 13:37:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:53499)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KWE6M-00081n-U6
	for grub-devel@gnu.org; Thu, 21 Aug 2008 13:37:39 -0400
Received: by ti-out-0910.google.com with SMTP id u5so41423tia.10
	for <grub-devel@gnu.org>; Thu, 21 Aug 2008 10:37:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=a0cZII2f1xZOjlPFVVbWoCcM6CIie3gvJJsXmbi/R+w=;
	b=RJMbY+Wwvrf2B3KGYESlFJDgBHqVxsxs0jaLih7dpi1yYY1GWMc0IHkkqwnXIHZ6lF
	UpjMT/3o6rCPUX/ukHjiQ++v3isjbQ5ggmlZA2FxcB1tb7CgZZzvmNWsnDkt8hruqEfh
	iYlgeaiLdTQ4lslglE/XUN8eJ0vhH4uKPLbNs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=ed/0FI1bes+MaIJrvVZR/7P8eRMO/xFGpOVw0s/gba8IWbvleK8A3NshQnOODGmZeI
	qeIwfXh/uGoFG5FbiBIFiJoXopFDnvGDqcGrxqhOoofa6+2nSN+gzB1d47+Gjg33897X
	kXEFiRfXJG/fR0ebTmJbVXpYhOETGJgkGndDE=
Received: by 10.110.95.15 with SMTP id s15mr22438tib.45.1219340250084;
	Thu, 21 Aug 2008 10:37:30 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 21 Aug 2008 10:37:30 -0700 (PDT)
Message-ID: <ca0f59980808211037g3234dcbcw60a2f21fa0ff8b71@mail.gmail.com>
Date: Fri, 22 Aug 2008 01:37:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_143461_8383660.1219340250071"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Bug fix for EFI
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
X-List-Received-Date: Thu, 21 Aug 2008 17:37:42 -0000

------=_Part_143461_8383660.1219340250071
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This patch fix two bugs in the EFI port:

1, grub_longjmp (x86_64 EFI):

Return 1 when val = 0. This behavior is consistent with grub_longjmp
of i386 platform.

2, genfslist.sh and genpartmaplist.sh

In EFI, the kernel is in a module kernel.mod. genfslist.sh scans the
source for grub_fs_register, so kernel.mod would be included in fs.lst
and partmap.lst, which cause serious problem when grub try to load
extra file system modules. This patch simply ignore kernel.mod in
genfslist.sh and genpartmaplist.sh.

2008-08-22  Bean  <bean123ch@gmail.com>
	
	* normal/x86_64/setjmp.S (grub_longjmp): Return 1 when val = 0.

	* genfslist.sh: Ignore kernel.mod.

	* genpartmaplist.sh: Likewise.

-- 
Bean

------=_Part_143461_8383660.1219340250071
Content-Type: text/x-diff; name=efi.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fk5nkem10
Content-Disposition: attachment; filename=efi.diff

ZGlmZiAtLWdpdCBhL2dlbmZzbGlzdC5zaCBiL2dlbmZzbGlzdC5zaAppbmRleCBiNTRmMGZmLi5l
YzQ4ZTg2IDEwMDY0NAotLS0gYS9nZW5mc2xpc3Quc2gKKysrIGIvZ2VuZnNsaXN0LnNoCkBAIC0x
NSw2ICsxNSwxMSBAQAogCiBtb2R1bGU9JDEKIAorIyBJZ25vcmUga2VybmVsLm1vZC4KK2lmIHRl
c3QgJG1vZHVsZSA9IGtlcm5lbDsgdGhlbgorICAgIGV4aXQKK2ZpCisKICMgRm9yIG5vdywgdGhp
cyBlbWl0cyBvbmx5IGEgbW9kdWxlIG5hbWUsIGlmIHRoZSBtb2R1bGUgcmVnaXN0ZXJzIGEgZmls
ZXN5c3RlbS4KIGlmIGdyZXAgLXYgIl4jIiB8IGdyZXAgJ14gKmdydWJfZnNfcmVnaXN0ZXInID4v
ZGV2L251bGwgMj4mMTsgdGhlbgogICAgIGVjaG8gJG1vZHVsZQpkaWZmIC0tZ2l0IGEvZ2VucGFy
dG1hcGxpc3Quc2ggYi9nZW5wYXJ0bWFwbGlzdC5zaAppbmRleCBiYTY1MDQ5Li5mY2ViMGY4IDEw
MDY0NAotLS0gYS9nZW5wYXJ0bWFwbGlzdC5zaAorKysgYi9nZW5wYXJ0bWFwbGlzdC5zaApAQCAt
MTUsNiArMTUsMTEgQEAKIAogbW9kdWxlPSQxCiAKKyMgSWdub3JlIGtlcm5lbC5tb2QuCitpZiB0
ZXN0ICRtb2R1bGUgPSBrZXJuZWw7IHRoZW4KKyAgICBleGl0CitmaQorCiAjIEZvciBub3csIHRo
aXMgZW1pdHMgb25seSBhIG1vZHVsZSBuYW1lLCBpZiB0aGUgbW9kdWxlIHJlZ2lzdGVycyBhIHBh
cnRpdGlvbiBtYXAuCiBpZiBncmVwIC12ICJeIyIgfCBncmVwICdeICpncnViX3BhcnRpdGlvbl9t
YXBfcmVnaXN0ZXInID4vZGV2L251bGwgMj4mMTsgdGhlbgogICAgIGVjaG8gJG1vZHVsZQpkaWZm
IC0tZ2l0IGEvbm9ybWFsL3g4Nl82NC9zZXRqbXAuUyBiL25vcm1hbC94ODZfNjQvc2V0am1wLlMK
aW5kZXggNGM4ZDRiMy4uNjIxYjA5YiAxMDA2NDQKLS0tIGEvbm9ybWFsL3g4Nl82NC9zZXRqbXAu
UworKysgYi9ub3JtYWwveDg2XzY0L3NldGptcC5TCkBAIC01MCw2ICs1MCwxMSBAQCBGVU5DVElP
TihncnViX3NldGptcCkKICAqLwogRlVOQ1RJT04oZ3J1Yl9sb25nam1wKQogCW1vdmwJJWVzaSwg
JWVheAorCW9ybAklZWF4LCAlZWF4CisJam56CTFmCisJaW5jbAklZWF4CisxOgorCiAJbW92cQko
JXJkaSksICVyYngKIAltb3ZxCTgoJXJkaSksICVyc3AKIAltb3ZxCTE2KCVyZGkpLCAlcmJwCg==

------=_Part_143461_8383660.1219340250071--


