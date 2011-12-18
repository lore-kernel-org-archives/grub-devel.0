Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RcOCg-0006MA-V3
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2011 16:23:30 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RcOCe-0006KZ-HG
	for grub-devel@gnu.org; Sun, 18 Dec 2011 16:23:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RcOCd-0005Fq-JN
	for grub-devel@gnu.org; Sun, 18 Dec 2011 16:23:28 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:38980)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RcOCd-0005Fk-Ed
	for grub-devel@gnu.org; Sun, 18 Dec 2011 16:23:27 -0500
Received: by obcwo8 with SMTP id wo8so1645353obc.0
	for <grub-devel@gnu.org>; Sun, 18 Dec 2011 13:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=H3VJ/pBxXBPIkHRS12645xeUziRk4MmEG58lKI9+gZc=;
	b=QSkn40grSbT6mxVm2c0Kw0HXlk1W3MCIvUxQBQ2WomeAA7MI9VPq34JEQes+4jYIf4
	Vd1834wt6INuIxsCP1hnrEdSnsG0SjAMyzp/8ReniZPomgqKLHIj4eLJdwwqbaL44RXk
	Ib/EBEhgtDqMeqwLP8MkGuckJTAzP6n9yONn0=
Received: by 10.182.152.65 with SMTP id uw1mr8871706obb.10.1324243406158; Sun,
	18 Dec 2011 13:23:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.152.105 with HTTP; Sun, 18 Dec 2011 13:23:05 -0800 (PST)
In-Reply-To: <CAMPnHXxx5QcNTs8PS4p34onLNCoUxVyEEVG=JZH2yO4CRhSDqA@mail.gmail.com>
References: <CAMPnHXw0jMeXwaimMoDBZ+4En6r6WbjAOs=0+Lh=d1gVBuhCjA@mail.gmail.com>
	<CAMPnHXxDQjhfn9uJbVhgn-tarq3SsSCYbcyMnA_yTnD8ydTyWw@mail.gmail.com>
	<CAMPnHXzGKj_M7yYgtg_-G3_t_YgzGY2Kntu+kUDW-a-54jyeHg@mail.gmail.com>
	<CAMPnHXxx5QcNTs8PS4p34onLNCoUxVyEEVG=JZH2yO4CRhSDqA@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Mon, 19 Dec 2011 02:53:05 +0530
Message-ID: <CAMPnHXxZShvZ1RM1ncyy1Br1RfLf5s-vfSPD_3f5FL=NOvWOZA@mail.gmail.com>
Subject: Re: grub-mkstandalone fixes
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=f46d0444ef03d1fa8604b46471f8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sun, 18 Dec 2011 21:23:29 -0000

--f46d0444ef03d1fa8604b46471f8
Content-Type: multipart/alternative; boundary=f46d0444ef03d1fa8304b46471f6

--f46d0444ef03d1fa8304b46471f6
Content-Type: text/plain; charset=UTF-8

>
>  On Sun, Dec 4, 2011 at 15:12, Keshav P R <the.ridikulus.rat@gmail.com>wrote:
>>>
>>>> Hi,
>>>>     It seems like grub-mkstandalone was copied directly from
>>>> grub-mkrescue without checking the options. Also there is no way to specify
>>>> a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The attached
>>>> patch fixes all of this. Please apply it.
>>>>
>>>> Regards.
>>>>
>>>> Keshav
>>>>
>>>
Updated patch with --config option removed and with a ChangeLog entry (now
contains only trivial/typo fixes) attached.

Regards.

Keshav

--f46d0444ef03d1fa8304b46471f6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div><div>
<div><div><div class=3D"gmail_quote"><div class=3D"im">On Sun, Dec 4, 2011 =
at 15:12, Keshav P R <span dir=3D"ltr">&lt;<a href=3D"mailto:the.ridikulus.=
rat@gmail.com" target=3D"_blank">the.ridikulus.rat@gmail.com</a>&gt;</span>=
 wrote:<br>


</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
Hi,<br>=C2=A0=C2=A0=C2=A0 It seems like grub-mkstandalone was copied direct=
ly from grub-mkrescue without checking the options. Also there is no way to=
 specify a grub.cfg to be copied as (memdisk)/boot/grub/grub.cfg . The atta=
ched patch fixes all of this. Please apply it.<br>





<br>Regards.<span><font color=3D"#888888"><br><br>Keshav<br></font></span><=
/blockquote></div></div></div></div></div></blockquote></div></blockquote><=
/div></blockquote><div>=C2=A0<br>Updated patch with --config option removed=
 and with a ChangeLog entry (now contains only trivial/typo fixes) attached=
.<br>

</div><div><br>Regards.<br><br>Keshav <br></div></div>

