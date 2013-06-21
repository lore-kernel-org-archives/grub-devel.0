Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UpxZP-0007R6-RC
	for mharc-grub-devel@gnu.org; Fri, 21 Jun 2013 05:23:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51597)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UpxZM-0007Md-Ut
	for grub-devel@gnu.org; Fri, 21 Jun 2013 05:23:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UpxZL-0007Qk-KM
	for grub-devel@gnu.org; Fri, 21 Jun 2013 05:23:48 -0400
Received: from mail-ie0-x22d.google.com ([2607:f8b0:4001:c03::22d]:39169)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UpxZL-0007Qb-FU
	for grub-devel@gnu.org; Fri, 21 Jun 2013 05:23:47 -0400
Received: by mail-ie0-f173.google.com with SMTP id k13so18992944iea.32
	for <grub-devel@gnu.org>; Fri, 21 Jun 2013 02:23:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=e1RUOyl9QB5ZE5R1P1lXyhOOCQruUmrPxbZEsC7sUg4=;
	b=QcNykq/JIlGvfxU4knZopYXqEhNle5T0U1pHxOs6CWG5R8+cBZHqRH8KNEA3f2owt2
	Dny0EzIxk8dhT9GEkqWtOLInBVr5sOc6IylfRZtSLnMh8Mks/57X61U0VWGnwQYZQxNC
	AXAlGONxG6rIr59hAo0s7mNEYExWrOTml3bh8jzNWwPPNMJ9Jdjj+YT7Ubk+7yAnU3f8
	d2J8siQqSnleHH/y7chsAErMnbs4mBPv9ew8UEzDdKdm6WDf0KPqxLrTccMPgGm/NVfP
	wz8ODJB6Tb5L5Bq2cKBMoJGTG/xYkuzcPusBpEc285lDuXTJO64BFNL4hbRQ4ZL44pv/
	hrgA==
MIME-Version: 1.0
X-Received: by 10.50.22.98 with SMTP id c2mr1722749igf.52.1371806626609; Fri,
	21 Jun 2013 02:23:46 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.64.170.104 with HTTP; Fri, 21 Jun 2013 02:23:46 -0700 (PDT)
Date: Fri, 21 Jun 2013 17:23:46 +0800
X-Google-Sender-Auth: Lm-njtmhp_7p_7VHVXh5zNwconw
Message-ID: <CAOx4COVgfbdjQnJzNOPmkfJq_Mk+EodqOWrsBt-B7T55kp7acw@mail.gmail.com>
Subject: i386/pc/chainloader.c fails with syntax like chainloader (hd1,
	msdos1)+1
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=089e0158bb1aae015c04dfa69e29
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Jun 2013 09:23:50 -0000

--089e0158bb1aae015c04dfa69e29
Content-Type: text/plain; charset=ISO-8859-1

Hi,

The i386/pc/chainloader.c hangs when attempting to chainload other
disk's boot sector (or mbr) with a syntax like this. Say if current
environment setting root=hd0,msdos2.

  $ chainloader (hd1,msdos1)+1

However doing it this way always works.

  $ set root=hd1,msdos1
  $ chainloader +1

I suppose the first syntax is valid as it should override $root [1]
thus two cases should have identical result. But looking into the
chainloader source it seems that the $root is always used to obtain
the boot drive number and partition table. So there's a discrepancy if
root is not set to the chainloader device which is explicitly
specified in file.

The attached file fixes the problem for me, I'd like to contribute if
you think this is a problem or how to improve the patch.

[1] http://www.gnu.org/software/grub/manual/grub.html#root
[2] http://www.gnu.org/software/grub/manual/grub.html#chainloader

Thanks,
Michael

--089e0158bb1aae015c04dfa69e29
Content-Type: text/x-patch; charset=US-ASCII; name="chainloader-drive-number.patch"
Content-Disposition: attachment; filename="chainloader-drive-number.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hi763yve0

