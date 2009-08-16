Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MclgJ-00049f-PA
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 15:46:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MclgH-00049X-BN
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:46:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MclgB-00049L-Tu
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:46:16 -0400
Received: from [199.232.76.173] (port=40709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MclgB-00049I-Ol
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:46:11 -0400
Received: from rv-out-0708.google.com ([209.85.198.250]:3966)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MclgB-0004Ue-As
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:46:11 -0400
Received: by rv-out-0708.google.com with SMTP id f25so971944rvb.6
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 12:46:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=8nfqGqMvDDcUd3H3/XzEYHrHG7pxy9kFbE3eRNMyv78=;
	b=ThLjhAnXDO2o7GWvdISfNWPl0DTSRkLf/qzfcFfez3D4mdSJ8aAWfZqqZZE8Hp2hUz
	dMdU9h7UwVhqyslRQNelB48v+5FnWN+FPgvkauJLQnHAXN2IWB6X+05MyZX2bDfBZODV
	arkTZKSgaHknSViJe2ZBrMWufGkVLPKlaC0Tg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=kdjgTPZtKh4dosq5AtExc35d94Jvgxa5gz2MMkhiLxPMmAYTt8cSStBm/V5TGW5U95
	ekcIIFRoCJgMuaKtGh5K3P0VBDk1q7aUri6Sc+3co0hPsaiqrDzPhCrlrJbEKlgH6qIN
	V0vSA4QsIrTewrRx9Ig+MKqTusKwmAQexustg=
MIME-Version: 1.0
Received: by 10.141.48.3 with SMTP id a3mr2127796rvk.266.1250451970061; Sun, 
	16 Aug 2009 12:46:10 -0700 (PDT)
Date: Mon, 17 Aug 2009 03:46:10 +0800
Message-ID: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd24f2e7bf5930471478999
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Sun, 16 Aug 2009 19:46:17 -0000

--000e0cd24f2e7bf5930471478999
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

This patch fixes a few size limits of xfs fs.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/

--000e0cd24f2e7bf5930471478999
Content-Type: text/x-patch; charset=US-ASCII; name="xfs.diff"
Content-Disposition: attachment; filename="xfs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyg6ryqy0

ZGlmZiAtLWdpdCBhL2ZzL3hmcy5jIGIvZnMveGZzLmMKaW5kZXggYTE0M2I1NS4uMWIxOGJlZiAx
MDA2NDQKLS0tIGEvZnMveGZzLmMKKysrIGIvZnMveGZzLmMKQEAgLTE2MCwxMyArMTYwLDEzIEBA
IHN0YXRpYyBncnViX2RsX3QgbXlfbW9kOwogI2RlZmluZSBHUlVCX1hGU19JTk9fQUdCSVRTKGRh
dGEpCQlcCiAgICgoZGF0YSktPnNibG9jay5sb2cyX2FnYmxrICsgKGRhdGEpLT5zYmxvY2subG9n
Ml9pbm9wKQogI2RlZmluZSBHUlVCX1hGU19JTk9fSU5PSU5BRyhkYXRhLCBpbm8pCQlcCi0gIChn
cnViX2JlX3RvX2NwdTY0IChpbm8pICYgKCgxIDw8IEdSVUJfWEZTX0lOT19BR0JJVFMgKGRhdGEp
KSAtIDEpKQorICAoZ3J1Yl9iZV90b19jcHU2NCAoaW5vKSAmICgoMUxMIDw8IEdSVUJfWEZTX0lO
T19BR0JJVFMgKGRhdGEpKSAtIDEpKQogI2RlZmluZSBHUlVCX1hGU19JTk9fQUcoZGF0YSxpbm8p
CQlcCiAgIChncnViX2JlX3RvX2NwdTY0IChpbm8pID4+IEdSVUJfWEZTX0lOT19BR0JJVFMgKGRh
dGEpKQogCiAjZGVmaW5lIEdSVUJfWEZTX0ZTQl9UT19CTE9DSyhkYXRhLCBmc2IpIFwKICAgKCgo
ZnNiKSA+PiAoZGF0YSktPnNibG9jay5sb2cyX2FnYmxrKSAqIChkYXRhKS0+YWdzaXplIFwKLSAr
ICgoZnNiKSAmICgoMSA8PCAoZGF0YSktPnNibG9jay5sb2cyX2FnYmxrKSAtIDEpKSkKKyArICgo
ZnNiKSAmICgoMUxMIDw8IChkYXRhKS0+c2Jsb2NrLmxvZzJfYWdibGspIC0gMSkpKQogCiAjZGVm
aW5lIEdSVUJfWEZTX0VYVEVOVF9PRkZTRVQoZXh0cyxleCkgXAogCSgoZ3J1Yl9iZV90b19jcHUz
MiAoZXh0c1tleF1bMF0pICYgfigxIDw8IDMxKSkgPDwgMjMgXApAQCAtMTg1LDcgKzE4NSw3IEBA
IHN0YXRpYyBncnViX2RsX3QgbXlfbW9kOwogI2RlZmluZSBHUlVCX1hGU19ORVhUX0RJUkVOVChw
b3MsbGVuKQkJXAogICAocG9zKSArIEdSVUJfWEZTX1JPVU5EX1RPX0RJUkVOVCAoOCArIDEgKyBs
ZW4gKyAyKQogDAotc3RhdGljIGlubGluZSBpbnQKK3N0YXRpYyBpbmxpbmUgZ3J1Yl91aW50NjRf
dAogZ3J1Yl94ZnNfaW5vZGVfYmxvY2sgKHN0cnVjdCBncnViX3hmc19kYXRhICpkYXRhLAogCQkg
ICAgICBncnViX3VpbnQ2NF90IGlubykKIHsKQEAgLTIxMyw3ICsyMTMsNyBAQCBzdGF0aWMgZ3J1
Yl9lcnJfdAogZ3J1Yl94ZnNfcmVhZF9pbm9kZSAoc3RydWN0IGdydWJfeGZzX2RhdGEgKmRhdGEs
IGdydWJfdWludDY0X3QgaW5vLAogCQkgICAgIHN0cnVjdCBncnViX3hmc19pbm9kZSAqaW5vZGUp
CiB7Ci0gIGludCBibG9jayA9IGdydWJfeGZzX2lub2RlX2Jsb2NrIChkYXRhLCBpbm8pOworICBn
cnViX3VpbnQ2NF90IGJsb2NrID0gZ3J1Yl94ZnNfaW5vZGVfYmxvY2sgKGRhdGEsIGlubyk7CiAg
IGludCBvZmZzZXQgPSBncnViX3hmc19pbm9kZV9vZmZzZXQgKGRhdGEsIGlubyk7CiAKICAgLyog
UmVhZCB0aGUgaW5vZGUuICAqLwo=
--000e0cd24f2e7bf5930471478999--


