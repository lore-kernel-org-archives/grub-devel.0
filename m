Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RX8rB-000226-1b
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2011 04:59:37 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8r6-000217-J3
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:59:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8r5-0004hi-4j
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:59:32 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:39677)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RX8r4-0004hY-V6
	for grub-devel@gnu.org; Sun, 04 Dec 2011 04:59:31 -0500
Received: by ggnq4 with SMTP id q4so5103728ggn.0
	for <grub-devel@gnu.org>; Sun, 04 Dec 2011 01:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=Bm5ZDRtjY1QyZqa1cW/v9xrW0iSoOV4NqYo7TgFpXzA=;
	b=fnymZLy/JgDEXrXGCQW8OMGrDjPFbHOtuG7IpU8VYUG1Jx1+hi2cf7cQt8aLty35W4
	KKOb6xDmyU5velEDfP2Fr8LklENUBWPPhXdvropbCH/thKZBJFRE4SXg8bVWJMmQ5mp1
	2rG9a0spTsbkMyQXgisoDKcgaqgNPxqmLzfq0=
Received: by 10.182.2.136 with SMTP id 8mr922182obu.71.1322992770394; Sun, 04
	Dec 2011 01:59:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.152.105 with HTTP; Sun, 4 Dec 2011 01:59:09 -0800 (PST)
In-Reply-To: <CAMPnHXxDQjhfn9uJbVhgn-tarq3SsSCYbcyMnA_yTnD8ydTyWw@mail.gmail.com>
References: <CAMPnHXw0jMeXwaimMoDBZ+4En6r6WbjAOs=0+Lh=d1gVBuhCjA@mail.gmail.com>
	<CAMPnHXxDQjhfn9uJbVhgn-tarq3SsSCYbcyMnA_yTnD8ydTyWw@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Sun, 4 Dec 2011 15:29:09 +0530
Message-ID: <CAMPnHXzGKj_M7yYgtg_-G3_t_YgzGY2Kntu+kUDW-a-54jyeHg@mail.gmail.com>
Subject: Re: grub-mkstandalone fixes
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=f46d044518631eaa9c04b34142a8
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
X-List-Received-Date: Sun, 04 Dec 2011 09:59:34 -0000

--f46d044518631eaa9c04b34142a8
Content-Type: multipart/alternative; boundary=f46d044518631eaa9704b34142a6

--f46d044518631eaa9704b34142a6
Content-Type: text/plain; charset=UTF-8

On Sun, Dec 4, 2011 at 15:17, Keshav P R <the.ridikulus.rat@gmail.com>wrote:

> On Sun, Dec 4, 2011 at 15:12, Keshav P R <the.ridikulus.rat@gmail.com>wrote:
>
>> Hi,
>>     It seems like grub-mkstandalone was copied directly from
>> grub-mkrescue without checking the options. Also there is no way to specify
>> a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The attached
>> patch fixes all of this. Pleas apply it.
>>
>> Regards.
>>
>> Keshav
>>
>
> Minor fix in previous patch, new file attached.
>

--f46d044518631eaa9704b34142a6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Sun, Dec 4, 2011 at 15:17, Keshav P R <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:the.ridikulus.rat@gmail.com">the.ridikulus=
.rat@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"HOEnZb"><div class=3D"h5"><div class=3D"gmail_quote">On Sun, =
Dec 4, 2011 at 15:12, Keshav P R <span dir=3D"ltr">&lt;<a href=3D"mailto:th=
e.ridikulus.rat@gmail.com" target=3D"_blank">the.ridikulus.rat@gmail.com</a=
>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi,<br>=C2=A0=C2=A0=C2=A0 It seems like grub-mkstandalone was copied direct=
ly from grub-mkrescue without checking the options. Also there is no way to=
 specify a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The atta=
ched patch fixes all of this. Pleas apply it.<br>



<br>Regards.<span><font color=3D"#888888"><br><br>Keshav<br>
</font></span></blockquote></div><br></div></div>Minor fix in previous patc=
h, new file attached.<br>
</blockquote></div><br>

