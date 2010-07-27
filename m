Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OdgxJ-0003mB-8R
	for mharc-grub-devel@gnu.org; Tue, 27 Jul 2010 06:00:13 -0400
Received: from [140.186.70.92] (port=40649 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OdgxE-0003ls-Bq
	for grub-devel@gnu.org; Tue, 27 Jul 2010 06:00:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1OdgxC-0003eP-VD
	for grub-devel@gnu.org; Tue, 27 Jul 2010 06:00:08 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:48725)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1OdgxC-0003e2-Jm
	for grub-devel@gnu.org; Tue, 27 Jul 2010 06:00:06 -0400
Received: by fxm20 with SMTP id 20so543372fxm.0
	for <grub-devel@gnu.org>; Tue, 27 Jul 2010 03:00:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	bh=83cs6Y5Op4hh9NF2jz0DygD73cyKH1wOQ1N45sz+SJQ=;
	b=mrUc64XThdLKVzQqkL7NIfx78MrKeNT1/xa4Ug5RwGUkleVNvM/6Soi95kRwR4zLcL
	KmF7IgUPgTNfzzYXJQMST1Cg/HEg0XV6yBV8ITfARSB3zTOq3r1inWawJwuWvZTL4qs/
	FZda0NPPqtqVZk+7eCm8NaRMO7TgT92TLeT7c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=p7rhe+Zuc5zgq0APsheiscCwRWYraHlbH4EPCWY6MwAbOwMh2p+5w/P3ygVo3d8cmC
	8YgPHRIq+VfEG6kzilpv2A3i6SC6qdYsNTb3/QokO2kmAQu9n/AxOomweu4c9dFoYgzv
	HL4B/PrR+CrBsiNlmHi7fTLnit/LWoUbJIDs8=
MIME-Version: 1.0
Received: by 10.239.140.210 with SMTP id y18mr609387hby.111.1280224804866; 
	Tue, 27 Jul 2010 03:00:04 -0700 (PDT)
Sender: raphael.bossek@googlemail.com
Received: by 10.239.161.200 with HTTP; Tue, 27 Jul 2010 03:00:04 -0700 (PDT)
In-Reply-To: <AANLkTilOKTx97NNN5zbFG-1nxQ_-ZqRkDKSQYbJAvBIa@mail.gmail.com>
References: <AANLkTimuEVXO54WIN0jcJdaMgteiUA6F-TqGB4IrZqor@mail.gmail.com>
	<4C45A606.8010201@gmail.com>
	<AANLkTilOKTx97NNN5zbFG-1nxQ_-ZqRkDKSQYbJAvBIa@mail.gmail.com>
Date: Tue, 27 Jul 2010 12:00:04 +0200
X-Google-Sender-Auth: f5MVrZ2Z3GPE8mh6g9qvLENQlw0
Message-ID: <AANLkTikGpT+cAT-=W2qRt6sWL3GzY-xErbN9WW2-JgKc@mail.gmail.com>
From: Raphael Bossek <bossekr@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f19ef4ba0c23048c5b9082
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: phcoder@gmail.com, Colin Watson <cjwatson@debian.org>
Subject: Re: [PATCH] Software RAID (fakeraid) support for Linux device mapper
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Jul 2010 10:00:10 -0000

--001485f19ef4ba0c23048c5b9082
Content-Type: text/plain; charset=UTF-8

Hi Vladimir,

here an another try. I hope it's better now ;-) Open for you feedback.
If it's ok it would be nice if one of you could commit this patch to
bazaar for me.

Greetings,
Raphael

--001485f19ef4ba0c23048c5b9082
Content-Type: text/x-diff; charset=US-ASCII; name="bossekr-fakeraid20100727.patch"
Content-Disposition: attachment; filename="bossekr-fakeraid20100727.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gc4kqclu0

