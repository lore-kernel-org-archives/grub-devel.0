Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0ayy-0001II-6B
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 08:39:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0ayw-0001Gw-DZ
	for grub-devel@gnu.org; Sun, 03 May 2009 08:39:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0ayr-0001Gj-8b
	for grub-devel@gnu.org; Sun, 03 May 2009 08:39:45 -0400
Received: from [199.232.76.173] (port=57713 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0ayr-0001Gg-34
	for grub-devel@gnu.org; Sun, 03 May 2009 08:39:41 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:46766)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0ayq-0004Xo-Aw
	for grub-devel@gnu.org; Sun, 03 May 2009 08:39:40 -0400
Received: by ewy6 with SMTP id 6so3390520ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 05:39:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ZHmMK6Lsi/0ZE0cT8F52QD4b2EayggvXZgM4jk9bUL4=;
	b=YJ1bnUrEV+3H7XU8HI+b0kUnFxNo+qkJT2bIS3gClNgUvAhZDrizjqC6RMXIV1LUA+
	wyUJ6skmJfL3Spj8yCWNVVal90DUAeIODJ0g80XUsIp1DujBeklzaRMGy1R6KHVxYcvT
	t7RGGFQonmnqjuVeMR/uO1OXHasCHPlOiB72E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SvQGZ4GtGtETcIq9Ke913ruH70gsA4NhpWD/1BoGGLp8JaDGjO3HoPPydyC3fB3kMp
	3aRMKlviqY1otbGmG8zFjxM9vnonpDKmpPZs1MEK0C/ACf4nD2Vbppo4zN8Akq1doOSg
	gTfr6SaPgnCBwLdMdoOLbAhxACdcSrGBxzfGg=
MIME-Version: 1.0
Received: by 10.210.119.5 with SMTP id r5mr4932095ebc.30.1241354379251; Sun, 
	03 May 2009 05:39:39 -0700 (PDT)
In-Reply-To: <ca0f59980905030537k2784d522g52119049034adca7@mail.gmail.com>
References: <d7ead6de0905020502v7dada423m1b89619cb6419e59@mail.gmail.com>
	<ca0f59980905020708u7da52e8ctf23be22aa40f6f83@mail.gmail.com>
	<d7ead6de0905030212he843ebw95f39adeca7a85c4@mail.gmail.com>
	<ca0f59980905030537k2784d522g52119049034adca7@mail.gmail.com>
Date: Sun, 3 May 2009 14:39:39 +0200
Message-ID: <d7ead6de0905030539w1586eac1j837f3be335e01929@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1fab6d0d14b046901565c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUGFIX] lexer waits for space to terminate the varname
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
X-List-Received-Date: Sun, 03 May 2009 12:39:46 -0000

--000e0cd1fab6d0d14b046901565c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, May 3, 2009 at 2:37 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> On Sun, May 3, 2009 at 5:12 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > Hello
> >
> > On Sat, May 2, 2009 at 4:08 PM, Bean <bean123ch@gmail.com> wrote:
> >>
> >> Hi,
> >>
> >> I think there is problem with this patch. Consider ${aa}, the closing
> >> character "}" would be left out.
> >>
> >> Although you can remedy this by swapping:
> >>
> >>  { GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, ' ', 1},
> >>  { GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, '}', 0},
> >
> > It's not the same starting state. However similar issue exists with ' '
> and
> > '\"'
>
> Oh right, I copy the wrong sample.
>
> >>
> >> so that '}' would be handled before ' ', but it's still not a good
> >> practice, as you have added a logic in code that would depend on the
> >> order of state_transitions, which is not apparent for casual code
> >> viewer.
> >
> > Perhaps we should switch to just ordering the transition rules instead of
> > separate code for default value
> >>
> >> Also, ' ' might be used for other transition in the future,
> >> this code could break that. I suggest you use {} to enclose the
> >> variable that doesn't terminated with space,
> >
> > It can be a workaround  but the bug is still here. The following pieces
> of
> > code fail:
> > 1) echo $hello;
> > 2) echo $hello
> >
>
> Yeah, and there are other varieties as well, such as -. Perhaps it'd
> be simpler to use your fix for now, but you should add some comment in
> the source code to indicate its purpose.

