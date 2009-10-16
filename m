Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MylCb-0007Ke-4z
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 07:42:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MylCY-0007I0-4z
	for grub-devel@gnu.org; Fri, 16 Oct 2009 07:42:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MylCS-0007Eu-Nu
	for grub-devel@gnu.org; Fri, 16 Oct 2009 07:42:29 -0400
Received: from [199.232.76.173] (port=45425 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MylCS-0007EE-9y
	for grub-devel@gnu.org; Fri, 16 Oct 2009 07:42:24 -0400
Received: from max.feld.cvut.cz ([147.32.192.36]:54461)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kapica@fel.cvut.cz>) id 1MylCR-0002po-20
	for grub-devel@gnu.org; Fri, 16 Oct 2009 07:42:23 -0400
Received: from localhost (unknown [192.168.200.4])
	by max.feld.cvut.cz (Postfix) with ESMTP id 665AA19F3416
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 13:42:18 +0200 (CEST)
X-Virus-Scanned: IMAP AMAVIS
Received: from max.feld.cvut.cz ([192.168.200.1])
	by localhost (styx.feld.cvut.cz [192.168.200.4]) (amavisd-new,
	port 10044) with ESMTP id OlvVo8FzBUVr for <grub-devel@gnu.org>;
	Fri, 16 Oct 2009 13:42:13 +0200 (CEST)
Received: from imap.feld.cvut.cz (imap.feld.cvut.cz [147.32.192.34])
	by max.feld.cvut.cz (Postfix) with ESMTP id AB44B19F3408
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 13:42:13 +0200 (CEST)
Received: from woodstock (lkspc1.felk.cvut.cz [147.32.86.51])
	(Authenticated sender: kapical1)
	by imap.feld.cvut.cz (Postfix) with ESMTPSA id 93D43FA004
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 13:42:10 +0200 (CEST)
Content-Type: multipart/mixed; boundary=----------NK53Z3q2apxGZUe2hPhEJf
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Fri, 16 Oct 2009 13:42:09 +0200
MIME-Version: 1.0
From: =?utf-8?B?QWxlxaEgS2FwaWNh?= <kapica@fel.cvut.cz>
Organization: =?utf-8?B?xIxWVVQgdiBQcmF6ZSAtIEZha3VsdGEgZWxla3Ryb3RlY2huaWNrw6E=?=
Message-ID: <op.u1v5gigbdqmfw5@woodstock>
User-Agent: Opera Mail/10.10 (Linux)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Using network informations from PXE as grub2 enviroment variables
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
X-List-Received-Date: Fri, 16 Oct 2009 11:42:30 -0000

------------NK53Z3q2apxGZUe2hPhEJf
Content-Type: text/plain; charset=utf-8; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable

Dear friends,

You have missunderstood my previous post from Thu, 15 Oct 2009 08:52:01 +=
0200 when I post patch, which fixies problem with identification of the b=
ooting machine in network by IP address.
The following discussion have nothing to do with my post. I want to clari=
fy porpose of my patch.

Nobody can't use options 150 from DHCP, because GRUB2 don't have any driv=
er for network adapters. Network task are done only through adapters PXE =
firmware. PXE passes informations only about IP addresses, but no DHCP op=
tions.

In current state these informations is possible only to list, that means =
that they aren't a part of the grubs environment.
My patch solve this. Now is this possible to set PXE informations as grub=
s environment variables, and use in them in grub.cfg for identification o=
f the booting machine.

Is there any problem with adding of my patch?

Ale=C5=A1 Kapica

--=20
Using Opera's revolutionary e-mail client: http://www.opera.com/mail/
------------NK53Z3q2apxGZUe2hPhEJf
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

------------NK53Z3q2apxGZUe2hPhEJf--



