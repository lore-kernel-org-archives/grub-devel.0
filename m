Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mc0tW-0007ET-40
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 13:48:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mc0tU-0007E5-3S
	for grub-devel@gnu.org; Fri, 14 Aug 2009 13:48:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mc0tO-0007Dt-K2
	for grub-devel@gnu.org; Fri, 14 Aug 2009 13:48:46 -0400
Received: from [199.232.76.173] (port=40955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mc0tO-0007Dq-EL
	for grub-devel@gnu.org; Fri, 14 Aug 2009 13:48:42 -0400
Received: from mail-ew0-f207.google.com ([209.85.219.207]:51245)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mc0tN-0004Ag-O4
	for grub-devel@gnu.org; Fri, 14 Aug 2009 13:48:42 -0400
Received: by ewy3 with SMTP id 3so2134520ewy.42
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 10:48:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=EaxE8OdUoZ3nXPEmmJPLXu14K1JvHp+UakghRcsfYWU=;
	b=xaJFZQOjG4/Wtlhm2raNr9KEx237YMG46NMNf+cZEtI1/nLaIymY+YjI5XafX8KWGv
	lBpfx5fRdPMXaX8KHMbUun9koP9q29bO5rnsRFy8IqQDsbZ6bmcx+t1H0yvJhAkHfr4t
	bh8n+a/Jv84Lj2m06OM4EF7yOHkesdukeE0bc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=RLX/osGW+nK2DDvWNaNEG5TDQLNuUX1z62sxJxUmB0Xoc3NC5+OiQAbjiau5G1mM9V
	9cyCeiFfj+7gbbrobnZIuYCtV6IOuZWf5u6jn1nIlGRREHjJjVXwlM0H2751D7DClVtV
	KheOfH0PNVOSZp1UTOOUmB+ibxUPbPHUWNyak=
MIME-Version: 1.0
Received: by 10.210.116.16 with SMTP id o16mr612208ebc.20.1250272120190; Fri, 
	14 Aug 2009 10:48:40 -0700 (PDT)
Date: Fri, 14 Aug 2009 19:48:40 +0200
Message-ID: <d7ead6de0908141048q5a0c2e87xd559cde27eb1f3c4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c43c098b63e04711da95d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFT, PATCH] Fix file->offset handling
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
X-List-Received-Date: Fri, 14 Aug 2009 17:48:48 -0000

--0015174c43c098b63e04711da95d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. As I mentioned in my previous e-mail there seems to be a
problem in how HFS manages file->offset. Similar problems seem to
affect other filesystems as well. The similar check is already done in
kern/file.c I extend it to check for offsets past the file too and
eliminate the check in filesystems. In some cases I keep the check
because same function is used internally in filesystem module too

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015174c43c098b63e04711da95d
Content-Type: text/plain; charset=US-ASCII; name="fsfix.diff"
Content-Disposition: attachment; filename="fsfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyd7plnw0

