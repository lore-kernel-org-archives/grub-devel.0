Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M10Sf-0000lv-Bj
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 11:52:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M10Sd-0000lR-A8
	for grub-devel@gnu.org; Mon, 04 May 2009 11:52:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M10SY-0000kI-OT
	for grub-devel@gnu.org; Mon, 04 May 2009 11:52:06 -0400
Received: from [199.232.76.173] (port=48657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M10SY-0000kB-9v
	for grub-devel@gnu.org; Mon, 04 May 2009 11:52:02 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:49705)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M10SX-0005KM-Os
	for grub-devel@gnu.org; Mon, 04 May 2009 11:52:02 -0400
Received: by ewy6 with SMTP id 6so4184541ewy.42
	for <grub-devel@gnu.org>; Mon, 04 May 2009 08:52:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Us2Es7LIw89FFcIJtq+GQiHpHKDF3EdsRotph6JdE4o=;
	b=Zl8WyHq6ica0fhKmb3PuhDKo3XfjU33ZA+nwRqVmVnudmMQ5gEpe9APcAQvkxwBQPC
	oy7Bu9RHq4r8TVs0W9JdX8ibAQ9ndi4fKdlUTyK3tEkWX3U9u4cZxHKzHWSKF/PJCWcf
	8A9AvLnmQNbYzNcBVWGg/pUULBV9fWf9Hs9zI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dsvA8TAa6LztW+jms8YaRMevisplZohtbSHpD5PPC/GAz2nN89UtEqSCHPjMxgq86i
	WhiQeUD26jKFCmLMtCe2U3/DULZp5vD9RqvUzhhQm8XI+t/r7bQE9geAmmiI08TJ11iY
	kSBGa3s6CwnS/c3I5wr5mfPRBxTru0aOW71es=
MIME-Version: 1.0
Received: by 10.210.119.5 with SMTP id r5mr6325450ebc.30.1241452320953; Mon, 
	04 May 2009 08:52:00 -0700 (PDT)
In-Reply-To: <1241443377.6307.3.camel@mj>
References: <d7ead6de0905030342s1c4b2ca6q56ef130c8f4e48e9@mail.gmail.com>
	<1241369732.4472.27.camel@ct>
	<d7ead6de0905040608x15928bb5w7b289a7a587c536a@mail.gmail.com>
	<1241443377.6307.3.camel@mj>
Date: Mon, 4 May 2009 17:52:00 +0200
Message-ID: <d7ead6de0905040852n67379f07obf4f168a8bce1d89@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1fab69896c104691824bd
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] hfs+ uuid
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
X-List-Received-Date: Mon, 04 May 2009 15:52:07 -0000

--000e0cd1fab69896c104691824bd
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

commited

On Mon, May 4, 2009 at 3:22 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Mon, 2009-05-04 at 15:08 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
> >         Setting two environment variables is undocumented.  I think
> >         rd_string
> >         should not be needed.  If you need it due to the script engine
> >         problems,
> >         it's better to fix the script engine.
> > I'm looking how to do it. The corresponding part to support foo=$bar
> > is here but commented out.
>
> The changes to fs/hfsplus.c look rather uncontroversial.  Maybe you
> could apply that part first?  And then we could deal with the xnu
> related stuff separately.
>
> --
> Regards,
> Pavel Roskin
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

--000e0cd1fab69896c104691824bd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

commited<br><br><div class=3D"gmail_quote">On Mon, May 4, 2009 at 3:22 PM, =
Pavel Roskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski=
@gnu.org</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
<div class=3D"im">On Mon, 2009-05-04 at 15:08 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
<br>
&gt; =A0 =A0 =A0 =A0 Setting two environment variables is undocumented. =A0=
I think<br>
&gt; =A0 =A0 =A0 =A0 rd_string<br>
&gt; =A0 =A0 =A0 =A0 should not be needed. =A0If you need it due to the scr=
ipt engine<br>
&gt; =A0 =A0 =A0 =A0 problems,<br>
&gt; =A0 =A0 =A0 =A0 it&#39;s better to fix the script engine.<br>
&gt; I&#39;m looking how to do it. The corresponding part to support foo=3D=
$bar<br>
&gt; is here but commented out.<br>
<br>
</div>The changes to fs/hfsplus.c look rather uncontroversial. =A0Maybe you=
<br>
could apply that part first? =A0And then we could deal with the xnu<br>
related stuff separately.<br>
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"h5">Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--000e0cd1fab69896c104691824bd--


