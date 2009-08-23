Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfBgU-0004Cq-IE
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:56:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfBgR-0004CF-NT
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:56:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfBgN-0004BG-1E
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:56:27 -0400
Received: from [199.232.76.173] (port=45477 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfBgM-0004BA-52
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:56:22 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:37733)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfBgL-000620-Cf
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:56:21 -0400
Received: by ewy7 with SMTP id 7so1719608ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:56:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=+FzBvjG0QzgGbaMZTx2bl1+vB7ZdfPTmb93CVay/Kcw=;
	b=Q7pdEg9uOGZ9ooMlkHLLy7CZNaF5CDGobHTEMXK3t5SiT6mcOna/0IWC4UOr7a9YP1
	pqOT85KbiRGGJRANuGxzLyYkKSHqdxqHFr4yx4hC+6MVbKfJ/4CJ+B8GD6rWqoDuXwGW
	MD5YxSD9FzLrzRJ8H1s90WqMPNcSUK9hFjbts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=q/ZvUd2CH76yUBzkHg/Y7tzbBObjER3Y9Fdow11cDCJb7cikSfvFpZYfI06TtmEAmP
	x86WJQhJWmosyST+tPGDbNRu1Bq1DROnB9wp5IFJ+1n322LYwsNw4aT4WbZDqZoTCPER
	FPA1lr2rEVlBAg4Xjy0jugKCw2eQWTFEQgSn0=
MIME-Version: 1.0
Received: by 10.210.19.16 with SMTP id 16mr3056942ebs.25.1251028580057; Sun, 
	23 Aug 2009 04:56:20 -0700 (PDT)
Date: Sun, 23 Aug 2009 13:56:20 +0200
Message-ID: <d7ead6de0908230456j2d45489ei96680a3927ae1952@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd1e0281e41860471cdcac2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Support --no-smp and --no-acpi for NetBSD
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
X-List-Received-Date: Sun, 23 Aug 2009 11:56:28 -0000

