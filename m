Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lxova-0001KI-Ib
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 16:56:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxovW-0001JL-RJ
	for grub-devel@gnu.org; Sat, 25 Apr 2009 16:56:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxovQ-0001J0-H5
	for grub-devel@gnu.org; Sat, 25 Apr 2009 16:56:45 -0400
Received: from [199.232.76.173] (port=47066 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxovQ-0001Ix-Au
	for grub-devel@gnu.org; Sat, 25 Apr 2009 16:56:40 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:48885)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LxovP-0007AS-ON
	for grub-devel@gnu.org; Sat, 25 Apr 2009 16:56:40 -0400
Received: by ewy6 with SMTP id 6so1505900ewy.42
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 13:56:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=gmc9eAhR1oI1KSLekMbVKzIZIAUeXFG41BVK3QDhaS0=;
	b=S7cYRuPVG25T6/CjB6p2OjnAGh2rnFI36LkJhUT/ZKlbOvPC05x7HOii4fipE9TVcd
	eXPmcGTU3GODzsoz3HRcw1c/Of0Lk2Mgt384KU7on1zWGTJBiMi+vbZK7gJcRK/A2gOF
	TnwKJZ+skQXG1fuk95GEj1eSprTlh5mFj1rXk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Isd3v2qTWrhaYoWXTj2zkRQPR18kVUhhdquNYi/7BxDgqKdPlbY1Bx9qmjAXnqIYfM
	EISRW9wGsXQgB36uz61pkiu/Cni7zDQlNlD4e6QJFF71dcyMnTx49ui20eJPUM4+rBlF
	D+nezvIQinM8z2TdZIyGpNgFqxhYOso7HhmgU=
MIME-Version: 1.0
Received: by 10.211.166.2 with SMTP id t2mr2878381ebo.92.1240692998453; Sat, 
	25 Apr 2009 13:56:38 -0700 (PDT)
In-Reply-To: <ca0f59980904212247nd18cee8pc92721d572362a34@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
	<ca0f59980904212247nd18cee8pc92721d572362a34@mail.gmail.com>
Date: Sat, 25 Apr 2009 22:56:38 +0200
Message-ID: <d7ead6de0904251356k60f6adx47d5ef9041cabfb8@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3f0c72bb3d046867594a
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #2: parser/reader separation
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
X-List-Received-Date: Sat, 25 Apr 2009 20:56:47 -0000

--0015174c3f0c72bb3d046867594a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Could you say how it influences the size of kernel and also write a
changlog? I looked at it and it seems to be ok but I'm not sure that I
haven't missed few files between moved functions. I haven't tested the patch
yet

On Wed, Apr 22, 2009 at 7:47 AM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> ping ?
>
> On Sun, Apr 12, 2009 at 12:36 AM, Bean <bean123ch@gmail.com> wrote:
> > Hi,
> >
> > This patch moves the parser from normal.mod to script/sh, it also
> > split rescue mode to rescue_reader and rescue_parser.
> >
> > dynamic command support and auto fs loader is moved to standalone
> > source file normal/dyncmd.c and normal/autofs.c.
> >
> > --
> > Bean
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

--0015174c3f0c72bb3d046867594a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello. Could you say how it influences the size of kernel and also write a =
changlog? I looked at it and it seems to be ok but I&#39;m not sure that I =
haven&#39;t missed few files between moved functions. I haven&#39;t tested =
the patch yet<br>
<br><div class=3D"gmail_quote">On Wed, Apr 22, 2009 at 7:47 AM, Bean <span =
dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com<=
/a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-=
left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left=
: 1ex;">
Hi,<br>
<br>
ping ?<br>
<div><div></div><div class=3D"h5"><br>
On Sun, Apr 12, 2009 at 12:36 AM, Bean &lt;<a href=3D"mailto:bean123ch@gmai=
l.com">bean123ch@gmail.com</a>&gt; wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; This patch moves the parser from normal.mod to script/sh, it also<br>
&gt; split rescue mode to rescue_reader and rescue_parser.<br>
&gt;<br>
&gt; dynamic command support and auto fs loader is moved to standalone<br>
&gt; source file normal/dyncmd.c and normal/autofs.c.<br>
&gt;<br>
&gt; --<br>
&gt; Bean<br>
&gt;<br>
<br>
<br>
<br>
</div></div><font color=3D"#888888">--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br>

--0015174c3f0c72bb3d046867594a--