What about making it rely on order of rules? It should make it more compact

>
>
> >> or add the terminating
> >> character explicitly in the transition table:
> >>
> >>
> >>  { GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, '/ ', 1},
> >>
> >>
> >> On Sat, May 2, 2009 at 8:02 PM, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >> > Hello. A varname may be terminated by any character which isn't in a
> set
> >> > [A-Za-z0-9_] and not only space. Here is a fix
> >> >
> >> > --
> >> > Regards
> >> > Vladimir 'phcoder' Serbinenko
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
> >> >
> >>
> >>
> >>
> >> --
> >> Bean
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
>
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--000e0cd1fab6d0d14b046901565c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, May 3, 2009 at 2:37 PM, Bean <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
Hi,<br>
<br>
On Sun, May 3, 2009 at 5:12 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
<div class=3D"im">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt; Hello<br>
&gt;<br>
</div><div class=3D"im">&gt; On Sat, May 2, 2009 at 4:08 PM, Bean &lt;<a hr=
ef=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Hi,<br>
&gt;&gt;<br>
&gt;&gt; I think there is problem with this patch. Consider ${aa}, the clos=
ing<br>
&gt;&gt; character &quot;}&quot; would be left out.<br>
&gt;&gt;<br>
&gt;&gt; Although you can remedy this by swapping:<br>
&gt;&gt;<br>
&gt;&gt; =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, &#39; &#39=
;, 1},<br>
&gt;&gt; =A0{ GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, &#39;}&#3=
9;, 0},<br>
&gt;<br>
&gt; It&#39;s not the same starting state. However similar issue exists wit=
h &#39; &#39; and<br>
&gt; &#39;\&quot;&#39;<br>
<br>
</div>Oh right, I copy the wrong sample.<br>
<div class=3D"im"><br>
&gt;&gt;<br>
&gt;&gt; so that &#39;}&#39; would be handled before &#39; &#39;, but it&#3=
9;s still not a good<br>
&gt;&gt; practice, as you have added a logic in code that would depend on t=
he<br>
&gt;&gt; order of state_transitions, which is not apparent for casual code<=
br>
&gt;&gt; viewer.<br>
&gt;<br>
&gt; Perhaps we should switch to just ordering the transition rules instead=
 of<br>
&gt; separate code for default value<br>
&gt;&gt;<br>
&gt;&gt; Also, &#39; &#39; might be used for other transition in the future=
,<br>
&gt;&gt; this code could break that. I suggest you use {} to enclose the<br=
>
&gt;&gt; variable that doesn&#39;t terminated with space,<br>
&gt;<br>
&gt; It can be a workaround=A0 but the bug is still here. The following pie=
ces of<br>
&gt; code fail:<br>
&gt; 1) echo $hello;<br>
&gt; 2) echo $hello<br>
&gt;<br>
<br>
</div>Yeah, and there are other varieties as well, such as -. Perhaps it&#3=
9;d<br>
be simpler to use your fix for now, but you should add some comment in<br>
the source code to indicate its purpose.</blockquote><div>What about making=
 it rely on order of rules? It should make it more compact <br></div><block=
quote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 2=
04); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
<div><div></div><div class=3D"h5"><br>
&gt;&gt; or add the terminating<br>
&gt;&gt; character explicitly in the transition table:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, &#39;/ &#3=
9;, 1},<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Sat, May 2, 2009 at 8:02 PM, Vladimir &#39;phcoder&#39; Serbine=
nko<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;=
 wrote:<br>
&gt;&gt; &gt; Hello. A varname may be terminated by any character which isn=
&#39;t in a set<br>
&gt;&gt; &gt; [A-Za-z0-9_] and not only space. Here is a fix<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; --<br>
&gt;&gt; &gt; Regards<br>
&gt;&gt; &gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; _______________________________________________<br>
&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><=
br>
&gt;&gt; &gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; Bean<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" targe=
t=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<br>
<br>
<br>
--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--000e0cd1fab6d0d14b046901565c--