IyBIRyBjaGFuZ2VzZXQgcGF0Y2gKIyBQYXJlbnQgMTAxOTE3NjE4N2U5Zjc2NmFmN2IzOTQwYzMw
Nzk2NGZmZGIwOWU4MAoKZGlmZiAtciAxMDE5MTc2MTg3ZTkgaW5jbHVkZS9ncnViL2VtdS9taXNj
LmgKLS0tIGEvaW5jbHVkZS9ncnViL2VtdS9taXNjLmgJVHVlIEp1bCAyNyAwOTo1OTo0MyAyMDEw
ICswMjAwCisrKyBiL2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCVR1ZSBKdWwgMjcgMTE6NTE6MzYg
MjAxMCArMDIwMApAQCAtNTEsNSArNTEsNiBAQAogI2lmZGVmIEhBVkVfREVWSUNFX01BUFBFUgog
aW50IGdydWJfZGV2aWNlX21hcHBlcl9zdXBwb3J0ZWQgKHZvaWQpOwogI2VuZGlmCitpbnQgZGV2
aWNlX2lzX21hcHBlZCAoY29uc3QgY2hhciAqZGV2KTsKIAogI2VuZGlmIC8qIEdSVUJfRU1VX01J
U0NfSCAqLwpkaWZmIC1yIDEwMTkxNzYxODdlOSBrZXJuL2VtdS9nZXRyb290LmMKLS0tIGEva2Vy
bi9lbXUvZ2V0cm9vdC5jCVR1ZSBKdWwgMjcgMDk6NTk6NDMgMjAxMCArMDIwMAorKysgYi9rZXJu
L2VtdS9nZXRyb290LmMJVHVlIEp1bCAyNyAxMTo1MTozNiAyMDEwICswMjAwCkBAIC0xMzksOSAr
MTM5LDYgQEAKICAgICAgIGZyZWUgKHJldCk7CiAgICAgICByZXQgPSBOVUxMOwogCi0gICAgICBp
ZiAobWFqb3IgIT0gMCkKLQljb250aW51ZTsgLyogbm90IGEgdmlydHVhbCBkZXZpY2UgKi8KLQog
ICAgICAgc2VwID0gc3Ryc3RyIChidWYgKyBjb3VudCwgIiAtICIpOwogICAgICAgaWYgKCFzZXAp
CiAJY29udGludWU7CkBAIC0xNTYsNiArMTUzLDkgQEAKICAgICAgIGlmICghU19JU0JMSyAoc3Qu
c3RfbW9kZSkpCiAJY29udGludWU7IC8qIG5vdCBhIGJsb2NrIGRldmljZSAqLwogCisgICAgICBp
ZiAobWFqb3IgIT0gMCAmJiAhIGRldmljZV9pc19tYXBwZWQgKGRldmljZSkpCisJY29udGludWU7
IC8qIG5vdCBhIHZpcnR1YWwgZGV2aWNlICovCisKICAgICAgIHJldCA9IHN0cmR1cCAoZGV2aWNl
KTsKICAgICB9CiAKZGlmZiAtciAxMDE5MTc2MTg3ZTkga2Vybi9lbXUvaG9zdGRpc2suYwotLS0g
YS9rZXJuL2VtdS9ob3N0ZGlzay5jCVR1ZSBKdWwgMjcgMDk6NTk6NDMgMjAxMCArMDIwMAorKysg
Yi9rZXJuL2VtdS9ob3N0ZGlzay5jCVR1ZSBKdWwgMjcgMTE6NTE6MzYgMjAxMCArMDIwMApAQCAt
MzE2LDE5ICszMTYsNiBAQAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KIAotI2lmZGVmIEhB
VkVfREVWSUNFX01BUFBFUgotc3RhdGljIGludAotZGV2aWNlX2lzX21hcHBlZCAoY29uc3QgY2hh
ciAqZGV2KQotewotICBzdHJ1Y3Qgc3RhdCBzdDsKLQotICBpZiAoc3RhdCAoZGV2LCAmc3QpIDwg
MCkKLSAgICByZXR1cm4gMDsKLQotICByZXR1cm4gZG1faXNfZG1fbWFqb3IgKG1ham9yIChzdC5z
dF9yZGV2KSk7Ci19Ci0jZW5kaWYgLyogSEFWRV9ERVZJQ0VfTUFQUEVSICovCi0KICNpZiBkZWZp
bmVkKF9fbGludXhfXykgfHwgZGVmaW5lZChfX0NZR1dJTl9fKSB8fCBkZWZpbmVkKF9fTmV0QlNE
X18pCiBzdGF0aWMgZ3J1Yl9kaXNrX2FkZHJfdAogZmluZF9wYXJ0aXRpb25fc3RhcnQgKGNvbnN0
IGNoYXIgKmRldikKQEAgLTM0Miw3ICszMjksNyBAQAogIyBlbmRpZiAvKiAhZGVmaW5lZChfX05l
dEJTRF9fKSAqLwogCiAjIGlmZGVmIEhBVkVfREVWSUNFX01BUFBFUgotICBpZiAoZ3J1Yl9kZXZp
Y2VfbWFwcGVyX3N1cHBvcnRlZCAoKSAmJiBkZXZpY2VfaXNfbWFwcGVkIChkZXYpKSB7CisgIGlm
IChkZXZpY2VfaXNfbWFwcGVkIChkZXYpKSB7CiAgICAgc3RydWN0IGRtX3Rhc2sgKnRhc2sgPSBO
VUxMOwogICAgIGdydWJfdWludDY0X3Qgc3RhcnQsIGxlbmd0aDsKICAgICBjaGFyICp0YXJnZXRf
dHlwZSwgKnBhcmFtcywgKnNwYWNlOwpAQCAtMTE0NSw3ICsxMTMyLDcgQEAKIAogI2lmZGVmIEhB
VkVfREVWSUNFX01BUFBFUgogICAgICAgLyogSWYgdGhpcyBpcyBhIERNLVJBSUQgZGV2aWNlLiAg
Ki8KLSAgICAgIGlmICgoc3RybmNtcCAoIm1hcHBlci8iLCBwLCA3KSA9PSAwKSkKKyAgICAgIGlm
IChkZXZpY2VfaXNfbWFwcGVkIChwYXRoKSkKIAl7CiAJICBzdGF0aWMgc3RydWN0IGRtX3RyZWUg
KnRyZWUgPSBOVUxMOwogCSAgdWludDMyX3QgbWFqLCBtaW47CmRpZmYgLXIgMTAxOTE3NjE4N2U5
IGtlcm4vZW11L21pc2MuYwotLS0gYS9rZXJuL2VtdS9taXNjLmMJVHVlIEp1bCAyNyAwOTo1OTo0
MyAyMDEwICswMjAwCisrKyBiL2tlcm4vZW11L21pc2MuYwlUdWUgSnVsIDI3IDExOjUxOjM2IDIw
MTAgKzAyMDAKQEAgLTM1MCwzICszNTAsMjEgQEAKICAgcmV0dXJuIHN1cHBvcnRlZDsKIH0KICNl
bmRpZiAvKiBIQVZFX0RFVklDRV9NQVBQRVIgKi8KKworaW50CitkZXZpY2VfaXNfbWFwcGVkIChj
b25zdCBjaGFyICpkZXYpCit7CisjaWZkZWYgSEFWRV9ERVZJQ0VfTUFQUEVSCisgIHN0cnVjdCBz
dGF0IHN0OworCisgIGlmICghIGdydWJfZGV2aWNlX21hcHBlcl9zdXBwb3J0ZWQgKCkpCisgICAg
cmV0dXJuIDA7CisKKyAgaWYgKHN0YXQgKGRldiwgJnN0KSA8IDApCisgICAgcmV0dXJuIDA7CisK
KyAgcmV0dXJuIGRtX2lzX2RtX21ham9yIChtYWpvciAoc3Quc3RfcmRldikpOworI2Vsc2UKKyAg
cmV0dXJuIDA7CisjZW5kaWYgLyogSEFWRV9ERVZJQ0VfTUFQUEVSICovCit9Cg==
--001485f19ef4ba0c23048c5b9082--

