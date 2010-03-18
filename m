Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NsAkX-00073M-BF
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2010 04:06:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NsAkV-00072e-Oj
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:06:35 -0400
Received: from [140.186.70.92] (port=43146 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NsAkG-0006wa-E3
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:06:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsAk8-0001PK-OS
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:06:18 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:37344)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mariovazq@gmail.com>) id 1NsAk8-0001PG-IU
	for grub-devel@gnu.org; Thu, 18 Mar 2010 04:06:12 -0400
Received: by gyb13 with SMTP id 13so1687902gyb.0
	for <grub-devel@gnu.org>; Thu, 18 Mar 2010 01:06:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=FjR+b7pWW4A8WoD/QYAZzI2P9qTMg3A9E4PA6M3MKeQ=;
	b=O4ODBtFnbL3pa0GDs4kkO93ePUnQIuQmGyJa+D39nNgQhEtn/71NEle5GyciPh32TK
	ooNrzJANEhUx6mzAG5Ll2ZVxvO7F/zCH5vmqQpHrRjK40fmbB9IVlN294DdE80PKt1vQ
	inn2QV5X44oRRlYKo1J+u3lYfLVyLmXCIndAA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=N4vDL46IzZJZHZKebzEttXmOQis3aJ7Whse5QJ+mWMzxtALyM2zK+wPeW8uVvELJrE
	fTX9Vt70nv+qdZLgvp8WMyodBzu0Phd5e7ZiYdOWv0u30ynFTrR9enDJr4ISHBvK/xut
	ZE7bf9I9hl1xIDELpb1kRACqXcGTQ/lEKNI1Q=
MIME-Version: 1.0
Received: by 10.91.203.38 with SMTP id f38mr822421agq.18.1268899571840; Thu, 
	18 Mar 2010 01:06:11 -0700 (PDT)
Date: Thu, 18 Mar 2010 04:06:11 -0400
Message-ID: <c2106971003180106q40740c7bu1c8e2aacadf814d8@mail.gmail.com>
From: Mario Vazquez <mariovazq@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=001636b2b50d3c392304820eb4d8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub themes fail to load due to missing dependencies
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
X-List-Received-Date: Thu, 18 Mar 2010 08:06:35 -0000

--001636b2b50d3c392304820eb4d8
Content-Type: text/plain; charset=ISO-8859-1

Grub 1.98 comes with the gfxmenu patch. The code used to include the
entries in 00_header currently only adds the theme name, but nothing
else. Due to either a bug or feature, currently grub do not load
dependencies automatically. This means that when using a theme, it
will not load the image modules or fonts required by the selected
theme, causing it to fail to load at all.

I included a patch that searches the theme directory, and add the
entries just before the theme file.

How to reproduce:
 1. Put a GRUB_THEME entry with your theme in /etc/default/grub.
 2. Generate your grub.cfg with grub-mkconfig
 3. Reboot
 4. The theme will not load at all.

The patch was tested against both grub 1.98 and trunk r2263
https://savannah.gnu.org/bugs/?29251

--001636b2b50d3c392304820eb4d8
Content-Type: text/x-patch; charset=US-ASCII; name="gfxmenu-dependencies.patch"
Content-Disposition: attachment; filename="gfxmenu-dependencies.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

ZGlmZiAtdXIgZ3J1Yi0xLjk4Lm9yaWcvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIGdydWItMS45
OC91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KLS0tIGdydWItMS45OC5vcmlnL3V0aWwvZ3J1Yi5k
LzAwX2hlYWRlci5pbgkyMDEwLTAzLTEyIDEyOjU0OjEyLjY4NjU4OTY4MSAtMDQwMAorKysgZ3J1
Yi0xLjk4L3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgkyMDEwLTAzLTEzIDAxOjU1OjA0LjQyNTQz
NzY3MyAtMDQwMApAQCAtMTA4LDYgKzEwOCwyOCBAQAogCSYmIGlzX3BhdGhfcmVhZGFibGVfYnlf
Z3J1YiAkR1JVQl9USEVNRTsgdGhlbgogICAgIGVjaG8gIkZvdW5kIHRoZW1lOiAkR1JVQl9USEVN
RSIgPiYyCiAgICAgcHJlcGFyZV9ncnViX3RvX2FjY2Vzc19kZXZpY2UgYCR7Z3J1Yl9wcm9iZX0g
LS10YXJnZXQ9ZGV2aWNlICRHUlVCX1RIRU1FYCB8IHNlZCAtZSAicy9eLyAgLyIKKyAgICB0aGVt
ZV9kaXI9YGRpcm5hbWUgJEdSVUJfVEhFTUVgCisgICAgb2xkX3JlYWRlcj0ibnVsbCIKKyAgICAj
IGFkZCBhbnkgZm9udCBkZXBlbmRlbmN5CisgICAgZm9yIGYgaW4gJHt0aGVtZV9kaXJ9LyoucGYy
IDsgZG8KKyAgICAgICAgaWYgWyAtZSAkZiBdIDsgdGhlbgorICAgICAgICAgICAgZWNobyAiICBs
b2FkZm9udCAoXCRyb290KWBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290ICRm
YCIKKyAgICAgICAgZmkKKyAgICBkb25lIAorICAgICMgYWRkaW5nIGluc21vZCBkZXBlbmRlbmNp
ZXMgZm9yIGltYWdlcworICAgIGZvciBmIGluICR7dGhlbWVfZGlyfS8qLntqcGcsanBlZyxwbmcs
dGdhfSA7IGRvCisgICAgICAgIGlmIFsgLWUgJGYgXSA7IHRoZW4KKyAgICAgICAgICAgIGNhc2Ug
JGYgaW4KKyAgICAgICAgICAgICAgICAqLnBuZykgICAgICAgICByZWFkZXI9cG5nIDs7CisgICAg
ICAgICAgICAgICAgKi50Z2EpICAgICAgICAgcmVhZGVyPXRnYSA7OworICAgICAgICAgICAgICAg
ICouanBnfCouanBlZykgIHJlYWRlcj1qcGVnIDs7CisgICAgICAgICAgICBlc2FjCisgICAgICAg
ICAgICBpZiBbICRvbGRfcmVhZGVyICE9ICRyZWFkZXIgXSA7IHRoZW4KKyAgICAgICAgICAgICAg
IGVjaG8gIiAgaW5zbW9kICR7cmVhZGVyfSIKKyAgICAgICAgICAgICAgICBvbGRfcmVhZGVyPSRy
ZWFkZXIKKyAgICAgICAgICAgIGZpCisgICAgICAgICBmaQorICAgIGRvbmUgCiAgICAgY2F0IDw8
IEVPRgogICBpbnNtb2QgZ2Z4bWVudQogICBzZXQgdGhlbWU9KFwkcm9vdClgbWFrZV9zeXN0ZW1f
cGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAkR1JVQl9USEVNRWAK
--001636b2b50d3c392304820eb4d8--


