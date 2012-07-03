Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sm9Z5-0000zf-HH
	for mharc-grub-devel@gnu.org; Tue, 03 Jul 2012 16:19:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1Sm9Yz-0000ya-A2
	for grub-devel@gnu.org; Tue, 03 Jul 2012 16:19:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1Sm9Yu-0001SK-Hg
	for grub-devel@gnu.org; Tue, 03 Jul 2012 16:19:08 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:41453)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1Sm9Yu-0001KC-7y
	for grub-devel@gnu.org; Tue, 03 Jul 2012 16:19:04 -0400
Received: by pbbrp2 with SMTP id rp2so10951727pbb.0
	for <grub-devel@gnu.org>; Tue, 03 Jul 2012 13:19:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=WdhS05IxjX2mZGidF+KKLEy10eIvvMIAx//6RvWwaUg=;
	b=BOK89VMYzcqFLsuf7L5Z3fTe7bNl8BBkNdnMf2PKKYIrmAEdx/xMzHDG4bFjQKOVq0
	dlqdKaeMdGj4pfFlmUzjttFlZUj8Z1ZmIfyz0K79cyBtDhzLX24bgOGmLuaNJ7+DWIal
	8wEDu9UlWWd6I7ETT/wthNknkMbVMQmKd6H9KrJu7WWCXaGb0KQ98Wj9x2pOYy5Q6uGQ
	C72XONmRooxhTq8ZS7e07vBb01uymEzAbRLVsli0VZYUj4I/w3kKogCKZHmnOqFBZ55U
	nwYwIQShzWwVOxSCDimiYHv8Ds4qGaebe0P0VznporqxaCdPsykRzFHPLheHGT8FfUQD
	1h5A==
Received: by 10.68.225.170 with SMTP id rl10mr10420311pbc.13.1341346740703;
	Tue, 03 Jul 2012 13:19:00 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.143.66.18 with HTTP; Tue, 3 Jul 2012 13:18:39 -0700 (PDT)
From: John Page <brmj.page@gmail.com>
Date: Tue, 3 Jul 2012 22:18:39 +0200
Message-ID: <CAFSmZZV0hcOM=etWfhCt_vTxpePx83Mcqj9298eUFthgLEQAyw@mail.gmail.com>
Subject: Re: Question regarding numbering conventions
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b2edf3b00105904c3f2a0a1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Tue, 03 Jul 2012 20:19:13 -0000

--047d7b2edf3b00105904c3f2a0a1
Content-Type: text/plain; charset=ISO-8859-1

Wouldn't it be a good idea for your script to make a sub-menu if there are
more than two or three isos?
I don't much like clutter either.


> Date: Mon, 2 Jul 2012 12:49:44 -0500
> From: Cipherboy <bookworm.as@gmail.com>
> To: "grub-devel@gnu.org" <grub-devel@gnu.org>
> Subject: Question regarding numbering conventions
> Message-ID: <CAA05369-19F3-4DE8-8834-7DB5849D2F76@gmail.com>
> Content-Type: text/plain; charset="us-ascii"
>
> A question to the community of developers,
>
> What is the numbering conventions for scripts set to run with update-grub2
> in /etc/grub.d? Specifically, I created a script to detect isos and add
> them to the grub menu to select on boot which I want to commit back to the
> community. In the README, it says that 20_* is reserved for 3rd party
> scrips, memtest86+ being an example. Would this be the best place to put
> it, even though people could potentially have a dozens of live images,
> bumping other operating systems (Windows comes to mind) further down the
> list?
>
>
> Thank you,
> Alex Scheel
> -------------- next part --------------
> An HTML attachment was scrubbed...
> URL: <
> http://lists.gnu.org/archive/html/grub-devel/attachments/20120702/b09da90c/attachment.html
> >
>
> ------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> End of Grub-devel Digest, Vol 101, Issue 2
> ******************************************
>

--047d7b2edf3b00105904c3f2a0a1
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><div>Wouldn&#39;t it be a good idea for your scr=
ipt to make a sub-menu if there are more than two or three isos?</div><div>=
I don&#39;t much like clutter either.</div><div>=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">


Date: Mon, 2 Jul 2012 12:49:44 -0500<br>
From: Cipherboy &lt;<a href=3D"mailto:bookworm.as@gmail.com">bookworm.as@gm=
ail.com</a>&gt;<br>
To: &quot;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&quot=
; &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;<br>
Subject: Question regarding numbering conventions<br>
Message-ID: &lt;<a href=3D"mailto:CAA05369-19F3-4DE8-8834-7DB5849D2F76@gmai=
l.com">CAA05369-19F3-4DE8-8834-7DB5849D2F76@gmail.com</a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;us-ascii&quot;<br>
<br>
A question to the community of developers,<br>
<br>
What is the numbering conventions for scripts set to run with update-grub2 =
in /etc/grub.d? Specifically, I created a script to detect isos and add the=
m to the grub menu to select on boot which I want to commit back to the com=
munity. In the README, it says that 20_* is reserved for 3rd party scrips, =
memtest86+ being an example. Would this be the best place to put it, even t=
hough people could potentially have a dozens of live images, bumping other =
operating systems (Windows comes to mind) further down the list?<br>


<br>
<br>
Thank you,<br>
Alex Scheel<br>
-------------- next part --------------<br>
An HTML attachment was scrubbed...<br>
URL: &lt;<a href=3D"http://lists.gnu.org/archive/html/grub-devel/attachment=
s/20120702/b09da90c/attachment.html" target=3D"_blank">http://lists.gnu.org=
/archive/html/grub-devel/attachments/20120702/b09da90c/attachment.html</a>&=
gt;<br>


<br>
------------------------------<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
End of Grub-devel Digest, Vol 101, Issue 2<br>
******************************************<br>
</blockquote></div><br>

--047d7b2edf3b00105904c3f2a0a1--

