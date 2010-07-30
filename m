Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oewrj-0000eI-Ju
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 17:11:39 -0400
Received: from [140.186.70.92] (port=42916 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oewrc-0000YR-QF
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:11:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oewrb-0006hm-6L
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:11:32 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:54919)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oewrb-0006hg-2N
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:11:31 -0400
Received: by wyg36 with SMTP id 36so1767370wyg.0
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 14:11:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=+FCa4S+15mWqLJ+HnrtYuTMR5xi+Qc2U9t1tRncJ5bQ=;
	b=fuVTbcLxQPsH4RqvK8NoTblS3w79BKKlQB808DMe6qutaabS4FjBSgQ8JCy3lE1PyL
	REivgMW4qFvd3AqG2ZHZkp7UoaIe1jEzniT/ip4pE6yHxYyyt0OAS2RtACe+zyErA3Y/
	wAKmJ+HvDaKacSOo+ng9bujAGiZwbKbED9HLY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=GZE92bU4JWGxDPjKsQyy68uvxVze4lSvIrwvM0eyU/UayLyec31ZX9rel6/5zTQmLr
	co4UbZ4TKvP/0O+3UWd75AV2XChcAnLeNTC91F3NJ/ObdaS75q0Wq5bdwacj9VGIzQz8
	a6oRjEV0kxUFJqHP0Fy75B6/wwnh/mdAfvsPM=
MIME-Version: 1.0
Received: by 10.216.157.72 with SMTP id n50mr116822wek.4.1280524226984; Fri, 
	30 Jul 2010 14:10:26 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 30 Jul 2010 14:10:26 -0700 (PDT)
In-Reply-To: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
Date: Fri, 30 Jul 2010 23:10:26 +0200
X-Google-Sender-Auth: OLn-7939mlvyP-zjHydsDyCJTcU
Message-ID: <AANLkTikixFyQQp-8ay-RKo6GqNBSk32iwqT_iiHqUj63@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6546d9ead06db048ca14745
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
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
X-List-Received-Date: Fri, 30 Jul 2010 21:11:38 -0000

--0016e6546d9ead06db048ca14745
Content-Type: text/plain; charset=UTF-8

This patch adds OpenSolaris support as well, but unfortunately I can't
test it.  I will commit if someone (Seth?) can confirm it works.

--0016e6546d9ead06db048ca14745
Content-Type: text/x-diff; charset=US-ASCII; name="osol.diff"
Content-Disposition: attachment; filename="osol.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

PT09IG1vZGlmaWVkIGZpbGUgJ2NvbmZpZ3VyZS5hYycKLS0tIGNvbmZpZ3VyZS5hYwkyMDEwLTA3
LTMwIDE5OjQzOjEyICswMDAwCisrKyBjb25maWd1cmUuYWMJMjAxMC0wNy0zMCAyMDoyMDo0MyAr
MDAwMApAQCAtMjQ3LDcgKzI0Nyw3IEBAIGVsc2UKIGZpCiAKICMgQ2hlY2sgZm9yIGZ1bmN0aW9u
cy4KLUFDX0NIRUNLX0ZVTkNTKHBvc2l4X21lbWFsaWduIG1lbWFsaWduIGFzcHJpbnRmIHZhc3By
aW50ZiBnZXRmc3N0YXQpCitBQ19DSEVDS19GVU5DUyhwb3NpeF9tZW1hbGlnbiBtZW1hbGlnbiBh
c3ByaW50ZiB2YXNwcmludGYgZ2V0ZnNzdGF0IGdldG1udGFueSkKIAogIyBGb3Igb3BlbmRpc2so
KSBhbmQgZ2V0cmF3cGFydGl0aW9uKCkgb24gTmV0QlNELgogIyBVc2VkIGluIHV0aWwvZGV2aWNl
aXRlci5jIGFuZCBpbiB1dGlsL2hvc3RkaXNrLmMuCgo9PT0gbW9kaWZpZWQgZmlsZSAna2Vybi9l
bXUvZ2V0cm9vdC5jJwotLS0ga2Vybi9lbXUvZ2V0cm9vdC5jCTIwMTAtMDctMzAgMTk6NDM6MTIg
KzAwMDAKKysrIGtlcm4vZW11L2dldHJvb3QuYwkyMDEwLTA3LTMwIDIwOjI0OjA1ICswMDAwCkBA
IC01Miw2ICs1MiwxMCBAQAogIyBpbmNsdWRlIDxzeXMvbW91bnQuaD4KICNlbmRpZgogCisjaWZk
ZWYgSEFWRV9HRVRNTlRBTlkKKyMgaW5jbHVkZSA8c3lzL21udHRhYi5oPgorI2VuZGlmCisKICNp
bmNsdWRlIDxncnViL21tLmg+CiAjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9lbXUvbWlzYy5oPgpAQCAtMjQ3LDcgKzI1MSw3IEBAIGZpbmRfcm9vdF9kZXZpY2VfZnJvbV9s
aWJ6ZnMgKGNvbnN0IGNoYXIKIAogICBtbnRfcG9pbnQgPSBmaW5kX21vdW50X3BvaW50X2Zyb21f
ZGlyIChkaXIpOwogCi0jaWZkZWYgSEFWRV9HRVRGU1NUQVQKKyNpZiBkZWZpbmVkKEhBVkVfR0VU
RlNTVEFUKQogICB7CiAgICAgaW50IG1udF9jb3VudCA9IGdldGZzc3RhdCAoTlVMTCwgMCwgTU5U
X1dBSVQpOwogICAgIGlmIChtbnRfY291bnQgPT0gLTEpCkBAIC0yNzAsNiArMjc0LDI0IEBAIGZp
bmRfcm9vdF9kZXZpY2VfZnJvbV9saWJ6ZnMgKGNvbnN0IGNoYXIKIAogICAgIGZyZWUgKG1udCk7
CiAgIH0KKyNlbGlmIGRlZmluZWQoSEFWRV9HRVRNTlRBTlkpCisgIHsKKyAgICBGSUxFICptbnR0
YWIgPSBmb3BlbiAoIi9ldGMvbW50dGFiIiwgInIiKTsKKyAgICBzdHJ1Y3QgbW50dGFiIG1wOwor
ICAgIHN0cnVjdCBtbnR0YWIgbXByZWYgPQorICAgICAgeworCS5tbnRfc3BlY2lhbCA9IE5VTEws
CisJLm1udF9tb3VudHAgPSBtbnRfcG9pbnQsCisJLm1udF9mc3R5cGUgPSAiemZzIiwKKwkubW50
X21udG9wdHMgPSBOVUxMLAorCS5tbnRfdGltZSA9IE5VTEwsCisgICAgICB9OworCisgICAgaWYg
KGdldG1udGFueSAobW50dGFiLCAmbXAsICZtcHJlZikgPT0gMCkKKyAgICAgIHBvb2xuYW1lID0g
eHN0cmR1cCAobXAubW50X3NwZWNpYWwpOworCisgICAgZmNsb3NlIChtbnR0YWIpOworICB9CiAj
ZW5kaWYKIAogICBpZiAoISBwb29sbmFtZSkKCg==
--0016e6546d9ead06db048ca14745--

