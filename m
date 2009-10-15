Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyKCD-0007z3-Kk
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyKC9-0007yI-Tp
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyKC4-0007vQ-7K
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:17 -0400
Received: from [199.232.76.173] (port=59506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyKC3-0007vF-TU
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:11 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55998)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <kapica@fel.cvut.cz>) id 1MyKC3-0004bD-Bj
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:11 -0400
Received: from max.feld.cvut.cz ([147.32.192.36])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kapica@fel.cvut.cz>) id 1MyKC0-0007Ni-Qr
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:52:09 -0400
Received: from localhost (unknown [192.168.200.4])
	by max.feld.cvut.cz (Postfix) with ESMTP id 4DBDA19F33CA;
	Thu, 15 Oct 2009 08:52:06 +0200 (CEST)
X-Virus-Scanned: IMAP AMAVIS
Received: from max.feld.cvut.cz ([192.168.200.1])
	by localhost (styx.feld.cvut.cz [192.168.200.4]) (amavisd-new,
	port 10044)
	with ESMTP id szhT5u+6II+Q; Thu, 15 Oct 2009 08:52:02 +0200 (CEST)
Received: from imap.feld.cvut.cz (imap.feld.cvut.cz [147.32.192.34])
	by max.feld.cvut.cz (Postfix) with ESMTP id 07BDF19F33A0;
	Thu, 15 Oct 2009 08:52:02 +0200 (CEST)
Received: from woodstock (lkspc1.felk.cvut.cz [147.32.86.51])
	(Authenticated sender: kapical1)
	by imap.feld.cvut.cz (Postfix) with ESMTPSA id DA7E5FA003;
	Thu, 15 Oct 2009 08:52:01 +0200 (CEST)
Content-Type: multipart/mixed; boundary=----------vnpvVlmBduJqDNXMFSTfcQ
Organization: =?utf-8?B?xIxWVVQgdiBQcmF6ZSAtIEZha3VsdGEgZWxla3Ryb3RlY2huaWNrw6E=?=
Date: Thu, 15 Oct 2009 08:52:01 +0200
To: grub-devel@gnu.org
MIME-Version: 1.0
From: =?utf-8?B?QWxlxaEgS2FwaWNh?= <kapica@fel.cvut.cz>
Message-ID: <op.u1txcyegdqmfw5@woodstock>
User-Agent: Opera Mail/10.10 (Linux)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Patch for export IP addresses from PXE into grub2 enviroment
 variables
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
X-List-Received-Date: Thu, 15 Oct 2009 06:52:18 -0000

------------vnpvVlmBduJqDNXMFSTfcQ
Content-Type: text/plain; charset=utf-8; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable

Could I ask you for apply patch from attachment on pxecmd.c in grub2, ple=
ase? It's adding an option -s to the command pxe, which do make possible =
set IP addresses of the server and the client machine, got from PXE, amon=
g grub2 enviroment variables.
DHCP gives IP according to MAC address, and we use it to identify the cli=
ent station by IP address.

Thanks a lot, with regards Ale=C5=A1 Kapica

--=20
Using Opera's revolutionary e-mail client: http://www.opera.com/mail/
------------vnpvVlmBduJqDNXMFSTfcQ
Content-Disposition: attachment; filename=set_pxeinfo_into_enviroment_variables.diff
Content-Type: application/octet-stream; name=set_pxeinfo_into_enviroment_variables.diff
Content-Transfer-Encoding: Base64

