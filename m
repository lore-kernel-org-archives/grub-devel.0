Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZ9Jh-00054Z-Pq
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 15:07:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZ9Je-00053x-Uo
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:07:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZ9Jc-00051d-Ey
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:07:26 -0400
Received: from [199.232.76.173] (port=49145 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZ9Jc-00051P-3f
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:07:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:43698)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZ9Jb-0004ou-8y
	for grub-devel@gnu.org; Fri, 29 Aug 2008 15:07:23 -0400
Received: by ti-out-0910.google.com with SMTP id u5so576686tia.10
	for <grub-devel@gnu.org>; Fri, 29 Aug 2008 12:07:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=uKxSw+WCtsDfgpS7Gl425lnkr8mofLv3V41c/N0Xj5s=;
	b=qTRpZl5ijKG4yATRAvXemW5Kij/EafV9Z511TnLKbQRMsNfoOwwObOvwttyz9iRzy9
	0gyeQWh0Nnbn9au4aY95OFCd/EMEcyzfRekSXaoLlJrtmb2Te/oQ85Mn1s5lIbqlsKyU
	/vVey5nC4ShA/3/gfnbMtF4PiUprOn45bw4R0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=jchZY2XZESBZZCLIS4i7oCzUNvj1zqg7DCw9WS1sUjNMKY0ad4q+4iQVt3EINWGyCp
	QnrJ1aSQANhvDbVKZ/UTW8+xIXSC3KUdb5iz3q+zBMsZYM56J/41QdiXkIg/mfuR6ktV
	TL1gEZg9Vm0L8JvyZu/Fa37NrX3g3dM2mPWdA=
Received: by 10.110.50.19 with SMTP id x19mr3596472tix.36.1220036841621;
	Fri, 29 Aug 2008 12:07:21 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Fri, 29 Aug 2008 12:07:21 -0700 (PDT)
Message-ID: <ca0f59980808291207t2e6b5d0ax4fe71a04f5fdb6bc@mail.gmail.com>
Date: Sat, 30 Aug 2008 03:07:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_32630_6664174.1220036841600"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Case insensitive filename for NTFS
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
X-List-Received-Date: Fri, 29 Aug 2008 19:07:27 -0000

------=_Part_32630_6664174.1220036841600
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This patch allow case insensitive filename in Win32 and DOS namespace.
Names in POSIX namespace would still be case sensitive. It also remove
names in the DOS namespace, as they will reappear in Win32 namespace.

2008-08-29  Bean  <bean123ch@gmail.com>

	* fs/fshelp.c (grub_fshelp_find_file): Handle case insensitive names.

	* fs/ntfs.c (list_file): Ignore names in DOS namespace, set the case
	insensitive bit for names in Win32 and Win32 & DOS namespace.

	* include/grub/fshelp.h (GRUB_FSHELP_CASE_INSENSITIVE): New macro.

	* include/grub/types (LONG_MAX): Likewise.


-- 
Bean

------=_Part_32630_6664174.1220036841600
Content-Type: text/x-diff; name=ntfs.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fkh6bqqn0
Content-Disposition: attachment; filename=ntfs.diff

