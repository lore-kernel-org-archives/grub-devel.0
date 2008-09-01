Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka9Lf-0002x0-3O
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 09:21:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka9Ld-0002wg-5Y
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:21:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka9LZ-0002vu-Qg
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:21:36 -0400
Received: from [199.232.76.173] (port=38279 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka9LZ-0002vr-MB
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:21:33 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:41148)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ka9LZ-000167-AK
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:21:33 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1130202tia.10
	for <grub-devel@gnu.org>; Mon, 01 Sep 2008 06:21:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=MIJ39rOSkwlrUyzOs5DSAQcGhjxyvv9jhue7EJMfmS0=;
	b=UfQcjutw8k5GV6l4GVAgjsk00vJSAjxzJAlubP2vzhDKOla0TMYaKiQoZJohbOsMHO
	xpJab7wiz9qZEFgH+mgye4DFg73Spo5f0NfRnPrdzNoVC/9AUAeJ92b0gnXGQ4BcRD1k
	sPNacOAyeqEdMTMsFK3KmsdLJbK1sgotymiCw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=MaGFXWyKtfrOB+gJezqrwjhzcZAhIZWRR7u7mlLWXRoDJPtLpktffYMdFoA4D3zT5D
	71gzb8VbOUxLt8CvE5wiSbxEvGTd8DGj9agn8SDtexpNiPpdH4zYZkP1PW5hCK9nkclU
	cqJRog9dTht+49Sqj6xbaHBqFho8g4M3DDPCk=
Received: by 10.110.21.4 with SMTP id 4mr3452960tiu.18.1220275290191;
	Mon, 01 Sep 2008 06:21:30 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Mon, 1 Sep 2008 06:21:30 -0700 (PDT)
Message-ID: <ca0f59980809010621m3bb6b624la210f917312098f5@mail.gmail.com>
Date: Mon, 1 Sep 2008 21:21:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_104332_13657246.1220275290158"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] bug fix for ata.c and scsi.c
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
X-List-Received-Date: Mon, 01 Sep 2008 13:21:37 -0000

------=_Part_104332_13657246.1220275290158
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

2008-09-01  Bean  <bean123ch@gmail.com>

	* disk/ata.c (grub_apapi_open): Initialize devfnd, no need to set
	scsi->name and scsi->luns, as they will be set in grub_scsi_open.

	* disk/scsi.c (grub_scsi_open): Don't call p->close (scsi) here when
	error occurs, as grub_disk_open will call grub_disk_close, which will
	call p->close (scsi).

-- 
Bean

------=_Part_104332_13657246.1220275290158
Content-Type: text/x-diff; name=ata.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fkl4ao690
Content-Disposition: attachment; filename=ata.diff

ZGlmZiAtLWdpdCBhL2Rpc2svYXRhLmMgYi9kaXNrL2F0YS5jCmluZGV4IGFiNGExZGEuLjIxNGEy
Y2EgMTAwNjQ0Ci0tLSBhL2Rpc2svYXRhLmMKKysrIGIvZGlzay9hdGEuYwpAQCAtODkxLDcgKzg5
MSw3IEBAIHN0YXRpYyBncnViX2Vycl90CiBncnViX2F0YXBpX29wZW4gKGNvbnN0IGNoYXIgKm5h
bWUsIHN0cnVjdCBncnViX3Njc2kgKnNjc2kpCiB7CiAgIHN0cnVjdCBncnViX2F0YV9kZXZpY2Ug
KmRldjsKLSAgc3RydWN0IGdydWJfYXRhX2RldmljZSAqZGV2Zm5kOworICBzdHJ1Y3QgZ3J1Yl9h
dGFfZGV2aWNlICpkZXZmbmQgPSAwOwogCiAgIGZvciAoZGV2ID0gZ3J1Yl9hdGFfZGV2aWNlczsg
ZGV2OyBkZXYgPSBkZXYtPm5leHQpCiAgICAgewpAQCAtOTExLDggKzkxMSw2IEBAIGdydWJfYXRh
cGlfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwgc3RydWN0IGdydWJfc2NzaSAqc2NzaSkKICAgICBy
ZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfVU5LTk9XTl9ERVZJQ0UsICJObyBzdWNoIEFUQVBJ
IGRldmljZSIpOwogCiAgIHNjc2ktPmRhdGEgPSBkZXZmbmQ7Ci0gIHNjc2ktPm5hbWUgPSBncnVi
X3N0cmR1cCAobmFtZSk7Ci0gIHNjc2ktPmx1bnMgPSAxOwogCiAgIHJldHVybiBHUlVCX0VSUl9O
T05FOwogfQpkaWZmIC0tZ2l0IGEvZGlzay9zY3NpLmMgYi9kaXNrL3Njc2kuYwppbmRleCAwMWVm
MDRlLi5lODIyNzMyIDEwMDY0NAotLS0gYS9kaXNrL3Njc2kuYworKysgYi9kaXNrL3Njc2kuYwpA
QCAtMjU1LDcgKzI1NSw2IEBAIGdydWJfc2NzaV9vcGVuIChjb25zdCBjaGFyICpuYW1lLCBncnVi
X2Rpc2tfdCBkaXNrKQogCSAgc2NzaS0+bmFtZSA9IGdydWJfc3RyZHVwIChuYW1lKTsKIAkgIGlm
ICghIHNjc2ktPm5hbWUpCiAJICAgIHsKLQkgICAgICBwLT5jbG9zZSAoc2NzaSk7CiAJICAgICAg
cmV0dXJuIGdydWJfZXJybm87CiAJICAgIH0KIApAQCAtMjY1LDcgKzI2NCw2IEBAIGdydWJfc2Nz
aV9vcGVuIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQogCSAgaWYgKGVycikK
IAkgICAgewogCSAgICAgIGdydWJfZHByaW50ZiAoInNjc2kiLCAiaW5xdWlyeSBmYWlsZWRcbiIp
OwotCSAgICAgIHAtPmNsb3NlIChzY3NpKTsKIAkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKIAkg
ICAgfQogCkBAIC0yNzcsNyArMjc1LDYgQEAgZ3J1Yl9zY3NpX29wZW4gKGNvbnN0IGNoYXIgKm5h
bWUsIGdydWJfZGlza190IGRpc2spCiAJICBpZiAoc2NzaS0+ZGV2dHlwZSAhPSBncnViX3Njc2lf
ZGV2dHlwZV9kaXJlY3QKIAkgICAgICAmJiBzY3NpLT5kZXZ0eXBlICE9IGdydWJfc2NzaV9kZXZ0
eXBlX2Nkcm9tKQogCSAgICB7Ci0JICAgICAgcC0+Y2xvc2UgKHNjc2kpOwogCSAgICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwKIAkJCQkgInVua25vd24gU0NT
SSBkZXZpY2UiKTsKIAkgICAgfQpAQCAtMjkxLDcgKzI4OCw2IEBAIGdydWJfc2NzaV9vcGVuIChj
b25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQogCSAgaWYgKGVycikKIAkgICAgewog
CSAgICAgIGdydWJfZHByaW50ZiAoInNjc2kiLCAiUkVBRCBDQVBBQ0lUWSBmYWlsZWRcbiIpOwot
CSAgICAgIHAtPmNsb3NlIChzY3NpKTsKIAkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKIAkgICAg
fQogCg==
------=_Part_104332_13657246.1220275290158--


