Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RX8b6-0000V4-Hg
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2011 04:43:00 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44115)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8b3-0000TD-0S
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:42:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8b2-0001fS-0p
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:42:56 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:45431)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8b1-0001fI-T4
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:42:55 -0500
Received: by ggnq4 with SMTP id q4so5098962ggn.0
	for <grub-devel@gnu.org>; Sun, 04 Dec 2011 01:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=KK8fT+PS5pKHrHin2DFCMBF+ZXeYqDCH4qy/ay2vg00=;
	b=CzkD7NSxDC9ynMhFl7wgR0lOBkotD7V1yyn0TLMmjBZ0N8XXh8xHYJEIVPxW3KGZsN
	dJb+hwV07pzpvnzOjsCW8+UzLITWWubD1eShceMs31ggbCLB7/heS4KcCVnuBjPm1AXD
	JsPS4Oe2KWlBcpEctNW/YlVztSWoZ1/Ftzypc=
Received: by 10.182.92.97 with SMTP id cl1mr927869obb.21.1322991774381; Sun,
	04 Dec 2011 01:42:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.152.105 with HTTP; Sun, 4 Dec 2011 01:42:33 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Sun, 4 Dec 2011 15:12:33 +0530
Message-ID: <CAMPnHXw0jMeXwaimMoDBZ+4En6r6WbjAOs=0+Lh=d1gVBuhCjA@mail.gmail.com>
Subject: grub-mkstandalone fixes
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=14dae93b5c8cc0b64804b34106c6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Sun, 04 Dec 2011 09:42:58 -0000

--14dae93b5c8cc0b64804b34106c6
Content-Type: multipart/alternative; boundary=14dae93b5c8cc0b64304b34106c4

--14dae93b5c8cc0b64304b34106c4
Content-Type: text/plain; charset=UTF-8

Hi,
    It seems like grub-mkstandalone was copied directly from grub-mkrescue
without checking the options. Also there is no way to specify a grub.cfg to
be copied as (memdisk)/boot/grub/grub.cfg . The attached patch fixes all of
this. Pleas apply it.

Regards.

Keshav

--14dae93b5c8cc0b64304b34106c4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br>=C2=A0=C2=A0=C2=A0 It seems like grub-mkstandalone was copied direct=
ly from grub-mkrescue without checking the options. Also there is no way to=
 specify a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The atta=
ched patch fixes all of this. Pleas apply it.<br>

<br>Regards.<br><br>Keshav<br>

