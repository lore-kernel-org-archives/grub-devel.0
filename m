Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rauq4-0003Em-AK
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2011 14:50:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57758)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rauq1-0003B9-AT
	for grub-devel@gnu.org; Wed, 14 Dec 2011 14:50:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rauq0-0007TX-Fo
	for grub-devel@gnu.org; Wed, 14 Dec 2011 14:50:01 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:53562)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rauq0-0007TG-CH
	for grub-devel@gnu.org; Wed, 14 Dec 2011 14:50:00 -0500
Received: by ggni2 with SMTP id i2so1327917ggn.0
	for <grub-devel@gnu.org>; Wed, 14 Dec 2011 11:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=Uu4oebkha1Xm3pDH2suFT/SDcZUbsI7S0nOp5Z96/Dc=;
	b=UyckMXfEfqeblOYC//asoQYb5m4jBBuTrngWldpfNPky+KVG+aQxDx3iaAmRDQ7L6i
	gEYpX4m3jlhxRH+L9i7a9XXnco6E00z7eFF9f8fxS7yT6Rbx6hvERQQmttszZjSzLgWf
	inm13Xqw07M4vEkiwGHxybF9XcR3MVMqKgCj8=
Received: by 10.182.227.7 with SMTP id rw7mr6959717obc.70.1323892199400; Wed,
	14 Dec 2011 11:49:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.152.105 with HTTP; Wed, 14 Dec 2011 11:49:37 -0800 (PST)
In-Reply-To: <CAMPnHXzGKj_M7yYgtg_-G3_t_YgzGY2Kntu+kUDW-a-54jyeHg@mail.gmail.com>
References: <CAMPnHXw0jMeXwaimMoDBZ+4En6r6WbjAOs=0+Lh=d1gVBuhCjA@mail.gmail.com>
	<CAMPnHXxDQjhfn9uJbVhgn-tarq3SsSCYbcyMnA_yTnD8ydTyWw@mail.gmail.com>
	<CAMPnHXzGKj_M7yYgtg_-G3_t_YgzGY2Kntu+kUDW-a-54jyeHg@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Thu, 15 Dec 2011 01:19:37 +0530
Message-ID: <CAMPnHXxx5QcNTs8PS4p34onLNCoUxVyEEVG=JZH2yO4CRhSDqA@mail.gmail.com>
Subject: Re: grub-mkstandalone fixes
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=f46d044472bb44263204b412ac13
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
X-List-Received-Date: Wed, 14 Dec 2011 19:50:02 -0000

--f46d044472bb44263204b412ac13
Content-Type: multipart/alternative; boundary=f46d044472bb44262c04b412ac11

--f46d044472bb44262c04b412ac11
Content-Type: text/plain; charset=UTF-8

>
>  On Sun, Dec 4, 2011 at 15:12, Keshav P R <the.ridikulus.rat@gmail.com>wrote:
>>
>>> Hi,
>>>     It seems like grub-mkstandalone was copied directly from
>>> grub-mkrescue without checking the options. Also there is no way to specify
>>> a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The attached
>>> patch fixes all of this. Please apply it.
>>>
>>> Regards.
>>>
>>> Keshav
>>>
>>
>> Patch with --config option removed (now contains only trivial/typo fixes)
>> attached.
>>
>
- Keshav

--f46d044472bb44262c04b412ac11
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">

<div><div class=3D"h5">
<div><div><div class=3D"gmail_quote">On Sun, Dec 4, 2011 at 15:12, Keshav P=
 R <span dir=3D"ltr">&lt;<a href=3D"mailto:the.ridikulus.rat@gmail.com" tar=
get=3D"_blank">the.ridikulus.rat@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi,<br>=C2=A0=C2=A0=C2=A0 It seems like grub-mkstandalone was copied direct=
ly from grub-mkrescue without checking the options. Also there is no way to=
 specify a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The atta=
ched patch fixes all of this. Please apply it.<br>




<br>Regards.<span><font color=3D"#888888"><br><br>Keshav<br>
</font></span></blockquote></div><br></div></div></div></div>Patch with --c=
onfig option removed (now contains only trivial/typo fixes) attached.<br></=
blockquote></div></blockquote><div><br>- Keshav <br></div><br></div><br>


--f46d044472bb44262c04b412ac11--
--f46d044472bb44263204b412ac13
Content-Type: application/octet-stream; 
	name="grub-mkstandalone-trivial-fixes.patch"
