Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMHjS-000841-Oa
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 03:28:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMHjQ-00083q-Sl
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:28:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMHjO-00083G-HH
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:28:51 -0400
Received: from [199.232.76.173] (port=34290 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMHjO-00083B-8Z
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:28:50 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:2190)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KMHjN-0004K3-6E
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:28:50 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1477962tia.10
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 00:28:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=4N4VQDwQJA5QHSCYDwl5VhdvIEog6SoiM7sC8WyFeqI=;
	b=elNmQ+sVRVq/tE3O1pSCQ1w7HR4j0q0JzkfIWWlCLNEHyBcqzGGCeSqlEUJxZxj6XI
	pLv+ZWbsqZs7jxwDg7L6AIPZa8zO/vGl5Uw9EGjbf9s9T61pUCtFXEoSGzw3VzJFPFqd
	hbsd1Wopd0I+z9RLH6aiDxbEeeUriD4b7YCLM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=QRvIy7Yu0HwpfQoK4ArCBwjFtSQjdyUrXRgvF/NgCZNLDNhIKTnsNbMKA//i7aZd/Q
	vXMX3Z+CDqcRZTDUt1GevhrcyW1AR/puaSelx2ZwMEbarikHvCvK21g5/T4/pjVCZtND
	q4+1yqp0Y4ABERfs26/HHz/HergOW+V556vdI=
Received: by 10.110.57.6 with SMTP id f6mr1403425tia.38.1216970925744;
	Fri, 25 Jul 2008 00:28:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 25 Jul 2008 00:28:45 -0700 (PDT)
Message-ID: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
Date: Fri, 25 Jul 2008 15:28:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_104446_19411944.1216970925719"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Ignore case when opening files in FAT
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
X-List-Received-Date: Fri, 25 Jul 2008 07:28:53 -0000

------=_Part_104446_19411944.1216970925719
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

As FAT is basically a case insensitive file system, we should ignore
case when opening files.

For example, normally efi image would be placed in EFI/grub directory.
After startup, the prefix would be set to something like
(hd0,1)/EFI/grub/. But inside grub, it convert pathname to lowercase,
EFI would become efi, so grub can't open it anymore. With this patch,
fat ignore case, so we can access files using /efi/grub as well as
/EFI/grub.

-- 
Bean

------=_Part_104446_19411944.1216970925719
Content-Type: text/x-diff; name=fat.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fj2gzaor0
Content-Disposition: attachment; filename=fat.diff

ZGlmZiAtLWdpdCBhL2ZzL2ZhdC5jIGIvZnMvZmF0LmMKaW5kZXggNjM5NzliNC4uZmI4OWUzYSAx
MDA2NDQKLS0tIGEvZnMvZmF0LmMKKysrIGIvZnMvZmF0LmMKQEAgLTM1LDYgKzM1LDggQEAKICNk
ZWZpbmUgR1JVQl9GQVRfQVRUUl9ESVJFQ1RPUlkJMHgxMAogI2RlZmluZSBHUlVCX0ZBVF9BVFRS
X0FSQ0hJVkUJMHgyMAogCisjZGVmaW5lIEdSVUJfRkFUX01BWFBBVEgJMjYwCisKICNkZWZpbmUg
R1JVQl9GQVRfQVRUUl9MT05HX05BTUUJKEdSVUJfRkFUX0FUVFJfUkVBRF9PTkxZIFwKIAkJCQkg
fCBHUlVCX0ZBVF9BVFRSX0hJRERFTiBcCiAJCQkJIHwgR1JVQl9GQVRfQVRUUl9TWVNURU0gXApA
QCAtNjI5LDcgKzYzMSw3IEBAIGdydWJfZmF0X2ZpbmRfZGlyIChncnViX2Rpc2tfdCBkaXNrLCBz
dHJ1Y3QgZ3J1Yl9mYXRfZGF0YSAqZGF0YSwKIAkgIGlmIChob29rIChmaWxlbmFtZSwgZGlyLmF0
dHIgJiBHUlVCX0ZBVF9BVFRSX0RJUkVDVE9SWSkpCiAJICAgIGJyZWFrOwogCX0KLSAgICAgIGVs
c2UgaWYgKGdydWJfc3RyY21wIChkaXJuYW1lLCBmaWxlbmFtZSkgPT0gMCkKKyAgICAgIGVsc2Ug
aWYgKGdydWJfc3RybmNhc2VjbXAgKGRpcm5hbWUsIGZpbGVuYW1lLCBHUlVCX0ZBVF9NQVhQQVRI
KSA9PSAwKQogCXsKIAkgIGlmIChjYWxsX2hvb2spCiAJICAgIGhvb2sgKGZpbGVuYW1lLCBkaXIu
YXR0ciAmIEdSVUJfRkFUX0FUVFJfRElSRUNUT1JZKTsK
------=_Part_104446_19411944.1216970925719--


