Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwvJa-0003dj-Rw
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwvJY-0003dE-E7
	for grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwvJW-0003cu-3n
	for grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:35 -0500
Received: from [199.232.76.173] (port=33561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwvJV-0003cq-W4
	for grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:34 -0500
Received: from mx20.gnu.org ([199.232.41.8]:4360)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <capt.gen@bberry.biz>) id 1KwvJV-0005W8-Ly
	for grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:33 -0500
Received: from rn-out-0910.google.com ([64.233.170.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <capt.gen@bberry.biz>) id 1KwvJT-0008Q9-St
	for grub-devel@gnu.org; Mon, 03 Nov 2008 04:01:32 -0500
Received: by rn-out-0910.google.com with SMTP id k32so1864915rnd.7
	for <grub-devel@gnu.org>; Mon, 03 Nov 2008 01:01:29 -0800 (PST)
Received: by 10.150.157.17 with SMTP id f17mr2905708ybe.202.1225702888979;
	Mon, 03 Nov 2008 01:01:28 -0800 (PST)
Received: by 10.150.191.2 with HTTP; Mon, 3 Nov 2008 01:01:28 -0800 (PST)
Message-ID: <c56587950811030101l128b46d3l66438ba81493487e@mail.gmail.com>
Date: Mon, 3 Nov 2008 09:01:28 +0000
From: "Matt Sturgeon" <mttza1@gmail.com>
Sender: capt.gen@bberry.biz
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081102170730.GA20848@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_39403_28136174.1225702888953"
References: <87y711o7z5.fsf@jidanni.org> <20081101124610.GB14721@thorin>
	<20081102170730.GA20848@nubol.oskuro.net>
X-Google-Sender-Auth: 42ed2b82ba08b587
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: too many commands, "help" output rolls of screen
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
X-List-Received-Date: Mon, 03 Nov 2008 09:01:36 -0000

------=_Part_39403_28136174.1225702888953
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

y don't we just ad a scroll bar, like on the menu?

ie. you use the up/down keys to hilite a line, when you hilite the prompt
you can enter commands, the scrollbar tells you ware you are on the page.

This is another instance ware mouse support would be useful: you could use
the scrollbar directly (by clicking on it), and you could also have a close
button on the top of the terminal to return you to the menu without having
to type exit. sorry the close button is abit off topic.

2008/11/2 Jordi Mallach <jordi@gnu.org>

> On Sat, Nov 01, 2008 at 01:46:10PM +0100, Robert Millan wrote:
> > > output will roll off the standard sized console. Please remove some
> > > commands so there aren't so many that they roll off the screen.
> > 'set pager=3D1' solves this.  Btw, should we make it the default?
>
> totally, this is very annoying by default. :)
>
> --
> Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
> jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
> GnuPG public key information available at http://oskuro.net/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_39403_28136174.1225702888953
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

y don&#39;t we just ad a scroll bar, like on the menu?<br><br>ie. you use t=
he up/down keys to hilite a line, when you hilite the prompt you can enter =
commands, the scrollbar tells you ware you are on the page.<br><br>This is =
another instance ware mouse support would be useful: you could use the scro=
llbar directly (by clicking on it), and you could also have a close button =
on the top of the terminal to return you to the menu without having to type=
 exit. sorry the close button is abit off topic.<br>
<br><div class=3D"gmail_quote">2008/11/2 Jordi Mallach <span dir=3D"ltr">&l=
t;<a href=3D"mailto:jordi@gnu.org">jordi@gnu.org</a>&gt;</span><br><blockqu=
ote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204=
); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"Ih2E3d">On Sat, Nov 01, 2008 at 01:46:10PM +0100, Robert Mill=
an wrote:<br>
&gt; &gt; output will roll off the standard sized console. Please remove so=
me<br>
&gt; &gt; commands so there aren&#39;t so many that they roll off the scree=
n.<br>
&gt; &#39;set pager=3D1&#39; solves this. &nbsp;Btw, should we make it the =
default?<br>
<br>
</div>totally, this is very annoying by default. :)<br>
<font color=3D"#888888"><br>
--<br>
Jordi Mallach P=E9rez &nbsp;-- &nbsp;Debian developer &nbsp; &nbsp; <a href=
=3D"http://www.debian.org/" target=3D"_blank">http://www.debian.org/</a><br=
>
<a href=3D"mailto:jordi@sindominio.net">jordi@sindominio.net</a> &nbsp; &nb=
sp; <a href=3D"mailto:jordi@debian.org">jordi@debian.org</a> &nbsp; &nbsp; =
<a href=3D"http://www.sindominio.net/" target=3D"_blank">http://www.sindomi=
nio.net/</a><br>
GnuPG public key information available at <a href=3D"http://oskuro.net/" ta=
rget=3D"_blank">http://oskuro.net/</a><br>
</font><div><div></div><div class=3D"Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_39403_28136174.1225702888953--


