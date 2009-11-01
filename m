Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4fZa-0006JV-9K
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 13:54:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4fZY-0006JM-UC
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:54:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4fZT-0006Ip-QZ
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:54:39 -0500
Received: from [199.232.76.173] (port=44758 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4fZT-0006Im-Ks
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:54:35 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:33108)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N4fZS-0006Mn-Vf
	for grub-devel@gnu.org; Sun, 01 Nov 2009 13:54:35 -0500
Received: by pwj10 with SMTP id 10so1547688pwj.26
	for <grub-devel@gnu.org>; Sun, 01 Nov 2009 10:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1xygl6o3mlfab07iZWKDO2dyhNGhPxump8V25fjzfgI=;
	b=cBzlWISnMbjIbGBpMWXKPnt/dK7Uv12u8nEqZGJ9sUB3IWZnW9wvV6mkX3TcFUjWXI
	V0TRdfd3PytWls4b7ksDa/wEfiAVIXr45KeEZbxbWgVN+56FIXfkJa3P52DqV3hOZvsL
	Z4nusCcNKWw/jiDL6OdFe9D2uFn+91XJBYUSM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=tgUTLUzRWdTQWzw5rGbwD85CCDN3t39oTuNTir0rbIvvIqwNtNkltJvBtXYzA9fFR7
	hJjLApLUq741n/gAk3Ta6sIL9NzGViVVNwh3x8rD243IBwW4jYtCtb8C7QCaBKG6Prr4
	myQYExflPkE39+WIVKwRT/Mx4OqHqtJIW2H/E=
MIME-Version: 1.0
Received: by 10.142.151.5 with SMTP id y5mr402633wfd.329.1257101673914; Sun, 
	01 Nov 2009 10:54:33 -0800 (PST)
Date: Mon, 2 Nov 2009 00:24:33 +0530
Message-ID: <d019d53c0911011054w24c3b28au8ab2e54fc85e28c2@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd312d6b863c1047753caca
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: On grub_strchr implementation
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
X-List-Received-Date: Sun, 01 Nov 2009 18:54:41 -0000

--000e0cd312d6b863c1047753caca
Content-Type: text/plain; charset=ISO-8859-1

hi,


As per http://www.opengroup.org/onlinepubs/009695399/functions/strchr.html
strchr method should consider '\0' as part of the string, which means,
strchr should return '\0' character position when it is passed as the
character to look for.

I believe, grub_strchr is intended to mimic standard strchr semantics,
but its implementation doesn't confrom the above requirement.  Same
goes for grub_strrchr function too.  Attached is the patch to fix both
of these.


thanks,
-- 
bvk-chaitanya

--000e0cd312d6b863c1047753caca
Content-Type: application/octet-stream; name="fix-strchar.patch"
Content-Disposition: attachment; filename="fix-strchar.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1i5rnsu0

PT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZycKLS0tIENoYW5nZUxvZwkyMDA5LTEwLTMwIDIy
OjUxOjUyICswMDAwCisrKyBDaGFuZ2VMb2cJMjAwOS0xMS0wMSAxODozOTo1NCArMDAwMApAQCAt
MSwzICsxLDggQEAKKzIwMDktMTEtMDIgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdtYWls
LmNvbT4KKworCSoga2Vybi9taXNjLmM6IEZpeGVkIGdydWJfc3RyY2hyIGFuZCBncnViX3N0cnJj
aHIgZnVuY3Rpb25zIGZvcgorCSdcMCcgY2FzZS4KKwogMjAwOS0xMC0zMCAgUm9iZXJ0IE1pbGxh
biAgPHJtaC5ncnViQGF5YmFidHUuY29tPgogCiAJRml4IGJ1aWxkIHByb2JsZW0uCgo9PT0gbW9k
aWZpZWQgZmlsZSAna2Vybi9taXNjLmMnCi0tLSBrZXJuL21pc2MuYwkyMDA5LTA4LTI0IDE5OjQw
OjQwICswMDAwCisrKyBrZXJuL21pc2MuYwkyMDA5LTExLTAxIDE4OjQ5OjA4ICswMDAwCkBAIC0y
MjMsMTIgKzIyMywxNiBAQAogY2hhciAqCiBncnViX3N0cmNociAoY29uc3QgY2hhciAqcywgaW50
IGMpCiB7Ci0gIHdoaWxlICgqcykKKyAgaWYgKCEgcykKKyAgICByZXR1cm4gMDsKKworICBkbwog
ICAgIHsKICAgICAgIGlmICgqcyA9PSBjKQogCXJldHVybiAoY2hhciAqKSBzOwogICAgICAgcysr
OwogICAgIH0KKyAgd2hpbGUgKCpzKTsKIAogICByZXR1cm4gMDsKIH0KQEAgLTIzOCwxMiArMjQy
LDE1IEBACiB7CiAgIGNoYXIgKnAgPSAwOwogCi0gIHdoaWxlICgqcykKKyAgaWYgKCEgcykKKyAg
ICByZXR1cm4gMDsKKworICBkbwogICAgIHsKICAgICAgIGlmICgqcyA9PSBjKQogCXAgPSAoY2hh
ciAqKSBzOwotICAgICAgcysrOwogICAgIH0KKyAgd2hpbGUgKCpzKyspOwogCiAgIHJldHVybiBw
OwogfQoK
--000e0cd312d6b863c1047753caca--