--f46d044518631eaa9704b34142a6--
--f46d044518631eaa9c04b34142a8
Content-Type: text/x-patch; charset=US-ASCII; name="grub-mkstandalone-fixes.patch"
Content-Disposition: attachment; filename="grub-mkstandalone-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gvrvl4rf1

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuaW4gYi91dGlsL2dydWItbWtzdGFu
ZGFsb25lLmluCmluZGV4IGUxNDBlY2MuLmRjYjIzNzIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1t
a3N0YW5kYWxvbmUuaW4KKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbgpAQCAtMzEsNyAr
MzEsNyBAQCBwa2dsaWJfREFUQT0ibW9kZGVwLmxzdCBjb21tYW5kLmxzdCBmcy5sc3QgcGFydG1h
cC5sc3QgcGFydHRvb2wubHN0IGhhbmRsZXIubHN0CiAKIHNlbGY9YGJhc2VuYW1lICQwYAogCi1z
b3VyY2VfZGlycmVjdG9yeT0KK3NvdXJjZV9kaXJlY3Rvcnk9CiBjb21wcmVzc2lvbj1hdXRvCiBm
b3JtYXQ9CiBncnViX21raW1hZ2U9JHtiaW5kaXJ9L2BlY2hvIGdydWItbWtpbWFnZSB8IHNlZCAk
e3RyYW5zZm9ybX1gCkBAIC01MSw2ICs1MSw3IEBAIE1ha2UgR1JVQiByZXNjdWUgaW1hZ2UuCiAg
IC1PLCAtLWZvcm1hdD1GT1JNQVQgICAgIGdlbmVyYXRlIGFuIGltYWdlIGluIGZvcm1hdAogICAg
ICAgICAgICAgICAgICAgICAgICAgICBhdmFpbGFibGUgZm9ybWF0czogJXMKICAgLUMsIC0tY29t
cHJlc3Npb249KHh6fG5vbmV8YXV0bykgIGNob29zZSB0aGUgY29tcHJlc3Npb24gdG8gdXNlCisg
IC1jLCAtLWNvbmZpZz1GSUxFICAgICAgIHVzZSBzcGVjaWZpZWQgZmlsZSBhcyBncnViLmNmZwog
ICAtLW1vZHVsZXM9TU9EVUxFUyAgICAgICBwcmUtbG9hZCBzcGVjaWZpZWQgbW9kdWxlcyBNT0RV
TEVTCiAgIC0tZ3J1Yi1ta2ltYWdlPUZJTEUgICAgIHVzZSBGSUxFIGFzIGdydWItbWtpbWFnZQog
CkBAIC04Niw3ICs4Nyw3IEBAIGRvCiAJZXhpdCAwIDs7CiAKICAgICAtLW1vZHVsZXMpCi0gICAg
ICAgIG1vZHVsZXM9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7CisJbW9kdWxlcz1g
YXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKICAgICAtLW1vZHVsZXM9KikKIAltb2R1
bGVzPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLW1vZHVsZXM9Ly8nYCA7OwogCkBAIC05NSwx
MCArOTYsMTUgQEAgZG8KICAgICAtLW91dHB1dD0qKQogCW91dHB1dF9pbWFnZT1gZWNobyAiJG9w
dGlvbiIgfCBzZWQgJ3MvLS1vdXRwdXQ9Ly8nYCA7OwogCisgICAgLWMgfCAtLWNvbmZpZykKKwlj
b25maWdfZmlsZT1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKKyAgICAtLWNvbmZp
Zz0qKQorCWNvbmZpZ19maWxlPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLWNvbmZpZz0vLydg
IDs7CisKICAgICAtLWRpcmVjdG9yeSB8IC1kKQotICAgICAgICBzb3VyY2VfZGlyZWN0b3J5PWBh
cmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OworCXNvdXJjZV9kaXJlY3Rvcnk9YGFyZ3Vt
ZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7CiAgICAgLS1kaXJlY3Rvcnk9KikKLQlzb3VyY2Vf
ZGlyZWN0b3J5PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLXJvbS1kaXJlY3Rvcnk9Ly8nYCA7
OworCXNvdXJjZV9kaXJlY3Rvcnk9YGVjaG8gIiRvcHRpb24iIHwgc2VkICdzLy0tZGlyZWN0b3J5
PS8vJ2AgOzsKIAogICAgIC0tZ3J1Yi1ta2ltYWdlKQogCWdydWJfbWtpbWFnZT1gYXJndW1lbnQg
JG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKQEAgLTEwOCwxMiArMTE0LDEyIEBAIGRvCiAgICAgLS1j
b21wcmVzc2lvbiB8IC1DKQogCWNvbXByZXNzaW9uPWBhcmd1bWVudCAkb3B0aW9uICIkQCJgOyBz
aGlmdCA7OwogICAgIC0tY29tcHJlc3Npb249KikKLSAgICAgICAgY29tcHJlc3Npb249YGVjaG8g
IiR7b3B0aW9ufS8iIHwgc2VkICdzLy0teG9ycmlzbz0vLydgIDs7CisJY29tcHJlc3Npb249YGVj
aG8gIiR7b3B0aW9ufSIgfCBzZWQgJ3MvLS1jb21wcmVzc2lvbj0vLydgIDs7CiAKICAgICAtLWZv
cm1hdCB8IC1PKQogCWZvcm1hdD1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKICAg
ICAtLWZvcm1hdD0qKQotICAgICAgICBmb3JtYXQ9YGVjaG8gIiR7b3B0aW9ufS8iIHwgc2VkICdz
Ly0teG9ycmlzbz0vLydgIDs7CisJZm9ybWF0PWBlY2hvICIke29wdGlvbn0iIHwgc2VkICdzLy0t
Zm9ybWF0PS8vJ2AgOzsKIAogICAgICopCiAJc291cmNlPSIke3NvdXJjZX0gJHtvcHRpb259ICRA
IjsgYnJlYWsgOzsKQEAgLTE2MiwxMiArMTY4LDE3IEBAIGZvciBmaWxlIGluICIke3NvdXJjZV9k
aXJlY3Rvcnl9LyIqLm1vZCAiJHtzb3VyY2VfZGlyZWN0b3J5fS8iZWZpZW11MzIubyAiJHtzb3Vy
CiAgICAgICAgIGNwIC1mICIkZmlsZSIgIiR7bWVtZGlza19kaXJ9Ii9ib290L2dydWIvCiAgICAg
ZmkKIGRvbmUKKwogZm9yIGZpbGUgaW4gJHtwa2dsaWJfREFUQX07IGRvCiAgICAgaWYgdGVzdCAt
ZiAiJHtzb3VyY2VfZGlyZWN0b3J5fS8ke2ZpbGV9IjsgdGhlbgogICAgICAgICBjcCAtZiAiJHtz
b3VyY2VfZGlyZWN0b3J5fS8ke2ZpbGV9IiAiJHttZW1kaXNrX2Rpcn0iL2Jvb3QvZ3J1Yi8KICAg
ICBmaQogZG9uZQogCitpZiB0ZXN0IC1mICIke2NvbmZpZ19maWxlfSI7IHRoZW4KKyAgICBjcCAt
ZiAiJHtjb25maWdfZmlsZX0iICIke21lbWRpc2tfZGlyfSIvYm9vdC9ncnViL2dydWIuY2ZnCitm
aQorCiBta2RpciAtcCAiJHttZW1kaXNrX2Rpcn0iL2Jvb3QvZ3J1Yi9sb2NhbGUKIGZvciBmaWxl
IGluICIke3NvdXJjZV9kaXJlY3Rvcnl9Ii9wby8qLm1vOyBkbwogICAgIGlmIHRlc3QgLWYgIiRm
aWxlIjsgdGhlbgo=
--f46d044518631eaa9c04b34142a8--

