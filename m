Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfeqW-0005oQ-NS
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 15:04:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfeqU-0005mq-6U
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:04:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfeqO-0005mV-Qg
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:04:44 -0400
Received: from [199.232.76.173] (port=41365 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfeqO-0005mS-Kh
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:04:40 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:57535)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfeqO-0005yD-0A
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:04:40 -0400
Received: by fxm26 with SMTP id 26so2170670fxm.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 12:04:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=ul9ZTY+AARSYSOllG5ZALeTlXKPf3lJZLJ2IINzwl4c=;
	b=X7lBgTEP+XFmStn2SRAGm+KmzbgbcPaIR+SXgvLtUdEFkEFRlXOjrDZNH4KPNN5GzS
	5iSH/fob52lh6fo7K8SSyy/93pQngIgwO8yX+HzHmtZ4sq204iKFnx/1oEhx3yzX8WKP
	oOZ6x8cKhLxsUaCbvxpIg7L/LCVqD7NYpU8fI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ixpc762tbieyIr5LXlZyr5XCZ0LTWZryOdNaEtQ9AnT2jShBFxBGXl6kdv+5UHFaCY
	XOeyCdErRbOZoUmEDsPNH1W6QFMajyw1vhLr3D5gYQ5r1JwEmpP8yipZhZxBMc1utWny
	bjDxDgyr1LOxiZJdenuNzW3575+WAkOeAd/MQ=
MIME-Version: 1.0
Received: by 10.204.29.22 with SMTP id o22mr1682549bkc.78.1251140678856; Mon, 
	24 Aug 2009 12:04:38 -0700 (PDT)
Date: Mon, 24 Aug 2009 21:04:38 +0200
Message-ID: <d7ead6de0908241204q6c4a15a0o93fde2bb5b07ce8f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00032555fe5eba2ec50471e7e3d2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Hotkey support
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
X-List-Received-Date: Mon, 24 Aug 2009 19:04:46 -0000

--00032555fe5eba2ec50471e7e3d2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

