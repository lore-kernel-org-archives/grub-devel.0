Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nz2u2-0000OG-9Q
	for mharc-grub-devel@gnu.org; Tue, 06 Apr 2010 03:08:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nz2u0-0000Nl-QT
	for grub-devel@gnu.org; Tue, 06 Apr 2010 03:08:48 -0400
Received: from [140.186.70.92] (port=49891 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nz2tx-0000NP-Rl
	for grub-devel@gnu.org; Tue, 06 Apr 2010 03:08:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Nz2tv-0004U4-Re
	for grub-devel@gnu.org; Tue, 06 Apr 2010 03:08:45 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:36330)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Nz2tu-0004TT-UX
	for grub-devel@gnu.org; Tue, 06 Apr 2010 03:08:43 -0400
Received: by pwi2 with SMTP id 2so4253077pwi.0
	for <grub-devel@gnu.org>; Tue, 06 Apr 2010 00:08:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:received:message-id
	:subject:from:to:content-type;
	bh=3iwaIJVW2qFSEInQZDJQ1btM3G3IJdL3U2+wo9GWvXk=;
	b=VsEUfHmBK/UPpOGpM53NtHoS4rWTqJhDIQFoq8Hy8UYXfdIc6h5yTxfe5513ZoN1hA
	8KTYgm4JL6w0Tw+keRwjJonyErxryh+Z8M55ePI6jaXgKkERM5dEGgt2DfFHQUd4LEk1
	lr02nHgjhMimDTSW/j8D+rgGABNqWjKQgLccE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=LLzH7iOLt/3rDcIs6CYxdY+PTudVXsk4fg0xpqjnYfRESJcbmATNW6qV+twgdDphNh
	DSBipaMqaTnCaIGGn5LQ2auM/qYqIcANMAbtm27pJwEckEXRi1rSGR9r7IM4ujUQluU/
	DWTxxHhC4wPw4lsCUPrN6/sh4KjncxyK2nTw8=
MIME-Version: 1.0
Received: by 10.142.186.8 with HTTP; Tue, 6 Apr 2010 00:08:41 -0700 (PDT)
Date: Tue, 6 Apr 2010 12:38:41 +0530
Received: by 10.142.61.35 with SMTP id j35mr2402227wfa.124.1270537721181; Tue, 
	06 Apr 2010 00:08:41 -0700 (PDT)
Message-ID: <k2td019d53c1004060008j3d790fc8i371e71e23020e01c@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636e0b6208b768104838c1d3f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Unit testing framework fix for Qemu 0.12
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
X-List-Received-Date: Tue, 06 Apr 2010 07:08:49 -0000

--001636e0b6208b768104838c1d3f
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Latest qemu release, 0.12 has some changes on handling cmdline
options, that broke GRUB unit testing framework.  Attached patch fixes
this issue.  Its been tested with old and new qemu versions (0.11 and
0.12) and is working fine.



-- 
bvk.chaitanya