--000e0cd1e0281e41860471cdcac2
Content-Type: text/plain; charset=ISO-8859-1

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--000e0cd1e0281e41860471cdcac2
Content-Type: text/plain; charset=US-ASCII; name="netbsdacpi.diff"
Content-Disposition: attachment; filename="netbsdacpi.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fypq3o6j0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA2Y2YxMWE2Li45MmQ4ZDgw
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTQgQEAK
IDIwMDktMDgtMjMgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CVN1cHBvcnQgLS1uby1zbXAgYW5kIC0tbm8tYWNwaSBmb3IgTmV0QlNELgorCisJKiBpbmNsdWRl
L2dydWIvaTM4Ni9ic2QuaCAoTkVUQlNEX0FCX05PU01QKTogTmV3IGRlZmluaXRpb24uCisJKE5F
VEJTRF9BQl9OT0FDUEkpOiBMaWtld2lzZS4KKwkqIGxvYWRlci9pMzg2L2JzZC5jIChuZXRic2Rf
b3B0cyk6IE5ldyBlbnRyaWVzIG5vLXNtcCBhbmQgbm8tYWNwaS4KKwkobmV0YnNkX2ZsYWdzKTog
QWRkIE5FVEJTRF9BQl9OT1NNUCwgTkVUQlNEX0FCX05PQUNQSS4KKworMjAwOS0wOC0yMyAgVmxh
ZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCiAJKiBsb2FkZXIvaTM4Ni9i
c2QuYyAoZnJlZWJzZF9vcHRzKTogUmV3cml0dGVuIHRvIHVzZSBleHRjbWQuCiAJKG9wZW5ic2Rf
b3B0cyk6IExpa2V3aXNlLgogCShuZXRic2Rfb3B0cyk6IExpa2V3aXNlLgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2kzODYvYnNkLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9ic2QuaAppbmRleCAx
MTdlZDVjLi5mMzlmYzlkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9ic2QuaAorKysg
Yi9pbmNsdWRlL2dydWIvaTM4Ni9ic2QuaApAQCAtMTg5LDYgKzE4OSw4IEBAIHN0cnVjdCBncnVi
X29wZW5ic2RfYm9vdGFyZ3MKICNkZWZpbmUgTkVUQlNEX0FCX1ZFUkJPU0UJKDEgPDwgMTcpIC8q
IGJvb3QgdmVyYm9zZWx5ICovCiAjZGVmaW5lIE5FVEJTRF9BQl9TSUxFTlQJKDEgPDwgMTgpIC8q
IGJvb3Qgc2lsZW50bHkgKi8KICNkZWZpbmUgTkVUQlNEX0FCX0RFQlVHCQkoMSA8PCAxOSkgLyog
Ym9vdCB3aXRoIGRlYnVnIG1lc3NhZ2VzICovCisjZGVmaW5lIE5FVEJTRF9BQl9OT1NNUAkJKDEg
PDwgMjgpIC8qIEJvb3Qgd2l0aG91dCBTTVAgc3VwcG9ydC4gICovCisjZGVmaW5lIE5FVEJTRF9B
Ql9OT0FDUEkgICAgICAgICgxIDw8IDI5KSAvKiBCb290IHdpdGhvdXQgQUNQSSBzdXBwb3J0LiAg
Ki8KIAogc3RydWN0IGdydWJfbmV0YnNkX2Jvb3RpbmZvCiB7CmRpZmYgLS1naXQgYS9sb2FkZXIv
aTM4Ni9ic2QuYyBiL2xvYWRlci9pMzg2L2JzZC5jCmluZGV4IGQ1ZjY3N2EuLjEwYjkyZTMgMTAw
NjQ0Ci0tLSBhL2xvYWRlci9pMzg2L2JzZC5jCisrKyBiL2xvYWRlci9pMzg2L2JzZC5jCkBAIC0x
MDMsNiArMTAzLDggQEAgc3RhdGljIGNvbnN0IGdydWJfdWludDMyX3Qgb3BlbmJzZF9mbGFnc1td
ID0KIAogc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gbmV0YnNkX29wdHNbXSA9
CiAgIHsKKyAgICB7Im5vLXNtcCIsICcxJywgMCwgIkRpc2FibGUgU01QLiIsIDAsIDB9LAorICAg
IHsibm8tYWNwaSIsICcyJywgMCwgIkRpc2FibGUgQUNQSS4iLCAwLCAwfSwKICAgICB7ImFza25h
bWUiLCAnYScsIDAsICJBc2sgZm9yIGZpbGUgbmFtZSB0byByZWJvb3QgZnJvbS4iLCAwLCAwfSwK
ICAgICB7ImhhbHQiLCAnYicsIDAsICJEb24ndCByZWJvb3QsIGp1c3QgaGFsdC4iLCAwLCAwfSwK
ICAgICB7ImNvbmZpZyIsICdjJywgMCwgIkNoYW5nZSBjb25maWd1cmVkIGRldmljZXMuIiwgMCwg
MH0sCkBAIC0xMTgsMTAgKzEyMCwxMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29w
dGlvbiBuZXRic2Rfb3B0c1tdID0KIAogc3RhdGljIGNvbnN0IGdydWJfdWludDMyX3QgbmV0YnNk
X2ZsYWdzW10gPQogewotICBORVRCU0RfUkJfQVNLTkFNRSwgTkVUQlNEX1JCX0hBTFQsIE5FVEJT
RF9SQl9VU0VSQ09ORklHLAotICBORVRCU0RfUkJfS0RCLCBORVRCU0RfUkJfTUlOSVJPT1QsIE5F
VEJTRF9BQl9RVUlFVCwKLSAgTkVUQlNEX1JCX1NJTkdMRSwgTkVUQlNEX0FCX1ZFUkJPU0UsIE5F
VEJTRF9BQl9ERUJVRywKLSAgTkVUQlNEX0FCX1NJTEVOVCwgMAorICBORVRCU0RfQUJfTk9TTVAs
IE5FVEJTRF9BQl9OT0FDUEksIE5FVEJTRF9SQl9BU0tOQU1FLAorICBORVRCU0RfUkJfSEFMVCwg
TkVUQlNEX1JCX1VTRVJDT05GSUcsIE5FVEJTRF9SQl9LREIsCisgIE5FVEJTRF9SQl9NSU5JUk9P
VCwgTkVUQlNEX0FCX1FVSUVULCBORVRCU0RfUkJfU0lOR0xFLAorICBORVRCU0RfQUJfVkVSQk9T
RSwgTkVUQlNEX0FCX0RFQlVHLCBORVRCU0RfQUJfU0lMRU5ULCAwCiB9OwogCiBzdGF0aWMgdm9p
ZAo=
--000e0cd1e0281e41860471cdcac2--


