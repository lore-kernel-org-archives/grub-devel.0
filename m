Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0XkC-0005mW-U5
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 05:12:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0XkB-0005mJ-NS
	for grub-devel@gnu.org; Sun, 03 May 2009 05:12:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0Xk7-0005m2-Al
	for grub-devel@gnu.org; Sun, 03 May 2009 05:12:19 -0400
Received: from [199.232.76.173] (port=51499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0Xk7-0005lz-75
	for grub-devel@gnu.org; Sun, 03 May 2009 05:12:15 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:55686)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0Xk6-0005sq-Oa
	for grub-devel@gnu.org; Sun, 03 May 2009 05:12:15 -0400
Received: by ewy6 with SMTP id 6so3320704ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 02:12:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=MHpo/ScCeaoV7AssQGfSldSbqbl8jFLHkZOLAXBmWN0=;
	b=UZ7x1t3T88U9Y2ZmoLsZDFd2FjDATqMcac92jOIufPYDkuAYRDsutBfTFTuweuQ6VB
	Xk2Zu7vwgTJETHv+mjMxbEu7ch1B51jOQIzBzQB8apVzg0w0eV1bvSljorZfFUgGWF1y
	OD0QfJDACd9StGMCnAxYi/vR1aA569UU+sAAE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rPqcLgnUM+iK/DpoZZufgF6yrOK7PHjzD3ChRVFX+vKsLzcuWTOc2EsMaskhRdxyQV
	VExLLDXHYi7kbT9JaXOvulTdaxtICTPL81AjKRq7hgVgRQYyvFfKwh0ofQoS1JrQmOa/
	hvxyWOwW0AM9RWLjVlM6uj2XkkEmJN3fc2t50=
MIME-Version: 1.0
Received: by 10.211.166.2 with SMTP id t2mr3316621ebo.42.1241341934014; Sun, 
	03 May 2009 02:12:14 -0700 (PDT)
In-Reply-To: <ca0f59980905020708u7da52e8ctf23be22aa40f6f83@mail.gmail.com>
References: <d7ead6de0905020502v7dada423m1b89619cb6419e59@mail.gmail.com>
	<ca0f59980905020708u7da52e8ctf23be22aa40f6f83@mail.gmail.com>
Date: Sun, 3 May 2009 11:12:14 +0200
Message-ID: <d7ead6de0905030212he843ebw95f39adeca7a85c4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3f0c0590a10468fe716e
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
X-List-Received-Date: Sun, 03 May 2009 09:12:20 -0000

--0015174c3f0c0590a10468fe716e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello

On Sat, May 2, 2009 at 4:08 PM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> I think there is problem with this patch. Consider ${aa}, the closing
> character "}" would be left out.
>
> Although you can remedy this by swapping:
>
>  { GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, ' ', 1},
>  { GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, '}', 0},
>
It's not the same starting state. However similar issue exists with ' ' and
'\"'

>
> so that '}' would be handled before ' ', but it's still not a good
> practice, as you have added a logic in code that would depend on the
> order of state_transitions, which is not apparent for casual code
> viewer.

Perhaps we should switch to just ordering the transition rules instead of
separate code for default value

> Also, ' ' might be used for other transition in the future,
> this code could break that. I suggest you use {} to enclose the
> variable that doesn't terminated with space,

It can be a workaround  but the bug is still here. The following pieces of
code fail:
1) echo $hello;
2) echo $hello

or add the terminating
> character explicitly in the transition table:
>
>
>  { GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, '/ ', 1},
>
>
> On Sat, May 2, 2009 at 8:02 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > Hello. A varname may be terminated by any character which isn't in a set
> > [A-Za-z0-9_] and not only space. Here is a fix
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

--0015174c3f0c0590a10468fe716e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello<br><br><div class=3D"gmail_quote">On Sat, May 2, 2009 at 4:08 PM, Bea=
n <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gm=
ail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D=
"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padd=
ing-left: 1ex;">
Hi,<br>
<br>
I think there is problem with this patch. Consider ${aa}, the closing<br>
character &quot;}&quot; would be left out.<br>
<br>
Although you can remedy this by swapping:<br>
<br>
 =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, &#39; &#39;, 1},<b=
r>
 =A0{ GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, &#39;}&#39;, 0},<=
br>
</blockquote><div>It&#39;s not the same starting state. However similar iss=
ue exists with &#39; &#39; and &#39;\&quot;&#39; <br></div><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
so that &#39;}&#39; would be handled before &#39; &#39;, but it&#39;s still=
 not a good<br>
practice, as you have added a logic in code that would depend on the<br>
order of state_transitions, which is not apparent for casual code<br>
viewer. </blockquote><div>Perhaps we should switch to just ordering the tra=
nsition rules instead of separate code for default value<br></div><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Also, &#39; &#39; might be used for other transition in the future,<br>
this code could break that. I suggest you use {} to enclose the<br>
variable that doesn&#39;t terminated with space, </blockquote><div>It can b=
e a workaround=A0 but the bug is still here. The following pieces of code f=
ail:<br>1) echo $hello;<br>2) echo $hello<br><br></div><blockquote class=3D=
"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0=
pt 0pt 0pt 0.8ex; padding-left: 1ex;">
or add the terminating<br>
character explicitly in the transition table:<br>
<br>
<br>
 =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, &#39;/ &#39;, 1},<=
br>
<div><div></div><div class=3D"h5"><br>
<br>
On Sat, May 2, 2009 at 8:02 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<b=
r>
&gt; Hello. A varname may be terminated by any character which isn&#39;t in=
 a set<br>
&gt; [A-Za-z0-9_] and not only space. Here is a fix<br>
&gt;<br>
&gt; --<br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
</div></div>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<font color=3D"#888888"><br>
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
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c3f0c0590a10468fe716e--