--001636e0b6208b768104838c1d3f
Content-Type: text/plain; charset=US-ASCII; name="fix-qemu-012.patch.txt"
Content-Disposition: attachment; filename="fix-qemu-012.patch.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g7od80hy0

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkKIyByZXZpc2lv
bl9pZDogYnZrLmdyb3Vwc0BnbWFpbC5jb20tMjAxMDA0MDYwNzAxNDQtcDlzcXk5OGVxdjkwdm80
bgojIHRhcmdldF9icmFuY2g6IGZpbGU6Ly8vaG9tZS9idmsvV29yay9ncnViMi9tYWlubGluZS8K
IyB0ZXN0YW1lbnRfc2hhMTogYjk5MzMzZmJkYzkwNWYwNmYxMjlhMmY5MDYwY2QwNWM5NzM4MmU5
NwojIHRpbWVzdGFtcDogMjAxMC0wNC0wNiAxMjozMTo1NyArMDUzMAojIGJhc2VfcmV2aXNpb25f
aWQ6IGJ2ay5ncm91cHNAZ21haWwuY29tLTIwMTAwNDA1MTk0NzMyLVwKIyAgIGIwcDM0ZjJsMWlu
OWtqaG4KIyAKIyBCZWdpbiBwYXRjaAo9PT0gbW9kaWZpZWQgZmlsZSAnQ2hhbmdlTG9nJwotLS0g
Q2hhbmdlTG9nCTIwMTAtMDQtMDUgMTk6NDc6MzIgKzAwMDAKKysrIENoYW5nZUxvZwkyMDEwLTA0
LTA2IDA3OjAxOjQ0ICswMDAwCkBAIC0xLDMgKzEsOSBAQAorMjAxMC0wNC0wNiAgQlZLIENoYWl0
YW55YSAgPGJ2ay5ncm91cHNAZ21haWwuY29tPgorCisJRml4IHVuaXQgdGVzdGluZyBmcmFtZXdv
cmsgZm9yIHFlbXUgMC4xMi4KKworCSogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluOiBSZW1vdmUg
LXNlcmlhbCBzdGRpbyBvcHRpb24uCisKIDIwMTAtMDQtMDYgIFZsYWRpbWlyIFNlcmJpbmVua28g
IDxwaGNvZGVyQGdtYWlsLmNvbT4KIAogCVBPU0lYIGhlYWRlciBmaWxlIHdyYXBwZXJzLgoKPT09
IG1vZGlmaWVkIGZpbGUgJ3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbicKLS0tIHRlc3RzL3V0aWwv
Z3J1Yi1zaGVsbC5pbgkyMDEwLTAxLTIyIDEzOjM3OjI3ICswMDAwCisrKyB0ZXN0cy91dGlsL2dy
dWItc2hlbGwuaW4JMjAxMC0wNC0wNiAwNjo1MToxMSArMDAwMApAQCAtMTM1LDcgKzEzNSw3IEBA
CiBjcCAke2lzb2ZpbGV9ICR7ZmRhZmlsZX0KIAogb3V0ZmlsZT1gbWt0ZW1wYAotcWVtdS1zeXN0
ZW0taTM4NiAke3FlbXVvcHRzfSAtbm9ncmFwaGljIC1zZXJpYWwgc3RkaW8gLWhkYSAke2hkYWZp
bGV9IC1mZGEgJHtmZGFmaWxlfSAtY2Ryb20gJHtpc29maWxlfSAtYm9vdCAke2Jvb3RkZXZ9IHwg
dHIgLWQgIlxyIiA+JHtvdXRmaWxlfQorcWVtdS1zeXN0ZW0taTM4NiAke3FlbXVvcHRzfSAtbm9n
cmFwaGljIC1oZGEgJHtoZGFmaWxlfSAtZmRhICR7ZmRhZmlsZX0gLWNkcm9tICR7aXNvZmlsZX0g
LWJvb3QgJHtib290ZGV2fSB8IHRyIC1kICJcciIgPiR7b3V0ZmlsZX0KIAogY2F0ICRvdXRmaWxl
CiAKCiMgQmVnaW4gYnVuZGxlCkl5QkNZWHBoWVhJZ2NtVjJhWE5wYjI0Z1luVnVaR3hsSUhZMENp
TUtRbHBvT1RGQldTWlRXWHdNWnQwQUF0TGZnQUF3VkhQLzkxc00KbFFTLy8vLytVQVc1Tm5zSXFt
N0t1MjdDYkFDVW1paGlFL0tNUVlpUFRSTm9taHBvQUFBbEVqS2JUSXhFTVNhQ2FNRUdBRU1nTUpF
ZwptaVU5VFRiVlAxVDJxWkF6U2FOTWpCUFVEeW1ob2N3Q2FZQk1oZ0FDWUpnQUFBa2lKcG9DYW5w
cHBrRTFUMU42TlRKQjVJQWFhSHFNCkw4M3dTa2VMTnVQb010cGJKNVJPQTF4bmpYU0phelBSSXM3
VUlMN2pvcDFmcVI5cDF4UHkrdDI3T0lucGFiYk4yVzFIbG9hQnJWcGwKU1kxem1qYW9GOWQ2V1B3
dlBNK3p5eFhaRFNUcU15S0hxVDdHaC9mbEZkY21YVkNHbndwTkRuU2NFR3VVcVlnTURZd2J0aTJY
ME1rWgpsQkI2VUZhQmVFVUd1TkRtb2ZrZGNKbU1PUWlmZ1pHRkM5ODBSRGtSRUdHQlhEa2lJaWVY
aFlMa1NZTjNwalNSb0pEUUxRRXVFVWxWCjhNYnVmNlRza0ZBdUp3a3RhQ3pGZWpCUVNtVHVJRTZP
ZEZuaVQzMmxSTTh4L0NNOHRBK3BRS2phSXFRWStKV0F2aldNUnVRVCtZMUEKdE1VQ3NhZmF4NHNk
cTRVTW9EYjA4QTBFZUoreTRzT0l5UHFqa284dXBMcXhEWVZiQW1hWndkcmxnRytjY2tJNnlmV3hF
UTRVbzZTMwpUZnB4T05URTNTSzNFcUZ1dXJaZ0lPUkczd0xJbkJhVkJHRVp5STNLTFhZV3dycm1v
S05kdjNoTWdtNTkyQlpIQnNEU2QrSnFOWHlXCmIyQ2FvTGgwZ3NJQ2pTY1ZMWlFLVzJCVHVwWUhN
S1FpRU54TXJ6alNISVV6ZlFndkN6a0JpVUtKc05rQ1ZaQ29pVUVTQTc2YXhYQlcKNWR6Mjc0cUVs
RkpWajF5SHNvUVAySzZ6RmlxVUtJWTBMakNEVGFUZnFhSXBDcmJXTW10SWhibVFaS2Q1RVZOZGQv
TTFWb3hKckRBdgpWckoySVVTcU1zRnJ6MkZNeGhnUVNONVlLTUV0b05xdi9nbFJtYnREQ1FQYStv
b3ZLSkxURU5qMUQ0YnVxNklQZ0RDYVZSaVNHQzBpCkl2TmhRWkRVbGc0VEhFdzh4NGhOS1V4aW5C
ZUFlSndyWTFlOTJZZ3g1Wm5lWHlPZEpGY0V4TWM5aDk0VnA3cDlPOVRudjdQQytWL0sKbmhqcU1C
V0lqK3RvYXBoaFM0REc0dE9tcWxXYzQrOUhkamlGUDEwUkpYWVFMaUpnZmdselNSY3Zraklqa01S
QjEyVVB2UVczQ0tsWQp4cCtKSU4yRzkycHpIUEpqc1pNZWQ5QXhUOFhzOTdDNFpIWTVqT0RDakY5
MHoyb2w4cTNjSzVuR1BvU1U2cDd4UE5MMEVKWnVuaWdaCnJnM3RSRU5EQ3RCWnlYSTE2bVBkb1hH
S0hVaE9USWl6Njl3NC9ocnh0T09DTFhSRUNtdExOWE1kM0c0RUg0K1ZsSXZKeGN6WlZOdzgKYklr
R01VandDb21lZk5QVmk4ZTViTjhxRW1NTGlMQmNyV2psZU9GS1krQlVGQXVXSHI4c3hNR1FtRmNL
dk9rNkk0SEExQ0pNQ21FQgpNWmcrM1BVVVhpZWdOSm1qSEt0M21YRFhjMzFJYURhK01ONXJMVEZa
RWJUWlFJR01pZmVtVUpOS0lXOUpFZkpKSFQxRDVqb09aN0FOCmY3Q0MxMHdrSFgvZzNDM0ZZMDZr
SGlqMGJJaWZrSmlRM1FIM3BJYnZFTUhEZXVZTjNwZVdFdnIwTXlKYVVaak1MMEEweHdYbWY1aVUK
bCt3T3l6MHRTUXgyVzhaQjZhcE9GNTVBS3dHNUFlZ1hnUklBYmxlcENwR0NEeERNOWgxN0V6c0pF
R1hXa2pGR3E4NHp5RU16TGl4TQpvRUMrWldqZ1pDSWhFQnlGU1NYS201bEpFdzFuQjRvUFdnazBH
QWlyRXhWVlNpcFNKREwrekpHNGxRRWlFT0p4SEpLUXc2a1RFcUhPCld1RW5TYVNQaHFIcUdDRGVL
N2dNTUsrUVZHKzJOQXlTSXFLRElyTXFpczUzWG1vdk5haXh0dTk1QTZXN2VkKzJrUXhjYkFtanJV
S3oKd3NqbVdKSWtVak9EQ3Bpa2hyeWd4QzFtQnBqWGpjZ0lGSVdzTkRxS1lYbjZ2V2t6VlR1N3F1
STR4OHcyRVZRNUFvZVJZTGdZbkdSUApRZ1hCVmtNbGNLdG5rNG8zSEpFUTI0b015cWl1dTBCZXZ0
N0NnWGl6QTFTUjBFL1JBM2NxVitpZ0xFK1l3UkZVcnNrR2RTbWU0dHJoCkx0LzR1NUlwd29TRDRH
TTI2QT09Cg==
--001636e0b6208b768104838c1d3f--


