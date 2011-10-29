Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RK2Tl-00085r-Mp
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 02:33:17 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38911)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RK2Tj-00085l-Fo
	for grub-devel@gnu.org; Sat, 29 Oct 2011 02:33:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RK2Ti-0006FB-Fp
	for grub-devel@gnu.org; Sat, 29 Oct 2011 02:33:15 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:37257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RK2Ti-0006F3-6I
	for grub-devel@gnu.org; Sat, 29 Oct 2011 02:33:14 -0400
Received: by bkbzu5 with SMTP id zu5so3284692bkb.0
	for <grub-devel@gnu.org>; Fri, 28 Oct 2011 23:33:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=o86u9+Tzj4mkVDXFLez3MWMGY9HZH5U0EI+ePkkkm88=;
	b=bJq4EP+2G7CpQiLgz1oqDGfkHMQ3sWCP/L5Cnjpk3E68PCPLX0fY7ZldS3rdzfCQdd
	xVsQGorW0BRK83XsNRsMkQiMIbb/fgODox+/aHN1/BORbwNO+UR+9qCS9njutf9Ag1ZR
	ZETGqNjhKqz0btvkR8wbMlrGWSflQxJN8iMxw=
MIME-Version: 1.0
Received: by 10.204.138.88 with SMTP id z24mr4666124bkt.17.1319869992789; Fri,
	28 Oct 2011 23:33:12 -0700 (PDT)
Received: by 10.204.39.16 with HTTP; Fri, 28 Oct 2011 23:33:12 -0700 (PDT)
Date: Sat, 29 Oct 2011 15:33:12 +0900
Message-ID: <CAL0=0H3+hG05BGKnVZUMaqbC156exx5XqxN0DXp8ofS4nyDicw@mail.gmail.com>
Subject: #Patch : additional suffix for initrd files.
From: crocket <crockabiscuit@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0ce0f14e11e7e304b06a2e9a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Sat, 29 Oct 2011 06:33:16 -0000

--000e0ce0f14e11e7e304b06a2e9a
Content-Type: multipart/alternative; boundary=000e0ce0f14e11e7de04b06a2e98

--000e0ce0f14e11e7de04b06a2e98
Content-Type: text/plain; charset=ISO-8859-1

The patch is attached to this message and just modifies one line, so it can
be applied manually.
And it is against revision 3455.

--000e0ce0f14e11e7de04b06a2e98
Content-Type: text/html; charset=ISO-8859-1

The patch is attached to this message and just modifies one line, so it can be applied manually.<br>And it is against revision 3455.<br>

--000e0ce0f14e11e7de04b06a2e98--
--000e0ce0f14e11e7e304b06a2e9a
Content-Type: application/octet-stream; name="grub-r3455.diff"
Content-Disposition: attachment; filename="grub-r3455.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_guc8fak10

ZGlmZiAtTmF1ciBncnViLWEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gZ3J1Yi1iL3V0aWwvZ3J1
Yi5kLzEwX2xpbnV4LmluCi0tLSBncnViLWEvdXRpbC9ncnViLmQvMTBfbGludXguaW4JMjAxMS0x
MC0yMCAxMzoxMjoyNS40Njk3NjUwMDAgKzA5MDAKKysrIGdydWItYi91dGlsL2dydWIuZC8xMF9s
aW51eC5pbgkyMDExLTEwLTI1IDExOjQ2OjUxLjE0MDM4NTYzMiArMDkwMApAQCAtMTU1LDcgKzE1
NSw3IEBACiAgIGxpbnV4X3Jvb3RfZGV2aWNlX3RoaXN2ZXJzaW9uPSIke0xJTlVYX1JPT1RfREVW
SUNFfSIKIAogICBpbml0cmQ9Ci0gIGZvciBpIGluICJpbml0cmQuaW1nLSR7dmVyc2lvbn0iICJp
bml0cmQtJHt2ZXJzaW9ufS5pbWciIFwKKyAgZm9yIGkgaW4gImluaXRyZC5pbWctJHt2ZXJzaW9u
fSIgImluaXRyZC0ke3ZlcnNpb259LmltZyIgImluaXRyZC0ke3ZlcnNpb259Lmd6IiBcCiAJICAg
ImluaXRyZC0ke3ZlcnNpb259IiAiaW5pdHJhbWZzLSR7dmVyc2lvbn0uaW1nIiBcCiAJICAgImlu
aXRyZC5pbWctJHthbHRfdmVyc2lvbn0iICJpbml0cmQtJHthbHRfdmVyc2lvbn0uaW1nIiBcCiAJ
ICAgImluaXRyZC0ke2FsdF92ZXJzaW9ufSIgImluaXRyYW1mcy0ke2FsdF92ZXJzaW9ufS5pbWci
IFwK
--000e0ce0f14e11e7e304b06a2e9a--

