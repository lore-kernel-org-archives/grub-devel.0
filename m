Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LA5NL-0007b5-36
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2008 11:23:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LA5NJ-0007aa-CY
	for grub-devel@gnu.org; Tue, 09 Dec 2008 11:23:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LA5NG-0007ZA-9N
	for grub-devel@gnu.org; Tue, 09 Dec 2008 11:23:52 -0500
Received: from [199.232.76.173] (port=46117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LA5NG-0007Z5-1X
	for grub-devel@gnu.org; Tue, 09 Dec 2008 11:23:50 -0500
Received: from mail-bw0-f20.google.com ([209.85.218.20]:39448)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@alex-smith.me.uk>) id 1LA5NF-0004k7-Ez
	for grub-devel@gnu.org; Tue, 09 Dec 2008 11:23:49 -0500
Received: by bwz13 with SMTP id 13so14818bwz.18
	for <grub-devel@gnu.org>; Tue, 09 Dec 2008 08:23:45 -0800 (PST)
Received: by 10.223.113.136 with SMTP id a8mr297467faq.76.1228839825398;
	Tue, 09 Dec 2008 08:23:45 -0800 (PST)
Received: by 10.223.109.11 with HTTP; Tue, 9 Dec 2008 08:23:45 -0800 (PST)
Message-ID: <309a0db40812090823k182369c1m4957c32c1b23b231@mail.gmail.com>
Date: Tue, 9 Dec 2008 16:23:45 +0000
From: "Alex Smith" <alex@alex-smith.me.uk>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_62732_17971638.1228839825383"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix for PXE module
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
X-List-Received-Date: Tue, 09 Dec 2008 16:23:53 -0000

------=_Part_62732_17971638.1228839825383
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

A while ago I submitted a bug to the GRUB bugtracker with a patch
attached to fix the PXE module
(https://savannah.gnu.org/bugs/index.php?24661). It doesn't seem to
have been noticed so I'm submitting it here too.

The PXE TFTP API only allows one open connection at any one time. The
PXE module in GRUB2 has code to handle this in some places, but in
other places (grub_pxefs_open and grub_pxefs_close) it is not handled,
causing errors. For example, when I try to insert the multiboot module
from PXE, that wants to insert the _multiboot module, resulting in the
PXE call failing because 2 connections are being made.

I've attached a patch which handles this properly in grub_pxefs_open()
and grub_pxefs_close(). With these changes made I can successfully
load GRUB2 from PXE, and boot a kernel.

Thanks,
Alex

------=_Part_62732_17971638.1228839825383
Content-Type: application/octet-stream; name=grub2-r1886-pxe-fixup.patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_foirfi400
Content-Disposition: attachment; filename=grub2-r1886-pxe-fixup.patch

SW5kZXg6IGdydWIyL2ZzL2kzODYvcGMvcHhlLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gZ3J1YjIvZnMvaTM4
Ni9wYy9weGUuYwkocmV2aXNpb24gMTg4NikKKysrIGdydWIyL2ZzL2kzODYvcGMvcHhlLmMJKHdv
cmtpbmcgY29weSkKQEAgLTEyNSw2ICsxMjUsMTIgQEAKICAgc3RydWN0IGdydWJfcHhlX2RhdGEg
KmRhdGE7CiAgIGdydWJfZmlsZV90IGZpbGVfaW50LCBidWZpbzsKIAorICBpZiAoY3Vycl9maWxl
ICE9IDApCisgICAgeworICAgICAgZ3J1Yl9weGVfY2FsbCAoR1JVQl9QWEVOVl9URlRQX0NMT1NF
LCAmYy5jMik7CisgICAgICBjdXJyX2ZpbGUgPSAwOworICAgIH0KKwogICBjLmMxLnNlcnZlcl9p
cCA9IGdydWJfcHhlX3NlcnZlcl9pcDsKICAgYy5jMS5nYXRld2F5X2lwID0gZ3J1Yl9weGVfZ2F0
ZXdheV9pcDsKICAgZ3J1Yl9zdHJjcHkgKGMuYzEuZmlsZW5hbWUsIG5hbWUpOwpAQCAtMTkwLDcg
KzE5Niw4IEBACiAgICAgewogICAgICAgc3RydWN0IGdydWJfcHhlbnZfdGZ0cF9vcGVuIG87CiAK
LSAgICAgIGdydWJfcHhlX2NhbGwgKEdSVUJfUFhFTlZfVEZUUF9DTE9TRSwgJm8pOworICAgICAg
aWYgKGN1cnJfZmlsZSAhPSAwKQorICAgICAgICBncnViX3B4ZV9jYWxsIChHUlVCX1BYRU5WX1RG
VFBfQ0xPU0UsICZvKTsKIAogICAgICAgby5zZXJ2ZXJfaXAgPSBncnViX3B4ZV9zZXJ2ZXJfaXA7
CiAgICAgICBvLmdhdGV3YXlfaXAgPSBncnViX3B4ZV9nYXRld2F5X2lwOwpAQCAtMjI3LDcgKzIz
NCwxMiBAQAogewogICBzdHJ1Y3QgZ3J1Yl9weGVudl90ZnRwX2Nsb3NlIGM7CiAKLSAgZ3J1Yl9w
eGVfY2FsbCAoR1JVQl9QWEVOVl9URlRQX0NMT1NFLCAmYyk7CisgIGlmIChjdXJyX2ZpbGUgPT0g
ZmlsZSkKKyAgICB7CisgICAgICBncnViX3B4ZV9jYWxsIChHUlVCX1BYRU5WX1RGVFBfQ0xPU0Us
ICZjKTsKKyAgICAgIGN1cnJfZmlsZSA9IDA7CisgICAgfQorCiAgIGdydWJfZnJlZSAoZmlsZS0+
ZGF0YSk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cg==
------=_Part_62732_17971638.1228839825383--