ZGlmZiAtLWdpdCBhL2ZzL2ZzaGVscC5jIGIvZnMvZnNoZWxwLmMKaW5kZXggZGYzM2ZhMS4uZjQ4
YjA4OSAxMDA2NDQKLS0tIGEvZnMvZnNoZWxwLmMKKysrIGIvZnMvZnNoZWxwLmMKQEAgLTgwLDcg
KzgwLDEzIEBAIGdydWJfZnNoZWxwX2ZpbmRfZmlsZSAoY29uc3QgY2hhciAqcGF0aCwgZ3J1Yl9m
c2hlbHBfbm9kZV90IHJvb3Rub2RlLAogCQkJCSAgICBlbnVtIGdydWJfZnNoZWxwX2ZpbGV0eXBl
IGZpbGV0eXBlLAogCQkJCSAgICBncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSkKIAl7Ci0JICBpZiAo
dHlwZSA9PSBHUlVCX0ZTSEVMUF9VTktOT1dOIHx8IGdydWJfc3RyY21wIChuYW1lLCBmaWxlbmFt
ZSkpCisgICAgICAgICAgaW50IGNhc2VfaW5zZW5zaXRpdmUgPSAoZmlsZXR5cGUgJiBHUlVCX0ZT
SEVMUF9DQVNFX0lOU0VOU0lUSVZFKTsKKworICAgICAgICAgIGZpbGV0eXBlICY9IH5HUlVCX0ZT
SEVMUF9DQVNFX0lOU0VOU0lUSVZFOworCSAgaWYgKGZpbGV0eXBlID09IEdSVUJfRlNIRUxQX1VO
S05PV04gfHwKKyAgICAgICAgICAgICAgKGdydWJfc3RyY21wIChuYW1lLCBmaWxlbmFtZSkgJiYK
KyAgICAgICAgICAgICAgICghIGNhc2VfaW5zZW5zaXRpdmUgfHwKKyAgICAgICAgICAgICAgICBn
cnViX3N0cm5jYXNlY21wIChuYW1lLCBmaWxlbmFtZSwgTE9OR19NQVgpKSkpCiAJICAgIHsKIAkg
ICAgICBncnViX2ZyZWUgKG5vZGUpOwogCSAgICAgIHJldHVybiAwOwpkaWZmIC0tZ2l0IGEvZnMv
bnRmcy5jIGIvZnMvbnRmcy5jCmluZGV4IDMxNzRhYjEuLmE1OTBhZGUgMTAwNjQ0Ci0tLSBhL2Zz
L250ZnMuYworKysgYi9mcy9udGZzLmMKQEAgLTU3NSwxMyArNTc1LDIwIEBAIGxpc3RfZmlsZSAo
c3RydWN0IGdydWJfbnRmc19maWxlICpkaXJvLCBjaGFyICpwb3MsCiAKICAgd2hpbGUgKDEpCiAg
ICAgewotICAgICAgY2hhciAqdXN0cjsKKyAgICAgIGNoYXIgKnVzdHIsIG5hbWVzcGFjZTsKKwog
ICAgICAgaWYgKHBvc1sweENdICYgMikJCS8qIGVuZCBzaWduYXR1cmUgKi8KIAlicmVhazsKIAot
ICAgICAgbnAgPSBwb3MgKyAweDUyOwotICAgICAgbnMgPSAodW5zaWduZWQgY2hhcikgKihucCAt
IDIpOwotICAgICAgaWYgKG5zKQorICAgICAgbnAgPSBwb3MgKyAweDUwOworICAgICAgbnMgPSAo
dW5zaWduZWQgY2hhcikgKihucCsrKTsKKyAgICAgIG5hbWVzcGFjZSA9ICoobnArKyk7CisKKyAg
ICAgIC8qCisgICAgICAgKiAgSWdub3JlIGZpbGVzIGluIERPUyBuYW1lc3BhY2UsIGFzIHRoZXkg
d2lsbCByZWFwcGVhciBhcyBXaW4zMgorICAgICAgICogIG5hbWVzLgorICAgICAgICovCisgICAg
ICBpZiAoKG5zKSAmJiAobmFtZXNwYWNlICE9IDIpKQogCXsKIAkgIGVudW0gZ3J1Yl9mc2hlbHBf
ZmlsZXR5cGUgdHlwZTsKIAkgIHN0cnVjdCBncnViX250ZnNfZmlsZSAqZmRpcm87CkBAIC02MTAs
NiArNjE3LDkgQEAgbGlzdF9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKmRpcm8sIGNoYXIg
KnBvcywKIAkgICpncnViX3V0ZjE2X3RvX3V0ZjggKChncnViX3VpbnQ4X3QgKikgdXN0ciwgKGdy
dWJfdWludDE2X3QgKikgbnAsCiAJCQkgICAgICAgbnMpID0gJ1wwJzsKIAorICAgICAgICAgIGlm
IChuYW1lc3BhY2UpCisgICAgICAgICAgICB0eXBlIHw9IEdSVUJfRlNIRUxQX0NBU0VfSU5TRU5T
SVRJVkU7CisKIAkgIGlmIChob29rICh1c3RyLCB0eXBlLCBmZGlybykpCiAJICAgIHsKIAkgICAg
ICBncnViX2ZyZWUgKHVzdHIpOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2ZzaGVscC5oIGIv
aW5jbHVkZS9ncnViL2ZzaGVscC5oCmluZGV4IDY5OGM3YWEuLjcwOTJjYWMgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi9mc2hlbHAuaAorKysgYi9pbmNsdWRlL2dydWIvZnNoZWxwLmgKQEAgLTI2
LDYgKzI2LDggQEAKIAogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9kZSAqZ3J1Yl9mc2hl
bHBfbm9kZV90OwogCisjZGVmaW5lIEdSVUJfRlNIRUxQX0NBU0VfSU5TRU5TSVRJVkUJMHgxMDAK
KwogZW51bSBncnViX2ZzaGVscF9maWxldHlwZQogICB7CiAgICAgR1JVQl9GU0hFTFBfVU5LTk9X
TiwKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVz
LmgKaW5kZXggZDIwNDQyOS4uNmYyNTZjMSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3R5cGVz
LmgKKysrIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKQEAgLTk0LDggKzk0LDEwIEBAIHR5cGVkZWYg
Z3J1Yl9pbnQzMl90CWdydWJfc3NpemVfdDsKIAogI2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lEX1Ag
PT0gOAogIyBkZWZpbmUgVUxPTkdfTUFYIDE4NDQ2NzQ0MDczNzA5NTUxNjE1VUwKKyMgZGVmaW5l
IExPTkdfTUFYIDkyMjMzNzIwMzY4NTQ3NzU4MDdVTAogI2Vsc2UKICMgZGVmaW5lIFVMT05HX01B
WCA0Mjk0OTY3Mjk1VUwKKyMgZGVmaW5lIExPTkdfTUFYIDIxNDc0ODM2NDdVTAogI2VuZGlmCiAK
IC8qIFRoZSB0eXBlIGZvciByZXByZXNlbnRpbmcgYSBmaWxlIG9mZnNldC4gICovCg==
------=_Part_32630_6664174.1220036841600--