ZGlmZiAtLWdpdCBhL2ZzL2hmcy5jIGIvZnMvaGZzLmMKaW5kZXggMmYwNzAyYy4uNTA2MmI1ZiAx
MDA2NDQKLS0tIGEvZnMvaGZzLmMKKysrIGIvZnMvaGZzLmMKQEAgLTI0MywxMCArMjQzLDYgQEAg
Z3J1Yl9oZnNfcmVhZF9maWxlIChzdHJ1Y3QgZ3J1Yl9oZnNfZGF0YSAqZGF0YSwKICAgaW50IGk7
CiAgIGludCBibG9ja2NudDsKIAotICAvKiBBZGp1c3QgbGVuIHNvIGl0IHdlIGNhbid0IHJlYWQg
cGFzdCB0aGUgZW5kIG9mIHRoZSBmaWxlLiAgKi8KLSAgaWYgKGxlbiA+IGdydWJfbGVfdG9fY3B1
MzIgKGRhdGEtPnNpemUpKQotICAgIGxlbiA9IGdydWJfbGVfdG9fY3B1MzIgKGRhdGEtPnNpemUp
OwotCiAgIGJsb2NrY250ID0gKChsZW4gKyBwb3MpCiAJICAgICAgKyBkYXRhLT5ibGtzeiAtIDEp
IC8gZGF0YS0+Ymxrc3o7CiAKZGlmZiAtLWdpdCBhL2ZzL2pmcy5jIGIvZnMvamZzLmMKaW5kZXgg
NTFjYTkxYS4uNTE3MmIwMiAxMDA2NDQKLS0tIGEvZnMvamZzLmMKKysrIGIvZnMvamZzLmMKQEAg
LTU0NSw4ICs1NDUsOCBAQCBncnViX2pmc19yZWFkX2ZpbGUgKHN0cnVjdCBncnViX2pmc19kYXRh
ICpkYXRhLAogICBpbnQgYmxvY2tjbnQ7CiAKICAgLyogQWRqdXN0IGxlbiBzbyBpdCB3ZSBjYW4n
dCByZWFkIHBhc3QgdGhlIGVuZCBvZiB0aGUgZmlsZS4gICovCi0gIGlmIChsZW4gPiBkYXRhLT5j
dXJyaW5vZGUuc2l6ZSkKLSAgICBsZW4gPSBkYXRhLT5jdXJyaW5vZGUuc2l6ZTsKKyAgaWYgKGxl
biArIHBvcyA+IGRhdGEtPmN1cnJpbm9kZS5zaXplKQorICAgIGxlbiA9IGRhdGEtPmN1cnJpbm9k
ZS5zaXplIC0gcG9zOwogCiAgIGJsb2NrY250ID0gKChsZW4gKyBwb3MgKyBncnViX2xlX3RvX2Nw
dTMyIChkYXRhLT5zYmxvY2suYmxrc3opIC0gMSkKIAkgICAgICAvIGdydWJfbGVfdG9fY3B1MzIg
KGRhdGEtPnNibG9jay5ibGtzeikpOwpkaWZmIC0tZ2l0IGEvZnMvbWluaXguYyBiL2ZzL21pbml4
LmMKaW5kZXggNDQyMThmYi4uMDhlYjYwNyAxMDA2NDQKLS0tIGEvZnMvbWluaXguYworKysgYi9m
cy9taW5peC5jCkBAIC0xOTMsOCArMTkzLDggQEAgZ3J1Yl9taW5peF9yZWFkX2ZpbGUgKHN0cnVj
dCBncnViX21pbml4X2RhdGEgKmRhdGEsCiAgIGludCBibG9ja2NudDsKIAogICAvKiBBZGp1c3Qg
bGVuIHNvIGl0IHdlIGNhbid0IHJlYWQgcGFzdCB0aGUgZW5kIG9mIHRoZSBmaWxlLiAgKi8KLSAg
aWYgKGxlbiA+IEdSVUJfTUlOSVhfSU5PREVfU0laRSAoZGF0YSkpCi0gICAgbGVuID0gR1JVQl9N
SU5JWF9JTk9ERV9TSVpFIChkYXRhKTsKKyAgaWYgKGxlbiArIHBvcyA+IEdSVUJfTUlOSVhfSU5P
REVfU0laRSAoZGF0YSkpCisgICAgbGVuID0gR1JVQl9NSU5JWF9JTk9ERV9TSVpFIChkYXRhKSAt
IHBvczsKIAogICBibG9ja2NudCA9IChsZW4gKyBwb3MgKyBHUlVCX01JTklYX0JTSVpFIC0gMSkg
LyBHUlVCX01JTklYX0JTSVpFOwogCmRpZmYgLS1naXQgYS9mcy9udGZzLmMgYi9mcy9udGZzLmMK
aW5kZXggZDAzYTk0MC4uM2ZmNDg3YyAxMDA2NDQKLS0tIGEvZnMvbnRmcy5jCisrKyBiL2ZzL250
ZnMuYwpAQCAtOTcwLDE1ICs5NzAsNiBAQCBncnViX250ZnNfcmVhZCAoZ3J1Yl9maWxlX3QgZmls
ZSwgY2hhciAqYnVmLCBncnViX3NpemVfdCBsZW4pCiAgIGlmIChmaWxlLT5yZWFkX2hvb2spCiAg
ICAgbWZ0LT5hdHRyLnNhdmVfcG9zID0gMTsKIAotICBpZiAoZmlsZS0+b2Zmc2V0ID4gZmlsZS0+
c2l6ZSkKLSAgICB7Ci0gICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJCYWQgb2Zm
c2V0Iik7Ci0gICAgICByZXR1cm4gLTE7Ci0gICAgfQotCi0gIGlmIChmaWxlLT5vZmZzZXQgKyBs
ZW4gPiBmaWxlLT5zaXplKQotICAgIGxlbiA9IGZpbGUtPnNpemUgLSBmaWxlLT5vZmZzZXQ7Ci0K
ICAgcmVhZF9hdHRyICgmbWZ0LT5hdHRyLCBidWYsIGZpbGUtPm9mZnNldCwgbGVuLCAxLCBmaWxl
LT5yZWFkX2hvb2spOwogICByZXR1cm4gKGdydWJfZXJybm8pID8gMCA6IGxlbjsKIH0KZGlmZiAt
LWdpdCBhL2ZzL3JlaXNlcmZzLmMgYi9mcy9yZWlzZXJmcy5jCmluZGV4IDA0ZDMzMTUuLmZiNGYx
YmMgMTAwNjQ0Ci0tLSBhL2ZzL3JlaXNlcmZzLmMKKysrIGIvZnMvcmVpc2VyZnMuYwpAQCAtMTA3
Nyw5ICsxMDc3LDYgQEAgZ3J1Yl9yZWlzZXJmc19yZWFkIChncnViX2ZpbGVfdCBmaWxlLCBjaGFy
ICpidWYsIGdydWJfc2l6ZV90IGxlbikKICAgZ3J1Yl9kaXNrX2FkZHJfdCBibG9jazsKICAgZ3J1
Yl9vZmZfdCBvZmZzZXQ7CiAKLSAgaWYgKGZpbGUtPm9mZnNldCA+PSBmaWxlLT5zaXplKQotICAg
IHJldHVybiAwOwotCiAgIGtleS5kaXJlY3RvcnlfaWQgPSBub2RlLT5oZWFkZXIua2V5LmRpcmVj
dG9yeV9pZDsKICAga2V5Lm9iamVjdF9pZCA9IG5vZGUtPmhlYWRlci5rZXkub2JqZWN0X2lkOwog
ICBrZXkudS52Mi5vZmZzZXRfdHlwZSA9IDA7CmRpZmYgLS1naXQgYS9mcy91ZnMuYyBiL2ZzL3Vm
cy5jCmluZGV4IDc5N2E0NWQuLmM5NGFkOTkgMTAwNjQ0Ci0tLSBhL2ZzL3Vmcy5jCisrKyBiL2Zz
L3Vmcy5jCkBAIC0yOTAsOCArMjkwLDggQEAgZ3J1Yl91ZnNfcmVhZF9maWxlIChzdHJ1Y3QgZ3J1
Yl91ZnNfZGF0YSAqZGF0YSwKICAgaW50IGJsb2NrY250OwogCiAgIC8qIEFkanVzdCBsZW4gc28g
aXQgd2UgY2FuJ3QgcmVhZCBwYXN0IHRoZSBlbmQgb2YgdGhlIGZpbGUuICAqLwotICBpZiAobGVu
ID4gSU5PREVfU0laRSAoZGF0YSkpCi0gICAgbGVuID0gSU5PREVfU0laRSAoZGF0YSk7CisgIGlm
IChsZW4gKyBwb3MgPiBJTk9ERV9TSVpFIChkYXRhKSkKKyAgICBsZW4gPSBJTk9ERV9TSVpFIChk
YXRhKSAtIHBvczsKIAogICBibG9ja2NudCA9IChsZW4gKyBwb3MgKyBVRlNfQkxLU1ogKHNibG9j
aykgLSAxKSAvIFVGU19CTEtTWiAoc2Jsb2NrKTsKIApkaWZmIC0tZ2l0IGEva2Vybi9maWxlLmMg
Yi9rZXJuL2ZpbGUuYwppbmRleCA5YjU2Yjg4Li44NTA5MmI4IDEwMDY0NAotLS0gYS9rZXJuL2Zp
bGUuYworKysgYi9rZXJuL2ZpbGUuYwpAQCAtMTEyLDYgKzExMiwxMiBAQCBncnViX2ZpbGVfcmVh
ZCAoZ3J1Yl9maWxlX3QgZmlsZSwgdm9pZCAqYnVmLCBncnViX3NpemVfdCBsZW4pCiB7CiAgIGdy
dWJfc3NpemVfdCByZXM7CiAKKyAgaWYgKGZpbGUtPm9mZnNldCA+IGZpbGUtPnNpemUpCisgICAg
eworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAiQmFkIG9mZnNldCIp
OworICAgICAgcmV0dXJuIC0xOworICAgIH0KKwogICBpZiAobGVuID09IDAgfHwgbGVuID4gZmls
ZS0+c2l6ZSAtIGZpbGUtPm9mZnNldCkKICAgICBsZW4gPSBmaWxlLT5zaXplIC0gZmlsZS0+b2Zm
c2V0OwogCg==
--0015174c43c098b63e04711da95d--


