Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4ptX-0004Ph-U9
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 00:55:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4ptV-0004PD-AK
	for grub-devel@gnu.org; Mon, 02 Nov 2009 00:55:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4ptP-0004OX-Qd
	for grub-devel@gnu.org; Mon, 02 Nov 2009 00:55:55 -0500
Received: from [199.232.76.173] (port=44838 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4ptP-0004OS-Ho
	for grub-devel@gnu.org; Mon, 02 Nov 2009 00:55:51 -0500
Received: from mail-px0-f189.google.com ([209.85.216.189]:55444)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N4ptP-0007a9-2v
	for grub-devel@gnu.org; Mon, 02 Nov 2009 00:55:51 -0500
Received: by pxi27 with SMTP id 27so3155384pxi.25
	for <grub-devel@gnu.org>; Sun, 01 Nov 2009 21:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=XPLQxwDhcWge9eO1Rc4/sHMy00GH2lOX/Fdd1yEjlVQ=;
	b=K3IrQmknobXcvPAkrLdZL4e3CF7l/YNXYx55lhUXxRYuCulOBlYNNfGsMY5l5U9QRa
	EhNDR7HSSfx4xLkQ/gdr14Oqcldgp0KJrqpGBzG+LFw9ry1AXaO5tPSJN8ljyo1mcsw6
	44kOyheYx0uQPRAUEUuSMLXlsGdxqP/jqvqWM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Tp2DpzSBxiiDfTIgw1ngqFY1nj58bktjANpG5DZlz0V5P3h1qPJjFRVdHlFXhRE0ZI
	wGpjK1tFBajHKTU5yekjis4ew+1AMNVJ5w74SKuFU2UOus6FM3S1N7UyJIufsjNad+dX
	G1JOxm2aYid6qe6yYdadXryXAt87WbSHNeY6M=
MIME-Version: 1.0
Received: by 10.143.137.2 with SMTP id p2mr510590wfn.136.1257141350108; Sun, 
	01 Nov 2009 21:55:50 -0800 (PST)
In-Reply-To: <d019d53c0911011651k15b4bdachb6246ba277ee294b@mail.gmail.com>
References: <d019d53c0911011054w24c3b28au8ab2e54fc85e28c2@mail.gmail.com>
	<20091101215809.GA10489@thorin>
	<d019d53c0911011651k15b4bdachb6246ba277ee294b@mail.gmail.com>
Date: Mon, 2 Nov 2009 11:25:50 +0530
Message-ID: <d019d53c0911012155o2b913c93jea172e156e63d1d8@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd4ce929b0ed404775d074f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: On grub_strchr implementation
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
X-List-Received-Date: Mon, 02 Nov 2009 05:55:57 -0000

--000e0cd4ce929b0ed404775d074f
Content-Type: text/plain; charset=ISO-8859-1

Attached is the new patch without NULL dereference checks.

I looked at grub_strchr and grub_strrchr calls as much as I can, and
they don't seem to rely on NULL dereference behavior.  But it was not
feasible to verify this for some cases, as we are using function
pointers (like, grub_disk_dev->open, etc.).



thanks,
-- 
bvk-chaitanya

--000e0cd4ce929b0ed404775d074f
Content-Type: application/octet-stream; name="fix-strchr-strrchr.patch"
Content-Disposition: attachment; filename="fix-strchr-strrchr.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1itd2960

PT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZycKLS0tIENoYW5nZUxvZwkyMDA5LTEwLTMwIDIy
OjUxOjUyICswMDAwCisrKyBDaGFuZ2VMb2cJMjAwOS0xMS0wMSAxODozOTo1NCArMDAwMApAQCAt
MSwzICsxLDggQEAKKzIwMDktMTEtMDIgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdtYWls
LmNvbT4KKworCSoga2Vybi9taXNjLmM6IEZpeGVkIGdydWJfc3RyY2hyIGFuZCBncnViX3N0cnJj
aHIgZnVuY3Rpb25zIGZvcgorCSdcMCcgY2FzZS4KKwogMjAwOS0xMC0zMCAgUm9iZXJ0IE1pbGxh
biAgPHJtaC5ncnViQGF5YmFidHUuY29tPgogCiAJRml4IGJ1aWxkIHByb2JsZW0uCgo9PT0gbW9k
aWZpZWQgZmlsZSAna2Vybi9taXNjLmMnCi0tLSBrZXJuL21pc2MuYwkyMDA5LTA4LTI0IDE5OjQw
OjQwICswMDAwCisrKyBrZXJuL21pc2MuYwkyMDA5LTExLTAyIDA1OjQxOjI0ICswMDAwCkBAIC0y
MjMsMTIgKzIyMywxMyBAQAogY2hhciAqCiBncnViX3N0cmNociAoY29uc3QgY2hhciAqcywgaW50
IGMpCiB7Ci0gIHdoaWxlICgqcykKKyAgZG8KICAgICB7CiAgICAgICBpZiAoKnMgPT0gYykKIAly
ZXR1cm4gKGNoYXIgKikgczsKICAgICAgIHMrKzsKICAgICB9CisgIHdoaWxlICgqcyk7CiAKICAg
cmV0dXJuIDA7CiB9CkBAIC0yMzgsMTIgKzIzOSwxMiBAQAogewogICBjaGFyICpwID0gMDsKIAot
ICB3aGlsZSAoKnMpCisgIGRvCiAgICAgewogICAgICAgaWYgKCpzID09IGMpCiAJcCA9IChjaGFy
ICopIHM7Ci0gICAgICBzKys7CiAgICAgfQorICB3aGlsZSAoKnMrKyk7CiAKICAgcmV0dXJuIHA7
CiB9Cgo=
--000e0cd4ce929b0ed404775d074f--