This patch allows to boot entry with a single keypress

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00032555fe5eba2ec50471e7e3d2
Content-Type: text/plain; charset=US-ASCII; name="hotkey.diff"
Content-Disposition: attachment; filename="hotkey.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyrkumsp0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAxZWZiODgyLi5hZmIxYmVj
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTQgQEAK
IDIwMDktMDgtMjQgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUhvdGtleSBzdXBwb3J0CisKKwkqIGluY2x1ZGUvZ3J1Yi9tZW51LmggKGdydWJfbWVudV9lbnRy
eSk6IE5ldyBmaWVsZCAnaG90a2V5Jy4KKwkqIG5vcm1hbC9tYWluLmMgKGhvdGtleV9hbGlhc2Vz
KTogTmV3IHZhcmlhYmxlLgorCShncnViX25vcm1hbF9hZGRfbWVudV9lbnRyeSk6IFBhcnNlICIt
LWhvdGtleSIuCisJKiBub3JtYWwvbWVudV90ZXh0LmMgKHJ1bl9tZW51KTogSGFuZGxlIGhvdGtl
eXMuCisKKzIwMDktMDgtMjQgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNv
bT4KKwogCVJlbmFtZSAqX3BhcnRpdGlvbl9tYXAgdG8gcGFydF8qCiAKIAkqIHBhcnRtYXAvYWNv
cm4uYyAoZ3J1Yl9hY29ybl9wYXJ0aXRpb25fbWFwKTogU2V0IG5hbWUgdG8gJ3BhcnRfYWNvcm4n
LgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21lbnUuaCBiL2luY2x1ZGUvZ3J1Yi9tZW51LmgK
aW5kZXggM2JkMjVlOC4uZmMzY2NkZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21lbnUuaAor
KysgYi9pbmNsdWRlL2dydWIvbWVudS5oCkBAIC00MSw2ICs0MSw4IEBAIHN0cnVjdCBncnViX21l
bnVfZW50cnkKICAgLyogVGhlIHNvdXJjZWNvZGUgb2YgdGhlIG1lbnUgZW50cnksIHVzZWQgYnkg
dGhlIGVkaXRvci4gICovCiAgIGNvbnN0IGNoYXIgKnNvdXJjZWNvZGU7CiAKKyAgaW50IGhvdGtl
eTsKKwogICAvKiBUaGUgbmV4dCBlbGVtZW50LiAgKi8KICAgc3RydWN0IGdydWJfbWVudV9lbnRy
eSAqbmV4dDsKIH07CmRpZmYgLS1naXQgYS9ub3JtYWwvbWFpbi5jIGIvbm9ybWFsL21haW4uYwpp
bmRleCA2NmQ4NDE4Li41MmZlYjgwIDEwMDY0NAotLS0gYS9ub3JtYWwvbWFpbi5jCisrKyBiL25v
cm1hbC9tYWluLmMKQEAgLTE0OSw2ICsxNDksMTcgQEAgZnJlZV9tZW51X2VudHJ5X2NsYXNzZXMg
KHN0cnVjdCBncnViX21lbnVfZW50cnlfY2xhc3MgKmhlYWQpCiAgICAgfQogfQogCitzdGF0aWMg
c3RydWN0Cit7CisgIGNoYXIgKm5hbWU7CisgIGludCBrZXk7Cit9IGhvdGtleV9hbGlhc2VzW10g
PQorICB7CisgICAgeyJiYWNrc3BhY2UiLCAnXGInfSwKKyAgICB7InRhYiIsICdcdCd9LAorICAg
IHsiZGVsZXRlIiwgR1JVQl9URVJNX0RDfQorICB9OworCiAvKiBBZGQgYSBtZW51IGVudHJ5IHRv
IHRoZSBjdXJyZW50IG1lbnUgY29udGV4dCAoYXMgZ2l2ZW4gYnkgdGhlIGVudmlyb25tZW50CiAg
ICB2YXJpYWJsZSBkYXRhIHNsb3QgYG1lbnUnKS4gIEFzIHRoZSBjb25maWd1cmF0aW9uIGZpbGUg
aXMgcmVhZCwgdGhlIHNjcmlwdAogICAgcGFyc2VyIGNhbGxzIHRoaXMgd2hlbiBhIG1lbnUgZW50
cnkgaXMgdG8gYmUgY3JlYXRlZC4gICovCkBAIC0xNjQsNiArMTc1LDcgQEAgZ3J1Yl9ub3JtYWxf
YWRkX21lbnVfZW50cnkgKGludCBhcmdjLCBjb25zdCBjaGFyICoqYXJncywKICAgaW50IGk7CiAg
IHN0cnVjdCBncnViX21lbnVfZW50cnlfY2xhc3MgKmNsYXNzZXNfaGVhZDsgIC8qIER1bW15IGhl
YWQgbm9kZSBmb3IgbGlzdC4gICovCiAgIHN0cnVjdCBncnViX21lbnVfZW50cnlfY2xhc3MgKmNs
YXNzZXNfdGFpbDsKKyAgaW50IGhvdGtleSA9IDA7CiAKICAgLyogQWxsb2NhdGUgZHVtbXkgaGVh
ZCBub2RlIGZvciBjbGFzcyBsaXN0LiAgKi8KICAgY2xhc3Nlc19oZWFkID0gZ3J1Yl96YWxsb2Mg
KHNpemVvZiAoc3RydWN0IGdydWJfbWVudV9lbnRyeV9jbGFzcykpOwpAQCAtMjE4LDYgKzIzMCwz
MiBAQCBncnViX25vcm1hbF9hZGRfbWVudV9lbnRyeSAoaW50IGFyZ2MsIGNvbnN0IGNoYXIgKiph
cmdzLAogCSAgICAgIGNsYXNzZXNfdGFpbCA9IG5ld19jbGFzczsKIAkgICAgICBjb250aW51ZTsK
IAkgICAgfQorCSAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAoYXJnLCAiaG90a2V5IikgPT0gMCkKKwkg
ICAgeworCSAgICAgIHVuc2lnbmVkIGo7CisKKwkgICAgICBpKys7CisJICAgICAgaWYgKGFyZ3Nb
aV1bMV0gPT0gMCkKKwkJeworCQkgIGhvdGtleSA9IGFyZ3NbaV1bMF07CisJCSAgY29udGludWU7
CisJCX0KKworCSAgICAgIGZvciAoaiA9IDA7IGogPCBBUlJBWV9TSVpFIChob3RrZXlfYWxpYXNl
cyk7IGorKykKKwkJaWYgKGdydWJfc3RyY21wIChhcmdzW2ldLCBob3RrZXlfYWxpYXNlc1tqXS5u
YW1lKSA9PSAwKQorCQkgIHsKKwkJICAgIGhvdGtleSA9IGhvdGtleV9hbGlhc2VzW2pdLmtleTsK
KwkJICAgIGJyZWFrOworCQkgIH0KKworCSAgICAgIGlmIChqIDwgQVJSQVlfU0laRSAoaG90a2V5
X2FsaWFzZXMpKQorCQljb250aW51ZTsKKworCSAgICAgIGZhaWxlZCA9IDE7CisJICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfTUVOVSwKKwkJCSAgIkludmFsaWQgaG90a2V5OiAnJXMnLiIsIGFy
Z3NbaV0pOworCSAgICAgIGJyZWFrOworCSAgICB9CiAJICBlbHNlCiAJICAgIHsKIAkgICAgICAv
KiBIYW5kbGUgaW52YWxpZCBhcmd1bWVudC4gICovCkBAIC0yNzQsNiArMzEyLDcgQEAgZ3J1Yl9u
b3JtYWxfYWRkX21lbnVfZW50cnkgKGludCBhcmdjLCBjb25zdCBjaGFyICoqYXJncywKICAgICB9
CiAKICAgKCpsYXN0KS0+dGl0bGUgPSBtZW51dGl0bGU7CisgICgqbGFzdCktPmhvdGtleSA9IGhv
dGtleTsKICAgKCpsYXN0KS0+Y2xhc3NlcyA9IGNsYXNzZXNfaGVhZDsKICAgKCpsYXN0KS0+c291
cmNlY29kZSA9IG1lbnVzb3VyY2Vjb2RlOwogCmRpZmYgLS1naXQgYS9ub3JtYWwvbWVudV90ZXh0
LmMgYi9ub3JtYWwvbWVudV90ZXh0LmMKaW5kZXggZTBkOTZjNC4uNjk4YmU2NSAxMDA2NDQKLS0t
IGEvbm9ybWFsL21lbnVfdGV4dC5jCisrKyBiL25vcm1hbC9tZW51X3RleHQuYwpAQCAtNTAwLDYg
KzUwMCwxOCBAQCBydW5fbWVudSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50IG5lc3RlZCwgaW50ICph
dXRvX2Jvb3QpCiAJICAgICAgZ290byByZWZyZXNoOwogCiAJICAgIGRlZmF1bHQ6CisJICAgICAg
eworCQlncnViX21lbnVfZW50cnlfdCBlbnRyeTsKKwkJaW50IGk7CisJCWZvciAoaSA9IDAsIGVu
dHJ5ID0gbWVudS0+ZW50cnlfbGlzdDsgaSA8IG1lbnUtPnNpemU7CisJCSAgICAgaSsrLCBlbnRy
eSA9IGVudHJ5LT5uZXh0KQorCQkgIGlmIChlbnRyeS0+aG90a2V5ID09IGMpCisJCSAgICB7CisJ
CSAgICAgIGdydWJfc2V0Y3Vyc29yICgxKTsKKwkJICAgICAgKmF1dG9fYm9vdCA9IDA7CisJCSAg
ICAgIHJldHVybiBpOworCQkgICAgfQorCSAgICAgIH0KIAkgICAgICBicmVhazsKIAkgICAgfQog
Cg==
--00032555fe5eba2ec50471e7e3d2--


