Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIUSl-0008AJ-8B
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 17:20:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIUSi-00087L-4W
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:20:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIUSd-00084Y-I1
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:20:27 -0400
Received: from [199.232.76.173] (port=56621 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIUSd-00084R-5Z
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:20:23 -0400
Received: from mail-bw0-f228.google.com ([209.85.218.228]:41840)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MIUSc-0007PP-PL
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:20:23 -0400
Received: by mail-bw0-f228.google.com with SMTP id 28so3074115bwz.26
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 14:20:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=vKjdgQt3EmOPWy2NvdMu/f14+HPPZ96DSfHcO082Bpo=;
	b=jtSXLI2rFSgjizprPjsBlMcgjZE4dHzdGOjKBuWMpzTYNuAuur5My+tVtAKVzow3C7
	IG7k9+1EQlktxQYW4tiGXds7PtfTEqdN7Eg8jsRKUgyxOw+B7QF+f1EgGv9n70Jpu++o
	fvgNcFk1R5sGlaUT3fUog8FNUgy2sY0TMEGMY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=aWH4UuhJHClfNYKa/4UZqPvqx4XRcgz0Xq4fj18K7w2vQnnccbSuOhY4BRsuT5FVRu
	6WlrHrAg+3w4IlCna//GGJMCPuhoph/aL731GMawdfa4uP0J9ELVziD58Rz3NKIkiTMj
	hz83y/e9qSyAaCxo1Af739HP9xaO6kDp2D/N4=
MIME-Version: 1.0
Received: by 10.204.66.69 with SMTP id m5mr5337412bki.174.1245619222210; Sun, 
	21 Jun 2009 14:20:22 -0700 (PDT)
In-Reply-To: <20090621210914.GB30440@pina.cat>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat>
Date: Sun, 21 Jun 2009 23:20:22 +0200
Message-ID: <d7ead6de0906211420t6a7e53a7tb2ffd3e483c8c376@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a66343ed99046ce253f1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Sun, 21 Jun 2009 21:20:28 -0000

--001636c5a66343ed99046ce253f1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, Jun 21, 2009 at 11:09 PM, Carles Pina i Estany <carles@pina.cat>wrote:

> Well, we could have another approach and this is also nice:
>
> _all_ strings that appears in a normal boot process (like the ones that
> I showed above) are part of the grub.cfg file. So, when grub.cfg file is
> generated we could have:
>
> set updowntext="Use the %C and %C keys to select which entry is
> highlighted."
> set bootother="Press enter to boot the selected OS, 'e' to edit
> the\ncommands before booting or 'c' for a command-line."
>
> So, when we will translate the userland part translated all that the
> users will see will be translated.
>
There is a parallel discussion of making text-menu themes. I think both can
be integrated together

>
> > As for the tools localization, we should follow the standards.
>
> I think that this is the only thing that everybody agred from the
> beginning :-)
>
Many standards are done for "regular" user-space program. GRUB isn't one so
we need to break standards sometimes.
Additionally because we're GNU project we follow GCS when possible and it
says " In developing a GNU program, you should implement an outside
standard's specifications when that makes the GNU system better overall in
an objective sense. When it doesn't, you shouldn't. "

>
> --
> Carles Pina i Estany
>        http://pinux.info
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a66343ed99046ce253f1
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, Jun 21, 2009 at 11:09 PM, Carles=
 Pina i Estany <span dir=3D"ltr">&lt;carles@pina.cat&gt;</span> wrote:<br><=
blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 2=
04, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Well, we could have another approach and this is also nice:<br>
<br>
_all_ strings that appears in a normal boot process (like the ones that<br>
I showed above) are part of the grub.cfg file. So, when grub.cfg file is<br=
>
generated we could have:<br>
<br>
set updowntext=3D&quot;Use the %C and %C keys to select which entry is<br>
highlighted.&quot;<br>
set bootother=3D&quot;Press enter to boot the selected OS, &#39;e&#39; to e=
dit<br>
the\ncommands before booting or &#39;c&#39; for a command-line.&quot;<br>
<br>
So, when we will translate the userland part translated all that the<br>
users will see will be translated.<br>
<div class=3D"im"></div></blockquote><div>There is a parallel discussion of=
 making text-menu themes. I think both can be integrated together<br></div>=
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im"><br>
&gt; As for the tools localization, we should follow the standards.<br>
<br>
</div>I think that this is the only thing that everybody agred from the<br>
beginning :-)<br>
<div class=3D"im"></div></blockquote><div>Many standards are done for &quot=
;regular&quot; user-space program. GRUB isn&#39;t one so we need to break s=
tandards sometimes.<br>Additionally because we&#39;re GNU project we follow=
 GCS when possible and it says &quot;  In developing a GNU program, you sho=
uld implement
an outside standard&#39;s specifications when that makes the GNU system
better overall in an objective sense.  When it doesn&#39;t, you shouldn&#39=
;t.
&quot;<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px=
 solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><=
div class=3D"im"><br>
--<br>
Carles Pina i Estany<br>
 =A0 =A0 =A0 =A0<a href=3D"http://pinux.info" target=3D"_blank">http://pinu=
x.info</a><br>
<br>
<br>
_______________________________________________<br>
</div><div><div></div><div class=3D"h5">Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--001636c5a66343ed99046ce253f1--


