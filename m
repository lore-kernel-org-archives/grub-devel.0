Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PPyqV-0003aT-Rx
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2010 09:48:47 -0500
Received: from [140.186.70.92] (port=59983 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PPyqT-0003ZH-0l
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:48:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PPyqR-0007e0-Ok
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:48:44 -0500
Received: from mail-ey0-f177.google.com ([209.85.215.177]:54843)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PPyqR-0007dp-KI
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:48:43 -0500
Received: by eyd9 with SMTP id 9so7210717eyd.36
	for <grub-devel@gnu.org>; Tue, 07 Dec 2010 06:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=4LzQDEnt/U/4LrO5kCbqieCSCqrNYg+elaZYgVBrG9g=;
	b=BVqsz3X17dM4sdRwOSOQDjDgWnPM0Odckwxnts0XAnv0N5Nr8DzLOPpPqW+hZLtF3/
	LuCG5IWuWVNx+/uA9zWhlISpt6kaZG57MTzanbxkSi69zTeAAg5jM6jkDx/J491EzN8U
	WwcWvR+yPcTQGOZU9jM6Xt0mT+gJexLoeAD50=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=j4Z8pER/CeR9+3fo+Jd1mqPFWcmtH4HBUzKn2/aUl+Puc2s4HD93imLyLOuP50xFnP
	hpOdgkSKT17MQ36C+oK3ftnAd69VX9GbMb/ukQWtrmmHBk43fK3nM8BV8ghoC95ohOBO
	mwdnH6Xc/svdz9iBtXSYliXbsULW2JcUKmCQA=
MIME-Version: 1.0
Received: by 10.223.83.8 with SMTP id d8mr7242352fal.94.1291733322356; Tue, 07
	Dec 2010 06:48:42 -0800 (PST)
Received: by 10.223.87.66 with HTTP; Tue, 7 Dec 2010 06:48:42 -0800 (PST)
In-Reply-To: <20101207144253.GK21862@riva.ucam.org>
References: <AANLkTincDFOfi1uhknchFrD_oOBncqLyGwk3BQqBN4r5@mail.gmail.com>
	<20101207144253.GK21862@riva.ucam.org>
Date: Tue, 7 Dec 2010 23:48:42 +0900
Message-ID: <AANLkTima12UJP6X3hjKOtQxYjAEXz5qHzGXNMTqds4OO@mail.gmail.com>
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf3054a5e3d2dc470496d31987
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Linux Uninstaller + GRUB on 1st track
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 07 Dec 2010 14:48:46 -0000

--20cf3054a5e3d2dc470496d31987
Content-Type: text/plain; charset=ISO-8859-1

2010/12/7 Colin Watson <cjwatson@ubuntu.com>

> On Tue, Dec 07, 2010 at 11:20:13PM +0900, yannubuntu@gmail.com wrote:
> >    - I observed that GRUB2 writes on the 50 first sectors of my disk, can
> it
> >    write between the 50th and 63th sectors ?
>
> That depends entirely on the size of the core image, which in turn
> depends on how many modules you (need to) build into it.  It's certainly
> possible for the core image size to exceed the 50-sector mark.
>

Thank you for your answer.
Does GRUB2 check the position of the 1st partition (number of sectors before
the 1st partition) in order to avoid writing on the 1st partition ?

~Yann

--20cf3054a5e3d2dc470496d31987
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2010/12/7 Colin Watson <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>&gt;</sp=
an><br><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex=
; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<div class=3D"im">On Tue, Dec 07, 2010 at 11:20:13PM +0900, <a href=3D"mail=
to:yannubuntu@gmail.com">yannubuntu@gmail.com</a> wrote:<br>
&gt; =A0 =A0- I observed that GRUB2 writes on the 50 first sectors of my di=
sk, can it<br>
&gt; =A0 =A0write between the 50th and 63th sectors ?<br>
<br>
</div>That depends entirely on the size of the core image, which in turn<br=
>
depends on how many modules you (need to) build into it. =A0It&#39;s certai=
nly<br>
possible for the core image size to exceed the 50-sector mark.<font color=
=3D"#888888"><br></font></blockquote><div><br>Thank you for your answer.<br=
>Does GRUB2 check the position of the 1st partition (number of sectors befo=
re the 1st partition) in order to avoid writing on the 1st partition ?<br>
<br>~Yann<br><br><br></div></div><br>

--20cf3054a5e3d2dc470496d31987--

