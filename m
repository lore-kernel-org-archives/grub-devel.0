Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JyOzH-0002Xd-RY
	for mharc-grub-devel@gnu.org; Tue, 20 May 2008 06:22:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JyOzF-0002Wl-4l
	for grub-devel@gnu.org; Tue, 20 May 2008 06:22:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JyOzE-0002WF-8B
	for grub-devel@gnu.org; Tue, 20 May 2008 06:22:28 -0400
Received: from [199.232.76.173] (port=55154 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JyOzD-0002Vx-Ok
	for grub-devel@gnu.org; Tue, 20 May 2008 06:22:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:5152)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JyOzD-0005M9-Dh
	for grub-devel@gnu.org; Tue, 20 May 2008 06:22:27 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1431483tia.10
	for <grub-devel@gnu.org>; Tue, 20 May 2008 03:22:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=vDbKFyjB87j9HYef6NoVVMgUYb2QL+n3nTITDyKIThk=;
	b=ZhUJUg+krc+DAkHmOlXRiUSjSn3PUBb7gg/MRdhIcxm7H84NyESwDpdgr5Zhn1qUF5jqKXsO8tG4PXZ4C5kPk0ikWWpiN/zaW8ckWFzpAwecsZ413aOO9MRgnSr34lpOJGDNYjTYN2EHcBhNnRmiCxHBJalQ2cxDtKGRHDQOD1U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=nFMgJ/t5jLZCotvIJzfRuCwBy9Junj1RaAmrm2k26sxFjdF8nLUsDNQa2b47c5obbqUJRdEnGhRyebbkehWkIXmtk8SdY/Q29/gc2eBZFmbEYvQN5D9b3ngBtj+vFeTaQboQY7QxQYv9yuiCpXrlQDQykm4gIwV35eeMujZqmac=
Received: by 10.110.7.18 with SMTP id 18mr1066064tig.39.1211278945336;
	Tue, 20 May 2008 03:22:25 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 20 May 2008 03:22:25 -0700 (PDT)
Message-ID: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
Date: Tue, 20 May 2008 18:22:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_7095_2506254.1211278945353"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Tue, 20 May 2008 10:22:29 -0000

------=_Part_7095_2506254.1211278945353
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

For normal boot, the root device is passed to core.img in preloader.
However, if we load grub2 using linux header, there is no way to know
the root device. This patch add a new module findroot that can be used
to scan the root directory at startup.

One important usage is to create a grub2 boot file for vista boot loader:

mkimage -o g2ntfs.img pc ntfs biosdisk findroot
cat lnxboot.img g2ntfs.img > g2ntfs.mbr

The result g2ntfs.mbr is within 32K, which can be loaded by vista in
one pass, no need to use the g2ldr.mbr anymore. The findroot modules
ensure that prefix is set properly before switching to normal mode.

If findroot is not used to create core.img, the original booting method remains.

-- 
Bean

------=_Part_7095_2506254.1211278945353
Content-Type: text/plain; name=findroot.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fggc6f4y0
Content-Disposition: attachment; filename=findroot.diff