SW5kZXg6IGdydWItMi4wMC9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwo9
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09Ci0tLSBncnViLTIuMDAub3JpZy9ncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvY2hh
aW5sb2FkZXIuYworKysgZ3J1Yi0yLjAwL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9jaGFpbmxv
YWRlci5jCkBAIC0zOSw2ICszOSw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9mYXQuaD4KICNpbmNsdWRl
IDxncnViL250ZnMuaD4KICNpbmNsdWRlIDxncnViL2kzODYvcmVsb2NhdG9yLmg+CisjaW5jbHVk
ZSA8Z3J1Yi9lbnYuaD4KIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogCkBAIC0xNDks
NiArMTUwLDcgQEAgZ3J1Yl9jaGFpbmxvYWRlcl9jbWQgKGNvbnN0IGNoYXIgKmZpbGVuYQogICBp
bnQgZHJpdmUgPSAtMTsKICAgZ3J1Yl9hZGRyX3QgcGFydF9hZGRyID0gMDsKICAgZ3J1Yl91aW50
OF90ICpicywgKnB0YWJsZTsKKyAgY29uc3QgY2hhciAqYmlvc251bTsKIAogICByZWwgPSBncnVi
X3JlbG9jYXRvcl9uZXcgKCk7CiAgIGlmICghcmVsKQpAQCAtMTk4LDExICsyMDAsMjggQEAgZ3J1
Yl9jaGFpbmxvYWRlcl9jbWQgKGNvbnN0IGNoYXIgKmZpbGVuYQogICAgICAgZ290byBmYWlsOwog
ICAgIH0KIAotICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwogCi0gIC8qIE9idGFpbiB0aGUgcGFy
dGl0aW9uIHRhYmxlIGZyb20gdGhlIHJvb3QgZGV2aWNlLiAgKi8KLSAgZHJpdmUgPSBncnViX2dl
dF9yb290X2Jpb3NudW1iZXIgKCk7Ci0gIGRldiA9IGdydWJfZGV2aWNlX29wZW4gKDApOworICAv
KiBPYnRhaW4gdGhlIHBhcnRpdGlvbiB0YWJsZSBmcm9tIHRoZSBsb2FkZWQgZGV2aWNlLiAgKi8K
KyAgZGV2ID0gZmlsZS0+ZGV2aWNlOworICBiaW9zbnVtID0gZ3J1Yl9lbnZfZ2V0ICgiYmlvc251
bSIpOworCisgIGlmIChiaW9zbnVtKQorICAgIHsKKyAgICAgIGRyaXZlID0gZ3J1Yl9zdHJ0b3Vs
IChiaW9zbnVtLCAwLCAwKTsKKyAgICB9CisgIGVsc2UKKyAgICB7CisgICAgICBpZiAoZGV2LT5k
aXNrICYmIGRldi0+ZGlzay0+ZGV2CisgICAgICAgICAgJiYgZGV2LT5kaXNrLT5kZXYtPmlkID09
IEdSVUJfRElTS19ERVZJQ0VfQklPU0RJU0tfSUQpCisgICAgICAgIGRyaXZlID0gKGludCkgZGV2
LT5kaXNrLT5pZDsKKyAgICB9CisKKyAgaWYgKGRyaXZlID09IC0xKQorICAgIHsKKyAgICAgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9OVU1CRVIsICJpbnZhbGlkIGJpb3NudW0iKTsKKyAgICAg
IGdvdG8gZmFpbDsKKyAgICB9CisKICAgaWYgKGRldiAmJiBkZXYtPmRpc2sgJiYgZGV2LT5kaXNr
LT5wYXJ0aXRpb24pCiAgICAgewogICAgICAgZ3J1Yl9kaXNrX3QgZGlzayA9IGRldi0+ZGlzazsK
QEAgLTIyNSwxNSArMjQ0LDE0IEBAIGdydWJfY2hhaW5sb2FkZXJfY21kIChjb25zdCBjaGFyICpm
aWxlbmEKICAgaWYgKGZsYWdzICYgR1JVQl9DSEFJTkxPQURFUl9CUEIpCiAgICAgZ3J1Yl9jaGFp
bmxvYWRlcl9wYXRjaF9icGIgKCh2b2lkICopIDB4N0MwMCwgZGV2LCBkcml2ZSk7CiAKLSAgaWYg
KGRldikKLSAgICBncnViX2RldmljZV9jbG9zZSAoZGV2KTsKLSAKICAgLyogSWdub3JlIGVycm9y
cy4gUGVyaGFwcyBpdCdzIG5vdCBmYXRhbC4gICovCiAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9O
T05FOwogCiAgIGJvb3RfZHJpdmUgPSBkcml2ZTsKICAgYm9vdF9wYXJ0X2FkZHIgPSBwYXJ0X2Fk
ZHI7CiAKKyAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKKwogICBncnViX2xvYWRlcl9zZXQgKGdy
dWJfY2hhaW5sb2FkZXJfYm9vdCwgZ3J1Yl9jaGFpbmxvYWRlcl91bmxvYWQsIDEpOwogICByZXR1
cm47CiAK
--089e0158bb1aae015c04dfa69e29--

