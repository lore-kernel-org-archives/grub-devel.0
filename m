Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKSDu-0001QT-JM
	for mharc-grub-devel@gnu.org; Mon, 22 Nov 2010 03:58:06 -0500
Received: from [140.186.70.92] (port=48672 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKSDq-0001Oo-FY
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:58:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PKSDp-0002mu-9I
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:58:02 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37362)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PKSDp-0002me-3u
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:58:01 -0500
Received: by wyf23 with SMTP id 23so7079657wyf.0
	for <grub-devel@gnu.org>; Mon, 22 Nov 2010 00:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:cc:content-type;
	bh=0gUpqZhe1NSAaFxAifEBetK+XU+tN9bkYkEB5GgLGrA=;
	b=fRf+gfH8Tu0eYq66aMkRmAjgrhqSRvofWoLtAayuAFgDAbBMvxeI5mY6ZzWZa+xPXZ
	L2Bd2vycH0+Z0WVDEIV8GxUZdaY0oSK+ZHGAq+kwzY9ZHY9sbFkKA6l76eveYQkfmCvR
	REnHBZbVu4gEB336aN5sQf0WJXq0miuHG8Igk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=qbv6ELdRoABSa/MbZB6gFXeO6ZeVgpjb9LKVG8ejwEoZo+/DKYwg5Fvnz+k9KI3rwv
	HYeVTqfIvBF5SmKr/vEkRKkgIQYeeUqL/1L6uGygyqJAYEYjHUcKHedRCWufm4W05TuR
	7vr0FmpU/LOrF6wKQzPzzoRSX5MJh0HdGeBOE=
Received: by 10.216.30.65 with SMTP id j43mr4802129wea.20.1290416278868; Mon,
	22 Nov 2010 00:57:58 -0800 (PST)
MIME-Version: 1.0
Received: by 10.216.178.78 with HTTP; Mon, 22 Nov 2010 00:57:38 -0800 (PST)
In-Reply-To: <20101122083212.GW21862@riva.ucam.org>
References: <AANLkTikzTkZ+dAEq4xNoe1aOB_qiS-L7VVB-btdrcTwQ@mail.gmail.com>
	<20101122083212.GW21862@riva.ucam.org>
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Mon, 22 Nov 2010 14:27:38 +0530
Message-ID: <AANLkTi=1OZ1cnBMUy_HsWbpXkcuDscm_P2761T89ypc1@mail.gmail.com>
To: cjwatson@ubuntu.com
Content-Type: multipart/alternative; boundary=0016e6db2bc6ea11820495a0736a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: Regarding "strstr in bsd is not defined" compilation error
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
X-List-Received-Date: Mon, 22 Nov 2010 08:58:03 -0000

--0016e6db2bc6ea11820495a0736a
Content-Type: text/plain; charset=UTF-8

Thanks a lot Colin.
Its cleared!

Thanks,
Gnana



On Mon, Nov 22, 2010 at 2:02 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Mon, Nov 22, 2010 at 01:16:09PM +0530, Gnanasekar Loganathan wrote:
> >    I'm newly joined in this group.
> >    I'm want to booting system from network/usb/harddisk by giving
> command.
> >    So modifying the grub as well in loader/i386/bsd.c.
> >
> >    I used strstr function  from string.h at the end of compilation i'm
> >    getting the following error.
> >
> >    strstr in bsd is not defined
>
> strstr is a libc (standard C library) function, and you can't use those
> in most parts of GRUB because the GRUB boot loader is a restricted
> environment where libc is not available.  Use grub_strstr instead.
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0016e6db2bc6ea11820495a0736a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks a lot Colin.<br>Its cleared!<br><br clear=3D"all">T=
hanks,<br>Gnana<br><br>
<br><br><div class=3D"gmail_quote">On Mon, Nov 22, 2010 at 2:02 PM, Colin W=
atson <span dir=3D"ltr">&lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson=
@ubuntu.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"im">On Mon, Nov 22, 2010 at 01:16:09PM +0530, Gnanasekar Loga=
nathan wrote:<br>
&gt; =C2=A0 =C2=A0I&#39;m newly joined in this group.<br>
&gt; =C2=A0 =C2=A0I&#39;m want to booting system from network/usb/harddisk =
by giving command.<br>
&gt; =C2=A0 =C2=A0So modifying the grub as well in loader/i386/bsd.c.<br>
&gt;<br>
&gt; =C2=A0 =C2=A0I used strstr function=C2=A0 from string.h at the end of =
compilation i&#39;m<br>
&gt; =C2=A0 =C2=A0getting the following error.<br>
&gt;<br>
&gt; =C2=A0 =C2=A0strstr in bsd is not defined<br>
<br>
</div>strstr is a libc (standard C library) function, and you can&#39;t use=
 those<br>
in most parts of GRUB because the GRUB boot loader is a restricted<br>
environment where libc is not available. =C2=A0Use grub_strstr instead.<br>
<font color=3D"#888888"><br>
--<br>
Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [<a =
href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br></div>

--0016e6db2bc6ea11820495a0736a--

