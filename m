Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NsIzY-0000Zf-NP
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2010 12:54:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NsIzV-0000Xd-VC
	for grub-devel@gnu.org; Thu, 18 Mar 2010 12:54:38 -0400
Received: from [140.186.70.92] (port=37834 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NsIzT-0000Vz-UF
	for grub-devel@gnu.org; Thu, 18 Mar 2010 12:54:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsIzS-0003Ej-Sh
	for grub-devel@gnu.org; Thu, 18 Mar 2010 12:54:35 -0400
Received: from mail-pz0-f182.google.com ([209.85.222.182]:42019)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsIzS-0003Ef-Nh
	for grub-devel@gnu.org; Thu, 18 Mar 2010 12:54:34 -0400
Received: by pzk12 with SMTP id 12so1225293pzk.14
	for <grub-devel@gnu.org>; Thu, 18 Mar 2010 09:54:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=HL1LpcS2eB8HiT/zW1h0HwRtWcGOifxaXq7XJrQ7an8=;
	b=pBGlUt7hsiBgoZnnPFRcFVesHpMkGU4ObY4mP4dEigsKQOf+KHrHYZnqtxR7l6lGN4
	nbHXenmt1xkV0Bh3nMzqOwwHNlLv+94Y4gd+3WUuA8tlTRhiR7zC+Ab7FJiPHI+rjl4B
	VeYzd4+Zp8kDtUKeEGXAEqVDUqafmmXHPCIHE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=X3jMcK62kO7uGORrLtf4Mxn9dCoQFy5PC/+6IAe6mqsP1g2onZSSI8sJza091mXUvp
	wQd6Tin1D6IRHbBK9orA9fZ5okz9tXdcBDFbumu9Dts1Wnm2xf77UFHzr0MUp0VZqsx0
	9I7/FOj5UfNEe2ByqRVcIN06mO3WonkbA0zeo=
MIME-Version: 1.0
Received: by 10.142.196.17 with SMTP id t17mr1426649wff.118.1268931272956; 
	Thu, 18 Mar 2010 09:54:32 -0700 (PDT)
Date: Thu, 18 Mar 2010 12:54:32 -0400
Message-ID: <c2106971003180954u23844209v7226706329b16c83@mail.gmail.com>
From: Mario Vazquez <mariovazq@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0cd15316c4dce10482161536
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: RE: grub themes fail to load due to missing dependencies
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Mar 2010 16:54:38 -0000

--000e0cd15316c4dce10482161536
Content-Type: text/plain; charset=ISO-8859-1

In my previous post the patch was recognized as binary.  Included the
patch with a description entry to see if this time is recognized
correctly.

--000e0cd15316c4dce10482161536
Content-Type: application/octet-stream; name="gfxmenu-dependencies.patch"
Content-Disposition: attachment; filename="gfxmenu-dependencies.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g6xsss0h0

RGVzY3JpcHRpb246IEFkZHMgZGVwZW5kZW5jeSBjaGVja2luZyBvZiBmb250IGFuZCBpbWFnZXMg
dXNlZCBieSBzZWxlY3RlZCB0aGVtZQoKZGlmZiAtdXIgZ3J1Yi0xLjk4Lm9yaWcvdXRpbC9ncnVi
LmQvMDBfaGVhZGVyLmluIGdydWItMS45OC91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KLS0tIGdy
dWItMS45OC5vcmlnL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgkyMDEwLTAzLTEyIDEyOjU0OjEy
LjY4NjU4OTY4MSAtMDQwMAorKysgZ3J1Yi0xLjk4L3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgky
MDEwLTAzLTEzIDAxOjU1OjA0LjQyNTQzNzY3MyAtMDQwMApAQCAtMTA4LDYgKzEwOCwyOCBAQAog
CSYmIGlzX3BhdGhfcmVhZGFibGVfYnlfZ3J1YiAkR1JVQl9USEVNRTsgdGhlbgogICAgIGVjaG8g
IkZvdW5kIHRoZW1lOiAkR1JVQl9USEVNRSIgPiYyCiAgICAgcHJlcGFyZV9ncnViX3RvX2FjY2Vz
c19kZXZpY2UgYCR7Z3J1Yl9wcm9iZX0gLS10YXJnZXQ9ZGV2aWNlICRHUlVCX1RIRU1FYCB8IHNl
ZCAtZSAicy9eLyAgLyIKKyAgICB0aGVtZV9kaXI9YGRpcm5hbWUgJEdSVUJfVEhFTUVgCisgICAg
b2xkX3JlYWRlcj0ibnVsbCIKKyAgICAjIGFkZCBhbnkgZm9udCBkZXBlbmRlbmN5CisgICAgZm9y
IGYgaW4gJHt0aGVtZV9kaXJ9LyoucGYyIDsgZG8KKyAgICAgICAgaWYgWyAtZSAkZiBdIDsgdGhl
bgorICAgICAgICAgICAgZWNobyAiICBsb2FkZm9udCAoXCRyb290KWBtYWtlX3N5c3RlbV9wYXRo
X3JlbGF0aXZlX3RvX2l0c19yb290ICRmYCIKKyAgICAgICAgZmkKKyAgICBkb25lIAorICAgICMg
YWRkaW5nIGluc21vZCBkZXBlbmRlbmNpZXMgZm9yIGltYWdlcworICAgIGZvciBmIGluICR7dGhl
bWVfZGlyfS8qLntqcGcsanBlZyxwbmcsdGdhfSA7IGRvCisgICAgICAgIGlmIFsgLWUgJGYgXSA7
IHRoZW4KKyAgICAgICAgICAgIGNhc2UgJGYgaW4KKyAgICAgICAgICAgICAgICAqLnBuZykgICAg
ICAgICByZWFkZXI9cG5nIDs7CisgICAgICAgICAgICAgICAgKi50Z2EpICAgICAgICAgcmVhZGVy
PXRnYSA7OworICAgICAgICAgICAgICAgICouanBnfCouanBlZykgIHJlYWRlcj1qcGVnIDs7Cisg
ICAgICAgICAgICBlc2FjCisgICAgICAgICAgICBpZiBbICRvbGRfcmVhZGVyICE9ICRyZWFkZXIg
XSA7IHRoZW4KKyAgICAgICAgICAgICAgIGVjaG8gIiAgaW5zbW9kICR7cmVhZGVyfSIKKyAgICAg
ICAgICAgICAgICBvbGRfcmVhZGVyPSRyZWFkZXIKKyAgICAgICAgICAgIGZpCisgICAgICAgICBm
aQorICAgIGRvbmUgCiAgICAgY2F0IDw8IEVPRgogICBpbnNtb2QgZ2Z4bWVudQogICBzZXQgdGhl
bWU9KFwkcm9vdClgbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAkR1JVQl9U
SEVNRWAK
--000e0cd15316c4dce10482161536--


