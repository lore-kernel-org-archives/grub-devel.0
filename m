Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mci8l-00045P-Kp
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 11:59:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mci8j-00043g-Re
	for grub-devel@gnu.org; Sun, 16 Aug 2009 11:59:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mci8f-0003yd-Fa
	for grub-devel@gnu.org; Sun, 16 Aug 2009 11:59:25 -0400
Received: from [199.232.76.173] (port=52515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mci8e-0003yO-W6
	for grub-devel@gnu.org; Sun, 16 Aug 2009 11:59:21 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:33976)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mci8e-0008JQ-BM
	for grub-devel@gnu.org; Sun, 16 Aug 2009 11:59:20 -0400
Received: by bwz18 with SMTP id 18so1837892bwz.31
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 08:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=N9Q4LfB+J033Y7pYpmQSJRsDI02VxLTw8DtbeJDRP6w=;
	b=Bprr+OlHzExaTSI/HskOmS7zABe0hGPWq6qUHdq5JZ8TMUOft4+70xHh/DbFd61v+4
	Mx7mJfQzHhe3PsFHAZmhlbNuireH6Nem0XImQRHS0tHYu+bQT3ilOtejl6rLwyD1bezp
	K7Pus46bkcQiZFTVIDcAHuEoLpa+Onlu5riqI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DnSglMN0U4OHi1RO5E/0qRzelJOWwi4FmQIhyinocRDfY6cAG3yrQw1KP2NeR4srry
	Fju1ixLZ7VdsDm4VcNpNJ9d3i0C7TBrPHj/qaVYLShlpq0AgSo5S5+KTXQffIl2IH+kc
	knAgQbnnoBzZHnzODRBBVKHTm1YV59SCQHdJA=
MIME-Version: 1.0
Received: by 10.204.9.1 with SMTP id j1mr2087876bkj.185.1250438358561; Sun, 16 
	Aug 2009 08:59:18 -0700 (PDT)
In-Reply-To: <a5d587fb0908141544j5a8a81bdxb62cad9cd733f244@mail.gmail.com>
References: <a5d587fb0908140704i2674ccf4r3422f5c0ba9aaf24@mail.gmail.com>
	<d7ead6de0908140745m2dfc27cfn1615043e4eddbdb8@mail.gmail.com>
	<a5d587fb0908141544j5a8a81bdxb62cad9cd733f244@mail.gmail.com>
Date: Sun, 16 Aug 2009 17:59:18 +0200
Message-ID: <d7ead6de0908160859v51f53ee1w90a79b8a3a04c0ec@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minor framebuffer cleanup patches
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
X-List-Received-Date: Sun, 16 Aug 2009 15:59:26 -0000

On Sat, Aug 15, 2009 at 12:44 AM, Michal Suchanek<hramrach@centrum.cz> wrot=
e:
> 2009/8/14 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> On Fri, Aug 14, 2009 at 4:04 PM, Michal Suchanek<hramrach@centrum.cz> wr=
ote:
>>> Hello
>>>
>>> I am sending the rest of framebuffer patches that were not included in
>>> the split by Vladimir.
>>>
>>> remove-dup-function.patch
>>>
>>> * video_fb.c: remove grub_video_fb_get_video_ptr which is duplicated in=
 fbutil.c
>>> * fbutil.c: copy the note from fbfill.c
>> I think the comment should go to video_fb.h to instruct future video
>> driver writers.
>> Could you create entries in the same format as Changelog
>
> * video/fb/video_fb.c (grub_video_fb_get_video_ptr): remove function
> (duplicated in fbutil.c)
> * video/fb/fbutil.c: copy the note from fbfill.c
>
> Attaching additional patch that moves the note about memory
> architecture in video_fb.h
>
> * video_fb.h: move the note about memory architecture from fb*.c here
>
>>>
>>> rename-var.patch
>>>
>>> vbe.c: grub_video_vbe_setup rename local variable
>>> =A0- this should make the distinction between grub_vbe_mode_info_block
>>> and grub_video_mode_info clearer in this function
>>>
>> Perhaps best_mode_info should be renamed too, for consistency.
>> Other than this I'm ok with both patches.
>
> I meant this only as a reminder that the mode_info that is used all
> the time really refers to a vbe mode (as opposed to framebuffer mode)
> bu it is certainly possible to rename
>
> Attaching an alternate patch that renames all the vbe mode related locals=
.
>
>
> =A0 =A0* video/i386/pc/vbe.c: rename local variables to make clearer
> =A0 =A0 =A0distinction between vbe modes and framebuffer modes
>
>
> While making this patch I noticed that
>
> - grub_vbe_set_video_mode sets the mode in framebuffer.active_mode
> and grub_video_vbe_setup in vbe_mode_in_use. Either this is redundant
> or any call to grub_vbe_set_video_mode without going through
> grub_video_vbe_setup makes the mode_in_use value obsolete - invalid.
>
> - grub_vbe_set_video_mode changes active_mode_info before setting the
> mode (and before checking it can be used)
>
> - grub_vbe_setup calls grub_video_set_video_mode with pointer to
> active_mode_info as argument which causes call to memcpy with this
> pointer as both src and dest
>
> This is resolved with additional patch:
>
> * video/i386/pc/vbe.c: remove vbe_mode_in_use (duplicated in
> framebuffer.active_vbe_mode)
> * video/i386/pc/vbe.c (grub_vbe_set_video_mode): save active mode info
> only after setting the mode
I comitted three patches to branches michal[123] on my git. If
maintainer confirms it's ok for inclusion (legal reasons) I'll commit
to mainstream. You can see on my git how Changelog entries for you
changes should look like
Patch move-memarch-comment.patch is garbled


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


