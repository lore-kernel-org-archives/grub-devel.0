Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lxgsg-0006y0-Mh
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lxgse-0006xc-3u
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxgsY-0006xQ-J9
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:14 -0400
Received: from [199.232.76.173] (port=50837 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxgsY-0006xN-Ft
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:10 -0400
Received: from mx20.gnu.org ([199.232.41.8]:62534)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1LxgsX-00015V-V5
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:10 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LxgsW-0007F6-VB
	for grub-devel@gnu.org; Sat, 25 Apr 2009 08:21:09 -0400
Received: by ewy6 with SMTP id 6so1383563ewy.42
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 05:21:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=p2DIljKcB4qe5ndpsNfVBQG7HZOcLDED7WcK86lqZnc=;
	b=fMnTtJAnBLVDqWbYPKruj/YFDk1m0XptjoXT5uvH+vVyZ0Ln0VYzfvcUQQVLUBCVqB
	ErSeHINMhv8brUw5Z/ITB4tqW7nzM9oelQg6eIN6/FXXTyKG72p2uitfvkkjVpnQqN/h
	5qSV71hMt5e545p8AOyF4rxgmGWaSQ5shDCpY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=pugHzhx4imZ5UQa/95k1qA86T5xFBqjgySAZcNehhcciBFzZAF/lrtLaVrhGYGepbf
	Uk61QWxR84OOCbzxV5zsUtxtP0NO0CDlnCkQeOe34cS5AVkarYUHEPHGajACzEQj+B0r
	ps3ddOqapNZOyEoXGyJvk0JxcItUHj9DTSjNk=
MIME-Version: 1.0
Received: by 10.210.78.16 with SMTP id a16mr3485657ebb.74.1240662066851; Sat, 
	25 Apr 2009 05:21:06 -0700 (PDT)
In-Reply-To: <49E8640B.50407@gmail.com>
References: <49AEEF72.5050000@gmail.com> <49D9D0E6.5090706@gmail.com>
	<1239033183.8986.30.camel@mj> <49DA263E.7060803@gmail.com>
	<1239034857.8986.36.camel@mj> <49DA2CEF.3050404@gmail.com>
	<1239035609.8986.42.camel@mj> <49DC6FCC.2020909@gmail.com>
	<1239222271.2948.22.camel@mj> <49E8640B.50407@gmail.com>
Date: Sat, 25 Apr 2009 14:21:06 +0200
Message-ID: <d7ead6de0904250521k5f7c394bi232deb08b86712ee@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1eb70c7f1f2046860257b
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] parttool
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
X-List-Received-Date: Sat, 25 Apr 2009 12:21:16 -0000

--000e0cd1eb70c7f1f2046860257b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

committed

On Fri, Apr 17, 2009 at 1:12 PM, phcoder <phcoder@gmail.com> wrote:

> Thank you for the testing
>
>> Please remove one space after "list".
>>
> done
>
>>
>> I've tested the command quickly.  A few notes.
>>
>> We need a command to list the partition table, as "ls" doesn't show the
>> partition types.
>>
> The easiest way is to add an info string to partmap structure. This,
> however pollutes the partmap modules. The question is whether this info is
> useful enough to put it in partmap modules. I think no. I will code an
> additional command for this
>
>>
>> It would be nice to have some feedback, e.g.
>> parttool (hd0,1) hidden+
>> Setting partition type to 0x92
>>
>> "hidden" should work like "hidden+".
>>
> Done
>
>> The "hidden" attribute doesn't apply to all partition types.  There is
>> no such thing as a hidden Linux swap partition.
>>
>>  I know, however I don't have an exhaustive list when this feature is
> useful, so I let the user to always use this feature and rely on his/her
> good sense
>
>> "parttool PARTITION" should work like "parttool PARTITION help" or maybe
>> it should give information about the partition.
>>
>>  Done
>
>> Modules for the partition (like "pcpart") should be loaded automatically
>> for any commands including "help".  If that module is missing and cannot
>> be loaded, all commands should report is, not just "help".
>>
>>  Done
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>

--000e0cd1eb70c7f1f2046860257b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

committed<br><br><div class=3D"gmail_quote">On Fri, Apr 17, 2009 at 1:12 PM=
, phcoder <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcode=
r@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; =
padding-left: 1ex;">
Thank you for the testing<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Please remove one space after &quot;list&quot;.<br>
</blockquote></div>
done<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
I&#39;ve tested the command quickly. =A0A few notes.<br>
<br>
We need a command to list the partition table, as &quot;ls&quot; doesn&#39;=
t show the<br>
partition types.<br>
</blockquote></div>
The easiest way is to add an info string to partmap structure. This, howeve=
r pollutes the partmap modules. The question is whether this info is useful=
 enough to put it in partmap modules. I think no. I will code an additional=
 command for this<div class=3D"im">
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
It would be nice to have some feedback, e.g.<br>
parttool (hd0,1) hidden+<br>
Setting partition type to 0x92<br>
<br>
&quot;hidden&quot; should work like &quot;hidden+&quot;.<br>
</blockquote></div>
Done<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
The &quot;hidden&quot; attribute doesn&#39;t apply to all partition types. =
=A0There is<br>
no such thing as a hidden Linux swap partition.<br>
<br>
</blockquote></div>
I know, however I don&#39;t have an exhaustive list when this feature is us=
eful, so I let the user to always use this feature and rely on his/her good=
 sense<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
&quot;parttool PARTITION&quot; should work like &quot;parttool PARTITION he=
lp&quot; or maybe<br>
it should give information about the partition.<br>
<br>
</blockquote></div>
Done<div class=3D"im"><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Modules for the partition (like &quot;pcpart&quot;) should be loaded automa=
tically<br>
for any commands including &quot;help&quot;. =A0If that module is missing a=
nd cannot<br>
be loaded, all commands should report is, not just &quot;help&quot;.<br>
<br>
</blockquote></div>
Done<br><font color=3D"#888888">
<br>
-- <br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br>

--000e0cd1eb70c7f1f2046860257b--


