Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRrMt-00027f-8o
	for mharc-grub-devel@gnu.org; Sat, 09 Aug 2008 12:32:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRrMr-00024t-Ho
	for grub-devel@gnu.org; Sat, 09 Aug 2008 12:32:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRrMq-00022X-D7
	for grub-devel@gnu.org; Sat, 09 Aug 2008 12:32:36 -0400
Received: from [199.232.76.173] (port=41056 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRrMq-00022B-6j
	for grub-devel@gnu.org; Sat, 09 Aug 2008 12:32:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:18960)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KRrMp-0004vD-HO
	for grub-devel@gnu.org; Sat, 09 Aug 2008 12:32:36 -0400
Received: by ti-out-0910.google.com with SMTP id u5so699277tia.10
	for <grub-devel@gnu.org>; Sat, 09 Aug 2008 09:32:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=sjUm9TVgBVzzg9/5EzqD5fj251dXGojoytqsY7D8qmw=;
	b=BKLZrIOCUpsiVs6hUijZvaKxZKQyUyA3aZyTZHpTl988q5MtTzaQAcJFR+EaX9aCsu
	DaV5Vlnwqj2RCJFTCELwpQ1FgV3nYCSvmqM/YeXF56FJCkleYA+nOrK/uwS5IdcDXufs
	MPM+5u0Mq8MEuxcU/QXZ5ohd4YLa0lecaqD2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=EPwlsquw/Oa7g8X9mVEn3GOkLHyhmqcIoBdeGNS6VIxVj0hG5+sUl0zFhx++Mlr2ur
	qlemXaELzv7zFRqtVKwVamWqCf+B61enfiRXLA88i2gQwlvVXmpip1ppeWqPg5i5Ovmr
	vA/oLJMxFVJiO8oDvNnhQaC6bGgaJdEpXn5IM=
Received: by 10.110.57.6 with SMTP id f6mr5538502tia.38.1218299553720;
	Sat, 09 Aug 2008 09:32:33 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 9 Aug 2008 09:32:33 -0700 (PDT)
Message-ID: <ca0f59980808090932p475d2fcav5522f3528efcd963@mail.gmail.com>
Date: Sun, 10 Aug 2008 00:32:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_112857_33480783.1218299553700"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] bug fix for raid code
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
X-List-Received-Date: Sat, 09 Aug 2008 16:32:37 -0000

------=_Part_112857_33480783.1218299553700
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This patch fix an issue in raid0. mdadm set the disk size field in
super block to 0 for raid0, so the size of device (md0) will be 0.
This patch fix this by calculating the size of (md0) when
array->disk_size is 0.

Another problem is actually caused by qemu, but as it's the main
testing platform, I add it here as well. For cdrom drive, the size is
not accurate. When raid.c scans a cdrom drive, it read beyond the cd
limit, which cause qemu to halt. This patch add a field size_invalid
in the disk structure, and raid use this to avoid scanning cdrom
drives.

2008-08-09  Bean  <bean123ch@gmail.com>

	* disk/i386/pc/biodisk.c (grub_biosdisk_open): Set size_invalid for
	cdrom drive.

	* disk.raid.c (grub_raid_open): Calculte the raid0 disk size if
	array->disk_size is 0.
	(grub_raid_scan_device): Skip drive where size_invalid is set.

	* include/grub/disk.h (grub_disk): New field size_invalid.

	* kern/disk.c (grub_disk_open): Initialize field size_invalid to 0.

-- 
Bean

------=_Part_112857_33480783.1218299553700
Content-Type: text/x-diff; name=raid.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fjofxslz0
Content-Disposition: attachment; filename=raid.diff

