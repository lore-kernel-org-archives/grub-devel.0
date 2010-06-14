Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OO9ne-0002Uh-Er
	for mharc-grub-devel@gnu.org; Mon, 14 Jun 2010 09:34:02 -0400
Received: from [140.186.70.92] (port=52620 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OO9nb-0002Ub-3D
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:34:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OO9nZ-0004jP-OP
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:33:58 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:32866)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OO9nZ-0004j0-Dd
	for grub-devel@gnu.org; Mon, 14 Jun 2010 09:33:57 -0400
Received: by fxm19 with SMTP id 19so2734266fxm.0
	for <grub-devel@gnu.org>; Mon, 14 Jun 2010 06:33:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=zu9n1yicGE8ipu0MNDY61LYr+ri6AN2ZVYogutkKh2U=;
	b=clsZa2s3uQJMEhQnBRszXCiO1mI6UboXA/71ELLB16OKxFstGvHqXv4ETDDlaODTTR
	NCBLFZJT+gUxn0GvMifA3uQtxGb7NvUUjIP87K7CyqVea5vknqSQnmHSa4Gm8QmOWG2R
	wCSMwnWllwTYU926ggc0kcJpHP26x7ZgQK2hU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=lmyOdUbrgBJjDgLSaUbJBdav4+vdDK1rhJ3jZRpP5pJwDU69/QC6EZvE4bYAXSTesJ
	kE84JZkMuaLr9pCXGlwc+slxXRt3ceGtFylqmBe7R8yjS1Q7a44CYwxb8/pTUC3X4h/x
	01Hp5B1bNdjEN6Qef0fX3Zx37JGh+z66W7k6k=
Received: by 10.223.17.197 with SMTP id t5mr5385317faa.84.1276522435163; Mon, 
	14 Jun 2010 06:33:55 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.122.19 with HTTP; Mon, 14 Jun 2010 06:33:35 -0700 (PDT)
In-Reply-To: <4BED0F63.6030307@gmail.com>
References: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com> 
	<4BEC9A20.7030501@gmail.com>
	<AANLkTinP8l363y8zESL8otSu3vdEb5xFfeih0SpWgvvf@mail.gmail.com> 
	<4BED0F63.6030307@gmail.com>
From: Yaron Shahrabani <sh.yaron@gmail.com>
Date: Mon, 14 Jun 2010 16:33:35 +0300
Message-ID: <AANLkTilOYo-5LFFnm7zWFR0kPzxcP1ci-Otp-sJ54aHn@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174487c04c0e450488fd8a2b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RTL Languages support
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
X-List-Received-Date: Mon, 14 Jun 2010 13:34:00 -0000

--0015174487c04c0e450488fd8a2b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I thought It would be a bit easier
The problem is that I can't run a virtual machine on my junk so i'm a littl=
e
stuck

I'll check with other Hebrew community members and I'm terribly sorry for
the dealy I caused

=D0=91=D0=BE=D0=BB=D1=8C=D1=88=D0=BE=D0=B5 =D1=81=D0=BF=D0=B0=D1=81=D0=B8=
=D0=B1=D0=BE,
Yaron Shahrabani

2010/5/14 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Yaron Shahrabani wrote:
> >
> >     Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf2) because
> VGA
> >     doesn't support any non-ASCII characters.
> >
> This should have been insmod vbe; loadfont /unifont.pf2; terminal_output
> gfxterm
> > I got into some building problems
> > I installed flex and bison becuase I didn't have them and tried to
> > build using "make"
> > I got the following error:
> > make: *** No rule to make target `grub_script.tab.h', needed by
> > `all-local'.  Stop.
> I've just successfully compiled it. Procedure is:
> Cleaning:
> bzr clean-tree --ignored
> bzr clean-tree
> Building:
> ./autogen.sh
> ./configure
> make
>
> Installing:
> sudo make install
> sudo grub-install /dev/sda
>
> Be sure to have a LiveCD under the hand when booting experimental grub.
> If it still fails can you tell your autotools versions and post complete
> build log?
> > There were some warning before but I guess they weren't so critical
> > Do you have any idea what I should do next?
> > I branched the 1603 revision from savannah
> >
> >
> >     http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00092.html
> >
> >     >
> >     > If nobody is familiar with that issue I will need some help with
> >     > checking this out myself, what should I do?
> >     >
> >
> >     > Kind regards,
> >     > Yaron Shahrabani
> >     >
> >
> ------------------------------------------------------------------------
> >     >
> >     > _______________________________________________
> >     > Grub-devel mailing list
> >     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     > http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >
> >
> >     --
> >     Regards
> >     Vladimir '=CF=86-coder/phcoder' Serbinenko
> >
> >
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > -----------------------------------------------------------------------=
-
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0015174487c04c0e450488fd8a2b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I thought It would be a bit easier<div>The problem is that=
 I can&#39;t run a virtual machine on my junk so i&#39;m a little stuck</di=