ZGlmZiAtLWdpdCBhL2dydWIyL2NvbW1hbmRzL2kzODYvcGMvcHhlY21kLmMgYi9n
cnViMi9jb21tYW5kcy9pMzg2L3BjL3B4ZWNtZC5jCmluZGV4IGRmNTM4NzAuLjA2
NmQ5YTAgMTAwNjQ0Ci0tLSBhL2dydWIyL2NvbW1hbmRzL2kzODYvcGMvcHhlY21k
LmMKKysrIGIvZ3J1YjIvY29tbWFuZHMvaTM4Ni9wYy9weGVjbWQuYwpAQCAtMjIs
MTIgKzIyLDE0IEBACiAjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+CiAjaW5jbHVkZSA8
Z3J1Yi9tYWNoaW5lL3B4ZS5oPgogI2luY2x1ZGUgPGdydWIvZXh0Y21kLmg+Cisj
aW5jbHVkZSA8Z3J1Yi9lbnYuaD4KIAogc3RhdGljIGNvbnN0IHN0cnVjdCBncnVi
X2FyZ19vcHRpb24gb3B0aW9uc1tdID0KIHsKICAgICB7ImluZm8iLCAnaScsIDAs
ICJzaG93IFBYRSBpbmZvcm1hdGlvbi4iLCAwLCAwfSwKICAgICB7ImJzaXplIiwg
J2InLCAwLCAic2V0IFBYRSBibG9jayBzaXplIiwgMCwgQVJHX1RZUEVfSU5UfSwK
ICAgICB7InVubG9hZCIsICd1JywgMCwgInVubG9hZCBQWEUgc3RhY2suIiwgMCwg
MH0sCisgICAgeyJzZXQiLCAncycsIDAsICJzZXQgbmV0d29yayB2YXJpYWJsZXMg
UFhFX0lQIGV0Yy4iLCAwLCAwfSwKICAgICB7MCwgMCwgMCwgMCwgMCwgMH0KICAg
fTsKIApAQCAtNDMsNiArNDUsMTUgQEAgcHJpbnRfaXAgKGdydWJfdWludDMyX3Qg
aXApCiAgICAgfQogICBncnViX3ByaW50ZiAoIiVkIiwgaXApOwogfQorc3RhdGlj
IHZvaWQKK3NldF9pcDJlbnZfdmFyKGNoYXIgKnZhcl9uYW1lLCBncnViX3VpbnQz
Ml90IGlwKQoreworCWNoYXIgc1syMF07CisJZ3J1Yl9zcHJpbnRmIChzLCIlZC4l
ZC4lZC4lZCIsIChpcD4+MCkmMHhGRiwKKwkJKGlwPj44KSYweEZGLCAoaXA+PjE2
KSYweEZGLCAoaXA+PjI0KSYweEZGKTsKKwlncnViX2Vudl9zZXQgKHZhcl9uYW1l
LCBzKTsKK30KKwogCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9jbWRfcHhlIChn
cnViX2V4dGNtZF90IGNtZCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLApAQCAtNzgsNiArODksMTMgQEAgZ3J1Yl9jbWRfcHhlIChncnViX2V4dGNt
ZF90IGNtZCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAg
ICAgZ3J1Yl9wcmludGYgKCJcbiIpOwogICAgIH0KIAorICBpZiAoc3RhdGVbM10u
c2V0KQorICAgIHsKKwkJc2V0X2lwMmVudl92YXIgKCJweGVfeW91cl9pcCIsIGdy
dWJfcHhlX3lvdXJfaXApOworCQlzZXRfaXAyZW52X3ZhciAoInB4ZV9zZXJ2ZXJf
aXAiLCBncnViX3B4ZV9zZXJ2ZXJfaXApOworCQlzZXRfaXAyZW52X3ZhciAoInB4
ZV9nYXRld2F5X2lwIiwgZ3J1Yl9weGVfZ2F0ZXdheV9pcCk7CisJfQorCiAgIGlm
IChzdGF0ZVsyXS5zZXQpCiAgICAgZ3J1Yl9weGVfdW5sb2FkICgpOwogCkBAIC04
OSw3ICsxMDcsNyBAQCBzdGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQ7CiBHUlVCX01P
RF9JTklUKHB4ZWNtZCkKIHsKICAgY21kID0gZ3J1Yl9yZWdpc3Rlcl9leHRjbWQg
KCJweGUiLCBncnViX2NtZF9weGUsIEdSVUJfQ09NTUFORF9GTEFHX0JPVEgsCi0J
CQkgICAgICAicHhlIFstaXwtYnwtdV0iLAorCQkJICAgICAgInB4ZSBbLWl8LWJ8
LXV8LXMnXSIsCiAJCQkgICAgICAiQ29tbWFuZCB0byBjb250cm9sIHRoZSBQWEUg
ZGV2aWNlLiIsIG9wdGlvbnMpOwogfQogCg==

------------vnpvVlmBduJqDNXMFSTfcQ--