--14dae93b5c8cc0b64304b34106c4--
--14dae93b5c8cc0b64804b34106c6
Content-Type: text/x-patch; charset=US-ASCII; name="grub-mkstandalone-fixes.patch"
Content-Disposition: attachment; filename="grub-mkstandalone-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gvrv40mm0

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuaW4gYi91dGlsL2dydWItbWtzdGFu
ZGFsb25lLmluCmluZGV4IGUxNDBlY2MuLjE1YWY2YWQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1t
a3N0YW5kYWxvbmUuaW4KKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbgpAQCAtODYsNyAr
ODYsNyBAQCBkbwogCWV4aXQgMCA7OwogCiAgICAgLS1tb2R1bGVzKQotICAgICAgICBtb2R1bGVz
PWBhcmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OworCW1vZHVsZXM9YGFyZ3VtZW50ICRv
cHRpb24gIiRAImA7IHNoaWZ0IDs7CiAgICAgLS1tb2R1bGVzPSopCiAJbW9kdWxlcz1gZWNobyAi
JG9wdGlvbiIgfCBzZWQgJ3MvLS1tb2R1bGVzPS8vJ2AgOzsKIApAQCAtOTUsMTAgKzk1LDE1IEBA
IGRvCiAgICAgLS1vdXRwdXQ9KikKIAlvdXRwdXRfaW1hZ2U9YGVjaG8gIiRvcHRpb24iIHwgc2Vk
ICdzLy0tb3V0cHV0PS8vJ2AgOzsKIAorICAgIC1jIHwgLS1jb25maWcpCisJY29uZmlnX2ZpbGU9
YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7CisgICAgLS1jb25maWc9KikKKwljb25m
aWdfZmlsZT1gZWNobyAiJG9wdGlvbiIgfCBzZWQgJ3MvLS1jb25maWc9Ly8nYCA7OworCiAgICAg
LS1kaXJlY3RvcnkgfCAtZCkKLSAgICAgICAgc291cmNlX2RpcmVjdG9yeT1gYXJndW1lbnQgJG9w
dGlvbiAiJEAiYDsgc2hpZnQgOzsKKwlzb3VyY2VfZGlyZWN0b3J5PWBhcmd1bWVudCAkb3B0aW9u
ICIkQCJgOyBzaGlmdCA7OwogICAgIC0tZGlyZWN0b3J5PSopCi0Jc291cmNlX2RpcmVjdG9yeT1g
ZWNobyAiJG9wdGlvbiIgfCBzZWQgJ3MvLS1yb20tZGlyZWN0b3J5PS8vJ2AgOzsKKwlzb3VyY2Vf
ZGlyZWN0b3J5PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLWRpcmVjdG9yeT0vLydgIDs7CiAK
ICAgICAtLWdydWItbWtpbWFnZSkKIAlncnViX21raW1hZ2U9YGFyZ3VtZW50ICRvcHRpb24gIiRA
ImA7IHNoaWZ0IDs7CkBAIC0xMDgsMTIgKzExMywxMiBAQCBkbwogICAgIC0tY29tcHJlc3Npb24g
fCAtQykKIAljb21wcmVzc2lvbj1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKICAg
ICAtLWNvbXByZXNzaW9uPSopCi0gICAgICAgIGNvbXByZXNzaW9uPWBlY2hvICIke29wdGlvbn0v
IiB8IHNlZCAncy8tLXhvcnJpc289Ly8nYCA7OworCWNvbXByZXNzaW9uPWBlY2hvICIke29wdGlv
bn0vIiB8IHNlZCAncy8tLWNvbXByZXNzaW9uPS8vJ2AgOzsKIAogICAgIC0tZm9ybWF0IHwgLU8p
CiAJZm9ybWF0PWBhcmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OwogICAgIC0tZm9ybWF0
PSopCi0gICAgICAgIGZvcm1hdD1gZWNobyAiJHtvcHRpb259LyIgfCBzZWQgJ3MvLS14b3JyaXNv
PS8vJ2AgOzsKKwlmb3JtYXQ9YGVjaG8gIiR7b3B0aW9ufS8iIHwgc2VkICdzLy0tZm9ybWF0PS8v
J2AgOzsKIAogICAgICopCiAJc291cmNlPSIke3NvdXJjZX0gJHtvcHRpb259ICRAIjsgYnJlYWsg
OzsKQEAgLTE2MiwxMiArMTY3LDE3IEBAIGZvciBmaWxlIGluICIke3NvdXJjZV9kaXJlY3Rvcnl9
LyIqLm1vZCAiJHtzb3VyY2VfZGlyZWN0b3J5fS8iZWZpZW11MzIubyAiJHtzb3VyCiAgICAgICAg
IGNwIC1mICIkZmlsZSIgIiR7bWVtZGlza19kaXJ9Ii9ib290L2dydWIvCiAgICAgZmkKIGRvbmUK
KwogZm9yIGZpbGUgaW4gJHtwa2dsaWJfREFUQX07IGRvCiAgICAgaWYgdGVzdCAtZiAiJHtzb3Vy
Y2VfZGlyZWN0b3J5fS8ke2ZpbGV9IjsgdGhlbgogICAgICAgICBjcCAtZiAiJHtzb3VyY2VfZGly
ZWN0b3J5fS8ke2ZpbGV9IiAiJHttZW1kaXNrX2Rpcn0iL2Jvb3QvZ3J1Yi8KICAgICBmaQogZG9u
ZQogCitpZiB0ZXN0IC1mICIke2NvbmZpZ19maWxlfSI7IHRoZW4KKyAgICBjcCAtZiAiJHtjb25m
aWdfZmlsZX0iICIke21lbWRpc2tfZGlyfSIvYm9vdC9ncnViL2dydWIuY2ZnCitmaQorCiBta2Rp
ciAtcCAiJHttZW1kaXNrX2Rpcn0iL2Jvb3QvZ3J1Yi9sb2NhbGUKIGZvciBmaWxlIGluICIke3Nv
dXJjZV9kaXJlY3Rvcnl9Ii9wby8qLm1vOyBkbwogICAgIGlmIHRlc3QgLWYgIiRmaWxlIjsgdGhl
bgo=
--14dae93b5c8cc0b64804b34106c6--