ZGlmZiAtLWdpdCBhL2NvbmYvaTM4Ni1wYy5ybWsgYi9jb25mL2kzODYtcGMucm1rCmluZGV4IDM3
YTlmNWIuLjg5YWQ4NjEgMTAwNjQ0Ci0tLSBhL2NvbmYvaTM4Ni1wYy5ybWsKKysrIGIvY29uZi9p
Mzg2LXBjLnJtawpAQCAtMTU1LDcgKzE1NSw3IEBAIHBrZ2xpYl9NT0RVTEVTID0gYmlvc2Rpc2su
bW9kIF9jaGFpbi5tb2QgX2xpbnV4Lm1vZCBsaW51eC5tb2Qgbm9ybWFsLm1vZCBcCiAJdmJlLm1v
ZCB2YmV0ZXN0Lm1vZCB2YmVpbmZvLm1vZCB2aWRlby5tb2QgZ2Z4dGVybS5tb2QgXAogCXZpZGVv
dGVzdC5tb2QgcGxheS5tb2QgYml0bWFwLm1vZCB0Z2EubW9kIGNwdWlkLm1vZCBzZXJpYWwubW9k
CVwKIAlhdGEubW9kIHZnYS5tb2QgbWVtZGlzay5tb2QganBlZy5tb2QgcG5nLm1vZCBwY2kubW9k
IGxzcGNpLm1vZCBcCi0JYW91dC5tb2QgX2JzZC5tb2QgYnNkLm1vZAorCWFvdXQubW9kIF9ic2Qu
bW9kIGJzZC5tb2QgZmluZHJvb3QubW9kCiAKICMgRm9yIGJpb3NkaXNrLm1vZC4KIGJpb3NkaXNr
X21vZF9TT1VSQ0VTID0gZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMKQEAgLTMyMiw0ICszMjIsOSBA
QCBic2RfbW9kX1NPVVJDRVMgPSBsb2FkZXIvaTM4Ni9ic2Rfbm9ybWFsLmMKIGJzZF9tb2RfQ0ZM
QUdTID0gJChDT01NT05fQ0ZMQUdTKQogYnNkX21vZF9MREZMQUdTID0gJChDT01NT05fTERGTEFH
UykKIAorIyBGb3IgZmluZHJvb3QubW9kLgorZmluZHJvb3RfbW9kX1NPVVJDRVMgPSBrZXJuL2Zp
bmRyb290LmMKK2ZpbmRyb290X21vZF9DRkxBR1MgPSAkKENPTU1PTl9DRkxBR1MpCitmaW5kcm9v
dF9tb2RfTERGTEFHUyA9ICQoQ09NTU9OX0xERkxBR1MpCisKIGluY2x1ZGUgJChzcmNkaXIpL2Nv
bmYvY29tbW9uLm1rCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9rZXJuZWwuaCBi
L2luY2x1ZGUvZ3J1Yi9pMzg2L3BjL2tlcm5lbC5oCmluZGV4IDQzYThkNWIuLmMzNWI4ZDQgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3BjL2tlcm5lbC5oCisrKyBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L3BjL2tlcm5lbC5oCkBAIC02OCw3ICs2OCw3IEBAIGV4dGVybiBncnViX2ludDMyX3Qg
Z3J1Yl9tZW1kaXNrX2ltYWdlX3NpemU7CiAKIC8qIFRoZSBwcmVmaXggd2hpY2ggcG9pbnRzIHRv
IHRoZSBkaXJlY3Rvcnkgd2hlcmUgR1JVQiBtb2R1bGVzIGFuZCBpdHMKICAgIGNvbmZpZ3VyYXRp
b24gZmlsZSBhcmUgbG9jYXRlZC4gICovCi1leHRlcm4gY2hhciBncnViX3ByZWZpeFtdOworZXh0
ZXJuIGNoYXIgRVhQT1JUX1ZBUihncnViX3ByZWZpeCkgW107CiAKIC8qIFRoZSBib290IEJJT1Mg
ZHJpdmUgbnVtYmVyLiAgKi8KIGV4dGVybiBncnViX2ludDMyX3QgRVhQT1JUX1ZBUihncnViX2Jv
b3RfZHJpdmUpOwpkaWZmIC0tZ2l0IGEva2Vybi9maW5kcm9vdC5jIGIva2Vybi9maW5kcm9vdC5j
Cm5ldyBmaWxlIG1vZGUgMTAwNzU1CmluZGV4IDAwMDAwMDAuLjZhNmNjNjkKLS0tIC9kZXYvbnVs
bAorKysgYi9rZXJuL2ZpbmRyb290LmMKQEAgLTAsMCArMSw3NyBAQAorLyogZmluZHJvb3QuYyAt
IHNlYXJjaCBmb3Igcm9vdCBkZXZpY2UgKi8KKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZp
ZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAwOCAgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRp
c3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAgdGhlIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IK
KyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAqICBHUlVCIGlz
IGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0
IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkg
b2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBP
U0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0
YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNl
ZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworI2luY2x1ZGUgPGdydWIv
dHlwZXMuaD4KKyNpbmNsdWRlIDxncnViL21pc2MuaD4KKyNpbmNsdWRlIDxncnViL21tLmg+Cisj
aW5jbHVkZSA8Z3J1Yi9lcnIuaD4KKyNpbmNsdWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1
Yi9kZXZpY2UuaD4KKyNpbmNsdWRlIDxncnViL2ZpbGUuaD4KKyNpbmNsdWRlIDxncnViL2Vudi5o
PgorI2luY2x1ZGUgPGdydWIvbWFjaGluZS9rZXJuZWwuaD4KKworI2RlZmluZSBLRVJORUxfRklM
RQkiL25vcm1hbC5tb2QiCisKK3N0YXRpYyB2b2lkCitmaW5kX3Jvb3QgKHZvaWQpCit7CisgIGNo
YXIgKmJ1ZiA9IDA7CisgIGF1dG8gaW50IGl0ZXJhdGVfZGV2aWNlIChjb25zdCBjaGFyICpuYW1l
KTsKKworICBpbnQgaXRlcmF0ZV9kZXZpY2UgKGNvbnN0IGNoYXIgKm5hbWUpCisgICAgeworICAg
ICAgZ3J1Yl9zaXplX3QgbGVuOworICAgICAgY2hhciAqcDsKKyAgICAgIGdydWJfZmlsZV90IGZp
bGU7CisKKyAgICAgIGxlbiA9IGdydWJfc3RybGVuIChuYW1lKSArIDIgKyBncnViX3N0cmxlbiAo
Z3J1Yl9wcmVmaXgpICsKKyAgICAgICAgICAgIHNpemVvZiAoS0VSTkVMX0ZJTEUpOworCisgICAg
ICBwID0gZ3J1Yl9yZWFsbG9jIChidWYsIGxlbik7CisgICAgICBpZiAoISBwKQorCXJldHVybiAx
OworCisgICAgICBidWYgPSBwOworICAgICAgZ3J1Yl9zcHJpbnRmIChidWYsICIoJXMpJXMiIEtF
Uk5FTF9GSUxFLCBuYW1lLCBncnViX3ByZWZpeCk7CisKKyAgICAgIGZpbGUgPSBncnViX2ZpbGVf
b3BlbiAoYnVmKTsKKyAgICAgIGlmIChmaWxlKQorCXsKKyAgICAgICAgICBidWZbZ3J1Yl9zdHJs
ZW4gKG5hbWUpICsgMiArIGdydWJfc3RybGVuIChncnViX3ByZWZpeCldID0gMDsKKyAgICAgICAg
ICBncnViX2Vudl9zZXQgKCJwcmVmaXgiLCBidWYpOworCisgICAgICAgICAgZ3J1Yl9maWxlX2Ns
b3NlIChmaWxlKTsKKworICAgICAgICAgIHJldHVybiAxOworCX0KKworICAgICAgZ3J1Yl9lcnJu
byA9IEdSVUJfRVJSX05PTkU7CisgICAgICByZXR1cm4gMDsKKyAgICB9CisKKyAgZ3J1Yl9kZXZp
Y2VfaXRlcmF0ZSAoaXRlcmF0ZV9kZXZpY2UpOworCisgIGdydWJfZnJlZSAoYnVmKTsKK30KKwor
R1JVQl9NT0RfSU5JVChmaW5kcm9vdCkKK3sKKyAgZmluZF9yb290ICgpOworfQpkaWZmIC0tZ2l0
IGEva2Vybi9tYWluLmMgYi9rZXJuL21haW4uYwppbmRleCAwOWRlMDNhLi5hN2UxZTRmIDEwMDY0
NAotLS0gYS9rZXJuL21haW4uYworKysgYi9rZXJuL21haW4uYwpAQCAtMTI0LDcgKzEyNCw5IEBA
IGdydWJfbWFpbiAodm9pZCkKIAogICAvKiBJdCBpcyBiZXR0ZXIgdG8gc2V0IHRoZSByb290IGRl
dmljZSBhcyBzb29uIGFzIHBvc3NpYmxlLAogICAgICBmb3IgY29udmVuaWVuY2UuICAqLwotICBn
cnViX21hY2hpbmVfc2V0X3ByZWZpeCAoKTsKKyAgaWYgKCEgZ3J1Yl9lbnZfZ2V0ICgicHJlZml4
IikpCisgICAgZ3J1Yl9tYWNoaW5lX3NldF9wcmVmaXggKCk7CisKICAgZ3J1Yl9zZXRfcm9vdF9k
ZXYgKCk7CiAKICAgLyogTG9hZCB0aGUgbm9ybWFsIG1vZGUgbW9kdWxlLiAgKi8K
------=_Part_7095_2506254.1211278945353--