v><div><br></div><div>I&#39;ll check with other Hebrew community members an=
d I&#39;m terribly sorry for the dealy I caused</div>

<div><br>
=D0=91=D0=BE=D0=BB=D1=8C=D1=88=D0=BE=D0=B5 =D1=81=D0=BF=D0=B0=D1=81=D0=B8=
=D0=B1=D0=BE,<br>Yaron Shahrabani<div><br><div class=3D"gmail_quote">2010/5=
/14 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&l=
t;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com<=
/a>&gt;</span><br>

<blockquote class=3D"gmail_quote" style=3D"margin:0pt 0pt 0pt 0.8ex;border-=
left:1px solid rgb(204, 204, 204);padding-left:1ex">
<div>Yaron Shahrabani wrote:<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf=
2) because VGA<br>
&gt; =C2=A0 =C2=A0 doesn&#39;t support any non-ASCII characters.<br>
&gt;<br>
</div>This should have been insmod vbe; loadfont /unifont.pf2; terminal_out=
put<br>
gfxterm<br>
<div>&gt; I got into some building problems<br>
&gt; I installed flex and bison becuase I didn&#39;t have them and tried to=
<br>
&gt; build using &quot;make&quot;<br>
&gt; I got the following error:<br>
&gt; make: *** No rule to make target `grub_script.tab.h&#39;, needed by<br=
>
&gt; `all-local&#39;. =C2=A0Stop.<br>
</div>I&#39;ve just successfully compiled it. Procedure is:<br>
Cleaning:<br>
bzr clean-tree --ignored<br>
bzr clean-tree<br>
Building:<br>
./autogen.sh<br>
./configure<br>
make<br>
<br>
Installing:<br>
sudo make install<br>
sudo grub-install /dev/sda<br>
<br>
Be sure to have a LiveCD under the hand when booting experimental grub.<br>
If it still fails can you tell your autotools versions and post complete<br=
>
build log?<br>
<div>&gt; There were some warning before but I guess they weren&#39;t so cr=
itical<br>
&gt; Do you have any idea what I should do next?<br>
&gt; I branched the 1603 revision from savannah<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 <a href=3D"http://lists.gnu.org/archive/html/grub-devel/=
2010-01/msg00092.html" target=3D"_blank">http://lists.gnu.org/archive/html/=
grub-devel/2010-01/msg00092.html</a><br>
&gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; If nobody is familiar with that issue I will need s=
ome help with<br>
&gt; =C2=A0 =C2=A0 &gt; checking this out myself, what should I do?<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 &gt; Kind regards,<br>
&gt; =C2=A0 =C2=A0 &gt; Yaron Shahrabani<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 --------------------------------------------------------=
----------------<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; _______________________________________________<br>
&gt; =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
</div>&gt; =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=
=3D"_blank">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@=
gnu.org" target=3D"_blank">Grub-devel@gnu.org</a>&gt;<br>
<div>&gt; =C2=A0 =C2=A0 &gt; <a href=3D"http://lists.gnu.org/mailman/listin=
fo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub=
-devel</a><br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 --<br>
&gt; =C2=A0 =C2=A0 Regards<br>
&gt; =C2=A0 =C2=A0 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 _______________________________________________<br>
&gt; =C2=A0 =C2=A0 Grub-devel mailing list<br>
</div>&gt; =C2=A0 =C2=A0 <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_b=
lank">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.or=
g" target=3D"_blank">Grub-devel@gnu.org</a>&gt;<br>
<div><div></div><div>&gt; =C2=A0 =C2=A0 <a href=3D"http://lists.gnu.org/mai=
lman/listinfo/grub-devel" target=3D"_blank">http://lists.gnu.org/mailman/li=
stinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; ----------------------------------------------------------------------=
--<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div></div>

--0015174487c04c0e450488fd8a2b--