Content-Disposition: attachment; 
	filename="grub-mkstandalone-trivial-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gw6r6v121

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuaW4gYi91dGlsL2dydWItbWtzdGFu
ZGFsb25lLmluCmluZGV4IGUxNDBlY2MuLmIwZGJmOWIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1t
a3N0YW5kYWxvbmUuaW4KKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbgpAQCAtMzEsNyAr
MzEsNyBAQCBwa2dsaWJfREFUQT0ibW9kZGVwLmxzdCBjb21tYW5kLmxzdCBmcy5sc3QgcGFydG1h
cC5sc3QgcGFydHRvb2wubHN0IGhhbmRsZXIubHN0CiAKIHNlbGY9YGJhc2VuYW1lICQwYAogCi1z
b3VyY2VfZGlycmVjdG9yeT0KK3NvdXJjZV9kaXJlY3Rvcnk9CiBjb21wcmVzc2lvbj1hdXRvCiBm
b3JtYXQ9CiBncnViX21raW1hZ2U9JHtiaW5kaXJ9L2BlY2hvIGdydWItbWtpbWFnZSB8IHNlZCAk
e3RyYW5zZm9ybX1gCkBAIC04Niw3ICs4Niw3IEBAIGRvCiAJZXhpdCAwIDs7CiAKICAgICAtLW1v
ZHVsZXMpCi0gICAgICAgIG1vZHVsZXM9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7
CisJbW9kdWxlcz1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKICAgICAtLW1vZHVs
ZXM9KikKIAltb2R1bGVzPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLW1vZHVsZXM9Ly8nYCA7
OwogCkBAIC05Niw5ICs5Niw5IEBAIGRvCiAJb3V0cHV0X2ltYWdlPWBlY2hvICIkb3B0aW9uIiB8
IHNlZCAncy8tLW91dHB1dD0vLydgIDs7CiAKICAgICAtLWRpcmVjdG9yeSB8IC1kKQotICAgICAg
ICBzb3VyY2VfZGlyZWN0b3J5PWBhcmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OworCXNv
dXJjZV9kaXJlY3Rvcnk9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7CiAgICAgLS1k
aXJlY3Rvcnk9KikKLQlzb3VyY2VfZGlyZWN0b3J5PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8t
LXJvbS1kaXJlY3Rvcnk9Ly8nYCA7OworCXNvdXJjZV9kaXJlY3Rvcnk9YGVjaG8gIiRvcHRpb24i
IHwgc2VkICdzLy0tZGlyZWN0b3J5PS8vJ2AgOzsKIAogICAgIC0tZ3J1Yi1ta2ltYWdlKQogCWdy
dWJfbWtpbWFnZT1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKQEAgLTEwOCwxMiAr
MTA4LDEyIEBAIGRvCiAgICAgLS1jb21wcmVzc2lvbiB8IC1DKQogCWNvbXByZXNzaW9uPWBhcmd1
bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OwogICAgIC0tY29tcHJlc3Npb249KikKLSAgICAg
ICAgY29tcHJlc3Npb249YGVjaG8gIiR7b3B0aW9ufS8iIHwgc2VkICdzLy0teG9ycmlzbz0vLydg
IDs7CisJY29tcHJlc3Npb249YGVjaG8gIiR7b3B0aW9ufSIgfCBzZWQgJ3MvLS1jb21wcmVzc2lv
bj0vLydgIDs7CiAKICAgICAtLWZvcm1hdCB8IC1PKQogCWZvcm1hdD1gYXJndW1lbnQgJG9wdGlv
biAiJEAiYDsgc2hpZnQgOzsKICAgICAtLWZvcm1hdD0qKQotICAgICAgICBmb3JtYXQ9YGVjaG8g
IiR7b3B0aW9ufS8iIHwgc2VkICdzLy0teG9ycmlzbz0vLydgIDs7CisJZm9ybWF0PWBlY2hvICIk
e29wdGlvbn0iIHwgc2VkICdzLy0tZm9ybWF0PS8vJ2AgOzsKIAogICAgICopCiAJc291cmNlPSIk
e3NvdXJjZX0gJHtvcHRpb259ICRAIjsgYnJlYWsgOzsKQEAgLTE2Miw2ICsxNjIsNyBAQCBmb3Ig
ZmlsZSBpbiAiJHtzb3VyY2VfZGlyZWN0b3J5fS8iKi5tb2QgIiR7c291cmNlX2RpcmVjdG9yeX0v
ImVmaWVtdTMyLm8gIiR7c291cgogICAgICAgICBjcCAtZiAiJGZpbGUiICIke21lbWRpc2tfZGly
fSIvYm9vdC9ncnViLwogICAgIGZpCiBkb25lCisKIGZvciBmaWxlIGluICR7cGtnbGliX0RBVEF9
OyBkbwogICAgIGlmIHRlc3QgLWYgIiR7c291cmNlX2RpcmVjdG9yeX0vJHtmaWxlfSI7IHRoZW4K
ICAgICAgICAgY3AgLWYgIiR7c291cmNlX2RpcmVjdG9yeX0vJHtmaWxlfSIgIiR7bWVtZGlza19k
aXJ9Ii9ib290L2dydWIvCg==
--f46d044472bb44263204b412ac13--