ZGlmZiAtLWdpdCBhL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jIGIvZGlzay9pMzg2L3BjL2Jpb3Nk
aXNrLmMKaW5kZXggYzhmZDE0Mi4uZmY4ZWVkNCAxMDA2NDQKLS0tIGEvZGlzay9pMzg2L3BjL2Jp
b3NkaXNrLmMKKysrIGIvZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMKQEAgLTEyMSw2ICsxMjEsNyBA
QCBncnViX2Jpb3NkaXNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfZGlza190IGRpc2sp
CiAgICAgICBkYXRhLT5mbGFncyA9IEdSVUJfQklPU0RJU0tfRkxBR19MQkEgfCBHUlVCX0JJT1NE
SVNLX0ZMQUdfQ0RST007CiAgICAgICBkYXRhLT5zZWN0b3JzID0gMzI7CiAgICAgICB0b3RhbF9z
ZWN0b3JzID0gOTAwMDAwMDsgIC8qIFRPRE86IGdldCB0aGUgY29ycmVjdCBzaXplLiAgKi8KKyAg
ICAgIGRpc2stPnNpemVfaW52YWxpZCA9IDE7CiAgICAgfQogICBlbHNlIGlmIChkcml2ZSAmIDB4
ODApCiAgICAgewpkaWZmIC0tZ2l0IGEvZGlzay9yYWlkLmMgYi9kaXNrL3JhaWQuYwppbmRleCA3
MzFiZjFmLi40NGE1Y2IyIDEwMDY0NAotLS0gYS9kaXNrL3JhaWQuYworKysgYi9kaXNrL3JhaWQu
YwpAQCAtMTEzLDcgKzExMywxNyBAQCBncnViX3JhaWRfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwg
Z3J1Yl9kaXNrX3QgZGlzaykKICAgICB7CiAgICAgY2FzZSAwOgogICAgICAgLyogRklYTUU6IFJB
SUQwIGRpc2tzIGNhbiBoYXZlIGRpZmZlcmVudCBzaXplcyEgKi8KLSAgICAgIGRpc2stPnRvdGFs
X3NlY3RvcnMgPSBhcnJheS0+dG90YWxfZGV2cyAqIGFycmF5LT5kaXNrX3NpemU7CisgICAgICBp
ZiAoYXJyYXktPmRpc2tfc2l6ZSkKKyAgICAgICAgZGlzay0+dG90YWxfc2VjdG9ycyA9IGFycmF5
LT50b3RhbF9kZXZzICogYXJyYXktPmRpc2tfc2l6ZTsKKyAgICAgIGVsc2UKKyAgICAgICAgewor
ICAgICAgICAgIHVuc2lnbmVkIGk7CisKKyAgICAgICAgICBkaXNrLT50b3RhbF9zZWN0b3JzID0g
MDsKKyAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgYXJyYXktPnRvdGFsX2RldnM7IGkrKykKKyAg
ICAgICAgICAgIGRpc2stPnRvdGFsX3NlY3RvcnMgKz0gYXJyYXktPmRldmljZVtpXS0+dG90YWxf
c2VjdG9yczsKKyAgICAgICAgfQorCiAgICAgICBicmVhazsKIAogICAgIGNhc2UgMToKQEAgLTM2
NCw2ICszNzQsMTIgQEAgZ3J1Yl9yYWlkX3NjYW5fZGV2aWNlIChjb25zdCBjaGFyICpuYW1lKQog
ICBpZiAoIWRpc2spCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYgKGRpc2stPnNpemVfaW52YWxpZCkK
KyAgICB7CisgICAgICBncnViX2Rpc2tfY2xvc2UgKGRpc2spOworICAgICAgcmV0dXJuIDA7Cisg
ICAgfQorCiAgIC8qIFRoZSBzZWN0b3Igd2hlcmUgdGhlIFJBSUQgc3VwZXJibG9jayBpcyBzdG9y
ZWQsIGlmIGF2YWlsYWJsZS4gKi8KICAgc2l6ZSA9IGdydWJfZGlza19nZXRfc2l6ZSAoZGlzayk7
CiAgIHNlY3RvciA9IEdSVUJfUkFJRF9ORVdfU0laRV9TRUNUT1JTKHNpemUpOwpkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL2Rpc2suaCBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgKaW5kZXggMDQ5Y2M5
MS4uNzI0OGJlNiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2Rpc2suaAorKysgYi9pbmNsdWRl
L2dydWIvZGlzay5oCkBAIC05Myw2ICs5Myw5IEBAIHN0cnVjdCBncnViX2Rpc2sKICAgLyogVGhl
IHVuZGVybHlpbmcgZGlzayBkZXZpY2UuICAqLwogICBncnViX2Rpc2tfZGV2X3QgZGV2OwogCisg
IC8qIElmIHRvdGFsX3NlY3RvcnMgaXMgaW52YWxpZC4gICovCisgIGludCBzaXplX2ludmFsaWQ7
CisKICAgLyogVGhlIHRvdGFsIG51bWJlciBvZiBzZWN0b3JzLiAgKi8KICAgZ3J1Yl91aW50NjRf
dCB0b3RhbF9zZWN0b3JzOwogCmRpZmYgLS1naXQgYS9rZXJuL2Rpc2suYyBiL2tlcm4vZGlzay5j
CmluZGV4IGVkODI1MDYuLmVlMzU4OTAgMTAwNjQ0Ci0tLSBhL2tlcm4vZGlzay5jCisrKyBiL2tl
cm4vZGlzay5jCkBAIC0yMjcsNiArMjI3LDcgQEAgZ3J1Yl9kaXNrX29wZW4gKGNvbnN0IGNoYXIg
Km5hbWUpCiAgIGRpc2stPnJlYWRfaG9vayA9IDA7CiAgIGRpc2stPnBhcnRpdGlvbiA9IDA7CiAg
IGRpc2stPmRhdGEgPSAwOworICBkaXNrLT5zaXplX2ludmFsaWQgPSAwOwogICBkaXNrLT5uYW1l
ID0gZ3J1Yl9zdHJkdXAgKG5hbWUpOwogICBpZiAoISBkaXNrLT5uYW1lKQogICAgIGdvdG8gZmFp
bDsK
------=_Part_112857_33480783.1218299553700--


