Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MucoM-0007fT-JG
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 21:56:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MucoK-0007dX-NE
	for grub-devel@gnu.org; Sun, 04 Oct 2009 21:56:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MucoG-0007XU-28
	for grub-devel@gnu.org; Sun, 04 Oct 2009 21:56:24 -0400
Received: from [199.232.76.173] (port=60496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MucoG-0007XO-02
	for grub-devel@gnu.org; Sun, 04 Oct 2009 21:56:20 -0400
Received: from mail-vw0-f201.google.com ([209.85.212.201]:40662)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MucoF-0008At-Ga
	for grub-devel@gnu.org; Sun, 04 Oct 2009 21:56:19 -0400
Received: by vws39 with SMTP id 39so1399773vws.26
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 18:56:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=CPXC4veg8G2eNOIlbzU3FqMvDr7ubG3UB6PvWVEfibw=;
	b=kmFkY6rDP2fKC+UOZXmjgSpx84Xn4q9MZfiqEBeX1prhG4oMof2tFRp41J+4UxZtOn
	6Jyd2BmzA3jIkC6bUsL9EIcOE1FlmSKHECSZQ9dydyh7zfETGfPi+2vBw/ZYEllIhW44
	X2os+GDKgNGh/+sCisGBE1i+Nu6t1FVII7yQs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hMT86Ev5manHSai4tPzafn8ZUv+ctQS99LRzY6a7bInJwtR8LAq1UFra0dDT0cEFp+
	Vp9Xv8JOnpIqMbDQsThqkzWsnOWC/MI/SlCW8t1JFXdtMwFMh6aw5t/++TvbW7eu9N59
	8KdTyIEOHxNWSpKQ+NKoUk1WdOkHg9pdpoqDk=
MIME-Version: 1.0
Received: by 10.220.89.4 with SMTP id c4mr2106462vcm.38.1254707778862; Sun, 04 
	Oct 2009 18:56:18 -0700 (PDT)
In-Reply-To: <4AC908E2.1000001@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AC7A1A8.6080901@zbh.uni-hamburg.de>
	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
	<4AC7BA2D.20106@zbh.uni-hamburg.de>
	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
	<4AC8B4F1.8030306@zbh.uni-hamburg.de>
	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>
	<4AC8DB16.70100@zbh.uni-hamburg.de>
	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
	<4AC908E2.1000001@zbh.uni-hamburg.de>
Date: Mon, 5 Oct 2009 12:56:18 +1100
Message-ID: <48f46e890910041856v2983a4ddv5c149f6e1db9144@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016363b925e74bfe90475266b03
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Mon, 05 Oct 2009 01:56:25 -0000

--0016363b925e74bfe90475266b03
Content-Type: text/plain; charset=ISO-8859-1

$ git pull origin menu

On Mon, Oct 5, 2009 at 7:43 AM, Stefan Bienert
<bienert@zbh.uni-hamburg.de>wrote:

> >>> Hi,
> >>>
> >>> What's your video card, intel or nvidia ?
> >>>
> >> Nvidia.
> >
> > Hi,
> >
> > I found a small bug that could be the cause, please try the latest
> > code from menu branch. I also upload the binary file to ubuntu forum
> > in case you don't want to compile it yourself.
> >
>
> OK, I tried that. (BTW, my clone of your repo only has the master
> branch, what could I do about this?)
>
> Now I'm back with my old menu, no fancy graphics and no terminal.
> At least the menu is not disturbed any longer.
>
> greetings,
>
> Stefan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016363b925e74bfe90475266b03
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

$ git pull origin menu<br><br><div class=3D"gmail_quote">On Mon, Oct 5, 200=
9 at 7:43 AM, Stefan Bienert <span dir=3D"ltr">&lt;<a href=3D"mailto:biener=
t@zbh.uni-hamburg.de">bienert@zbh.uni-hamburg.de</a>&gt;</span> wrote:<br><=
blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 2=
04, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">&gt;&gt;&gt; Hi,<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; What&#39;s your video card, intel or nvidia ?<br>
&gt;&gt;&gt;<br>
&gt;&gt; Nvidia.<br>
&gt;<br>
&gt; Hi,<br>
&gt;<br>
&gt; I found a small bug that could be the cause, please try the latest<br>
&gt; code from menu branch. I also upload the binary file to ubuntu forum<b=
r>
&gt; in case you don&#39;t want to compile it yourself.<br>
&gt;<br>
<br>
</div>OK, I tried that. (BTW, my clone of your repo only has the master<br>
branch, what could I do about this?)<br>
<br>
Now I&#39;m back with my old menu, no fancy graphics and no terminal.<br>
At least the menu is not disturbed any longer.<br>
<br>
greetings,<br>
<font color=3D"#888888"><br>
Stefan<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016363b925e74bfe90475266b03--