--f46d0444ef03d1fa8304b46471f6--
--f46d0444ef03d1fa8604b46471f8
Content-Type: text/x-patch; charset=US-ASCII; name="grub-mkstandalone-typo-fixes.patch"
Content-Disposition: attachment; 
	filename="grub-mkstandalone-typo-fixes.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gwckbfwp1

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA0YWFjYzc0Li43OWVmYTQy
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsNyBAQAor
MjAxMS0xMi0xOSAgS2VzaGF2IFAgUiAgPHRoZS5yaWRpa3VsdXMucmF0QGdtYWlsLmNvbT4KKwor
CSogdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbjogRml4IG1pbm9yIHR5cG8gZXJyb3JzLgorCiAy
MDExLTEyLTE2ICBWbGFkaW1pciBTZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5jb20+CiAKIAkq
IGdydWItY29yZS9jb21tYW5kcy9pMzg2L3BjL2RyaXZlbWFwLmMgKGludDEzc2xvdCk6IFJlcGxh
Y2UKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3N0YW5kYWxvbmUuaW4gYi91dGlsL2dydWItbWtz
dGFuZGFsb25lLmluCmluZGV4IGUxNDBlY2MuLmIwZGJmOWIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1
Yi1ta3N0YW5kYWxvbmUuaW4KKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5pbgpAQCAtMzEs
NyArMzEsNyBAQCBwa2dsaWJfREFUQT0ibW9kZGVwLmxzdCBjb21tYW5kLmxzdCBmcy5sc3QgcGFy
dG1hcC5sc3QgcGFydHRvb2wubHN0IGhhbmRsZXIubHN0CiAKIHNlbGY9YGJhc2VuYW1lICQwYAog
Ci1zb3VyY2VfZGlycmVjdG9yeT0KK3NvdXJjZV9kaXJlY3Rvcnk9CiBjb21wcmVzc2lvbj1hdXRv
CiBmb3JtYXQ9CiBncnViX21raW1hZ2U9JHtiaW5kaXJ9L2BlY2hvIGdydWItbWtpbWFnZSB8IHNl
ZCAke3RyYW5zZm9ybX1gCkBAIC04Niw3ICs4Niw3IEBAIGRvCiAJZXhpdCAwIDs7CiAKICAgICAt
LW1vZHVsZXMpCi0gICAgICAgIG1vZHVsZXM9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0
IDs7CisJbW9kdWxlcz1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKICAgICAtLW1v
ZHVsZXM9KikKIAltb2R1bGVzPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAncy8tLW1vZHVsZXM9Ly8n
YCA7OwogCkBAIC05Niw5ICs5Niw5IEBAIGRvCiAJb3V0cHV0X2ltYWdlPWBlY2hvICIkb3B0aW9u
IiB8IHNlZCAncy8tLW91dHB1dD0vLydgIDs7CiAKICAgICAtLWRpcmVjdG9yeSB8IC1kKQotICAg
ICAgICBzb3VyY2VfZGlyZWN0b3J5PWBhcmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7Owor
CXNvdXJjZV9kaXJlY3Rvcnk9YGFyZ3VtZW50ICRvcHRpb24gIiRAImA7IHNoaWZ0IDs7CiAgICAg
LS1kaXJlY3Rvcnk9KikKLQlzb3VyY2VfZGlyZWN0b3J5PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAn
cy8tLXJvbS1kaXJlY3Rvcnk9Ly8nYCA7OworCXNvdXJjZV9kaXJlY3Rvcnk9YGVjaG8gIiRvcHRp
b24iIHwgc2VkICdzLy0tZGlyZWN0b3J5PS8vJ2AgOzsKIAogICAgIC0tZ3J1Yi1ta2ltYWdlKQog
CWdydWJfbWtpbWFnZT1gYXJndW1lbnQgJG9wdGlvbiAiJEAiYDsgc2hpZnQgOzsKQEAgLTEwOCwx
MiArMTA4LDEyIEBAIGRvCiAgICAgLS1jb21wcmVzc2lvbiB8IC1DKQogCWNvbXByZXNzaW9uPWBh
cmd1bWVudCAkb3B0aW9uICIkQCJgOyBzaGlmdCA7OwogICAgIC0tY29tcHJlc3Npb249KikKLSAg
ICAgICAgY29tcHJlc3Npb249YGVjaG8gIiR7b3B0aW9ufS8iIHwgc2VkICdzLy0teG9ycmlzbz0v
LydgIDs7CisJY29tcHJlc3Npb249YGVjaG8gIiR7b3B0aW9ufSIgfCBzZWQgJ3MvLS1jb21wcmVz
c2lvbj0vLydgIDs7CiAKICAgICAtLWZvcm1hdCB8IC1PKQogCWZvcm1hdD1gYXJndW1lbnQgJG9w
dGlvbiAiJEAiYDsgc2hpZnQgOzsKICAgICAtLWZvcm1hdD0qKQotICAgICAgICBmb3JtYXQ9YGVj
aG8gIiR7b3B0aW9ufS8iIHwgc2VkICdzLy0teG9ycmlzbz0vLydgIDs7CisJZm9ybWF0PWBlY2hv
ICIke29wdGlvbn0iIHwgc2VkICdzLy0tZm9ybWF0PS8vJ2AgOzsKIAogICAgICopCiAJc291cmNl
PSIke3NvdXJjZX0gJHtvcHRpb259ICRAIjsgYnJlYWsgOzsKQEAgLTE2Miw2ICsxNjIsNyBAQCBm
b3IgZmlsZSBpbiAiJHtzb3VyY2VfZGlyZWN0b3J5fS8iKi5tb2QgIiR7c291cmNlX2RpcmVjdG9y
eX0vImVmaWVtdTMyLm8gIiR7c291cgogICAgICAgICBjcCAtZiAiJGZpbGUiICIke21lbWRpc2tf
ZGlyfSIvYm9vdC9ncnViLwogICAgIGZpCiBkb25lCisKIGZvciBmaWxlIGluICR7cGtnbGliX0RB
VEF9OyBkbwogICAgIGlmIHRlc3QgLWYgIiR7c291cmNlX2RpcmVjdG9yeX0vJHtmaWxlfSI7IHRo
ZW4KICAgICAgICAgY3AgLWYgIiR7c291cmNlX2RpcmVjdG9yeX0vJHtmaWxlfSIgIiR7bWVtZGlz
a19kaXJ9Ii9ib290L2dydWIvCg==
--f46d0444ef03d1fa8604b46471f8--

