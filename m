Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FZC08-0002kN-7D
	for mharc-grub-devel@gnu.org; Thu, 27 Apr 2006 15:18:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FZC06-0002kD-Vj
	for grub-devel@gnu.org; Thu, 27 Apr 2006 15:18:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FZC05-0002jp-2A
	for grub-devel@gnu.org; Thu, 27 Apr 2006 15:18:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FZC04-0002jm-Rq
	for grub-devel@gnu.org; Thu, 27 Apr 2006 15:18:04 -0400
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FZC32-0007Fa-O6
	for grub-devel@gnu.org; Thu, 27 Apr 2006 15:21:09 -0400
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 05B497059E
	for <grub-devel@gnu.org>; Thu, 27 Apr 2006 22:18:01 +0300 (EEST)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 28043-08 for <grub-devel@gnu.org>;
	Thu, 27 Apr 2006 22:18:00 +0300 (EEST)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id AC5A27011C
	for <grub-devel@gnu.org>; Thu, 27 Apr 2006 22:18:00 +0300 (EEST)
Message-ID: <445118ED.5010509@nic.fi>
Date: Thu, 27 Apr 2006 22:18:05 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5.0.2 (Windows/20060308)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.94.0.0
Content-Type: multipart/mixed; boundary="------------070007030706060301060403"
X-Virus-Scanned: by lut.fi
Subject: [patch] PowerPC: Removed duplicate query..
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
X-List-Received-Date: Thu, 27 Apr 2006 19:18:07 -0000

This is a multi-part message in MIME format.
--------------070007030706060301060403
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

I was looking at PowerPC's kernel code at one point and noticed that
"/chosen" is queried multiple times. This message contains attachment
removing this duplication.

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen

--------------070007030706060301060403
Content-Type: text/plain;
 name="powerpc.diff"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="powerpc.diff"

SW5kZXg6IENoYW5nZUxvZwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnVi
L2dydWIyL0NoYW5nZUxvZyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yNDgKZGlmZiAtdSAt
cjEuMjQ4IENoYW5nZUxvZwotLS0gQ2hhbmdlTG9nCTI2IEFwciAyMDA2IDIxOjU4OjM1IC0w
MDAwCTEuMjQ4CisrKyBDaGFuZ2VMb2cJMjcgQXByIDIwMDYgMTk6MDg6MzkgLTAwMDAKQEAg
LTEsMyArMSw4IEBACisyMDA2LTA0LTI3ICBWZXNhIEphYXNrZWxhaW5lbiAgPGNoYWFjQG5p
Yy5maT4KKworCSoga2Vybi9wb3dlcnBjL2llZWUxMjc1L2luaXQuYyAoZ3J1Yl9tYWNoaW5l
X2luaXQpOiBSZW1vdmVkCisJZHVwbGljYXRlZCBxdWVyeSBmb3IgSUVFRS0xMjc1J3MgIi9j
aG9zZW4iLgorCiAyMDA2LTA0LTI2ICBZb3NoaW5vcmkgSy4gT2t1amkgIDxva3VqaUBlbmJ1
Zy5vcmc+CiAKIAkqIHV0aWwvaTM4Ni9wYy9ncnViLW1raW1hZ2UuYyAoY29tcHJlc3Nfa2Vy
bmVsKTogQ2FzdCBhcmd1bWVudHMKSW5kZXg6IGtlcm4vcG93ZXJwYy9pZWVlMTI3NS9pbml0
LmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PQpSQ1MgZmlsZTogL3NvdXJjZXMvZ3J1Yi9ncnViMi9rZXJuL3Bv
d2VycGMvaWVlZTEyNzUvaW5pdC5jLHYKcmV0cmlldmluZyByZXZpc2lvbiAxLjI1CmRpZmYg
LXUgLXIxLjI1IGluaXQuYwotLS0ga2Vybi9wb3dlcnBjL2llZWUxMjc1L2luaXQuYwkyNiBB
cHIgMjAwNiAwMjoyMDoxMiAtMDAwMAkxLjI1CisrKyBrZXJuL3Bvd2VycGMvaWVlZTEyNzUv
aW5pdC5jCTI3IEFwciAyMDA2IDE5OjA4OjM5IC0wMDAwCkBAIC0xMTYsNyArMTE2LDYgQEAK
IGdydWJfbWFjaGluZV9pbml0ICh2b2lkKQogewogICBjaGFyIGFyZ3NbMjU2XTsKLSAgZ3J1
Yl9pZWVlMTI3NV9waGFuZGxlX3QgY2hvc2VuOwogICBpbnQgYWN0dWFsOwogICBleHRlcm4g
Y2hhciBfc3RhcnQ7CiAKQEAgLTEzNyw4ICsxMzYsNyBAQAogICBncnViX29mZGlza19pbml0
ICgpOwogCiAgIC8qIFByb2Nlc3MgY29tbWFuZGxpbmUuICAqLwotICBncnViX2llZWUxMjc1
X2ZpbmRkZXZpY2UgKCIvY2hvc2VuIiwgJmNob3Nlbik7Ci0gIGlmIChncnViX2llZWUxMjc1
X2dldF9wcm9wZXJ0eSAoY2hvc2VuLCAiYm9vdGFyZ3MiLCAmYXJncywKKyAgaWYgKGdydWJf
aWVlZTEyNzVfZ2V0X3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3NlbiwgImJvb3Rhcmdz
IiwgJmFyZ3MsCiAJCQkJICBzaXplb2YgYXJncywgJmFjdHVhbCkgPT0gMAogICAgICAgJiYg
YWN0dWFsID4gMSkKICAgICB7Cg==
--------------070007030706060301060403--


