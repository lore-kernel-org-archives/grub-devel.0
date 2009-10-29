Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3dle-0006T6-07
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 18:46:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3dla-0006S2-Ok
	for grub-devel@gnu.org; Thu, 29 Oct 2009 18:46:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3dlV-0006Ra-8J
	for grub-devel@gnu.org; Thu, 29 Oct 2009 18:46:49 -0400
Received: from [199.232.76.173] (port=39408 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3dlV-0006RX-2k
	for grub-devel@gnu.org; Thu, 29 Oct 2009 18:46:45 -0400
Received: from mail-yx0-f191.google.com ([209.85.210.191]:36786)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <afsalopes@gmail.com>) id 1N3dlU-0001ld-Mz
	for grub-devel@gnu.org; Thu, 29 Oct 2009 18:46:44 -0400
Received: by yxe29 with SMTP id 29so2206445yxe.14
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 15:46:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=WvzuNdVr6iFk8OvElFzRMj9oBCCqTlHS27JHdQznu5U=;
	b=HLvhsJxRCFaW0xY3FfCEfMDZdnRdhBDk3ZrJPWDBVhevfdxe6nqu72PAllNBd4CoAi
	dg2rujJGOR7YSALKPihU2nUJwBJbUP7/BHPjs4O0kUQN8e2ihmGK6AOIEL9SBqjDrUNv
	2MLeUCcGWKqUnjtyPbQJ9/Urj/ks4f/IvorIs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=GKPARylLnML0Wo9Lm+2LNiaB2WOpC/5FLllmo7bgabEIzMcFTM3Zf+8mA088AikHnC
	yAcvsIXnrTxkwj+Cir9Dpona9h2X+vPMBoStOvYhHBcV1pUJK80EqqaZPc+Nu7+/nzZs
	VRfl2rAv9asqZyl4Cza33F3zLJut7sOimmJhM=
MIME-Version: 1.0
Received: by 10.91.28.2 with SMTP id f2mr1989781agj.16.1256856404093; Thu, 29 
	Oct 2009 15:46:44 -0700 (PDT)
In-Reply-To: <1256855103.3365.7.camel@fz.local>
References: <ca5a3f590910281511l73d46fc2q458ecd67893199b2@mail.gmail.com> 
	<4AE8C29C.1070409@gmail.com>
	<ca5a3f590910281535t58837dc8j69cb9af18ced0e31@mail.gmail.com> 
	<20091028225610.GA16736@thorin>
	<ca5a3f590910291519x48d7f165o3b954fcb8daa1cea@mail.gmail.com> 
	<1256855103.3365.7.camel@fz.local>
From: =?ISO-8859-1?Q?Andr=E9_Lopes?= <afsalopes@gmail.com>
Date: Thu, 29 Oct 2009 22:46:24 +0000
Message-ID: <ca5a3f590910291546s5dc79eeei3ae18f95693823d5@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f5ea787feba504771aafd5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problem building Grub2 on OSX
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
X-List-Received-Date: Thu, 29 Oct 2009 22:46:51 -0000

--001485f5ea787feba504771aafd5
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

In r2670 i still have problems with the stdarg.h. In r2669 the make was
executed without any problem, but the problem with grub-mkimage remains:

grub-mkimage: error: undefined symbol memcmp


On Thu, Oct 29, 2009 at 10:25 PM, Felix Zielcke <fzielcke@z-51.de> wrote:

> Am Donnerstag, den 29.10.2009, 22:19 +0000 schrieb Andr=E9 Lopes:
> >
> >
> > After this i've tried to "svn update"(r2672) the sources but in the
> > make execution:
> >
> > gcc -Ikern -I./kern -nostdinc -I. -I./include -I./include -Wall -W
> > -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes
> > -Wundef -Wstrict-prototypes -g -Os -falign-jumps=3D1 -falign-loops=3D1
> > -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow
> > -DAPPLE_CC=3D1 -fnested-functions -m32 -fno-stack-protector
> > -mno-stack-arg-probe -Werror -fno-builtin -m32 -MD -c -o
> > kernel_mod-kern_main.o kern/main.c
> > In file included from kern/main.c:21:
> > ./include/grub/misc.h:23:20: error: stdarg.h: No such file or
> > directory
> > In file included from kern/main.c:21:
> > ./include/grub/misc.h:178: error: syntax error before =91va_list=92
> > cc1: warnings being treated as errors
> > ./include/grub/misc.h:178: warning: function declaration isn=92t a
> > prototype
> > ./include/grub/misc.h:180: error: syntax error before =91va_list=92
> > ./include/grub/misc.h:180: warning: function declaration isn=92t a
> > prototype
> > make: *** [kernel_mod-kern_main.o] Error 1
> >
> > Any hints, on this problem? The svn tag release_1_97 compiles just
> > fine with the include of stdarg.h.
> >
>
> Just revert r2670
>
>
>
> --
> Felix Zielcke
> Proud Debian Maintainer and GNU GRUB developer
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Andr=E9 Lopes
Samuel Goldwyn<http://www.brainyquote.com/quotes/authors/s/samuel_goldwyn.h=
tml>
- "I'm willing to admit that I may not always be right, but I am never
wrong."

--001485f5ea787feba504771aafd5
Content-Type: text/html; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

In r2670 i still have problems with the stdarg.h. In r2669 the make was exe=
cuted without any problem, but the problem with grub-mkimage remains:<br><b=
r>grub-mkimage: error: undefined symbol memcmp<br><br><br><div class=3D"gma=
il_quote">

On Thu, Oct 29, 2009 at 10:25 PM, Felix Zielcke <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:fzielcke@z-51.de">fzielcke@z-51.de</a>&gt;</span> wrote:<br><b=
lockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 20=
4, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

Am Donnerstag, den 29.10.2009, 22:19 +0000 schrieb Andr=E9 Lopes:<br>
<div class=3D"im">&gt;<br>
&gt;<br>
&gt; After this i&#39;ve tried to &quot;svn update&quot;(r2672) the sources=
 but in the<br>
&gt; make execution:<br>
&gt;<br>
&gt; gcc -Ikern -I./kern -nostdinc -I. -I./include -I./include -Wall -W<br>
&gt; -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes<br>
&gt; -Wundef -Wstrict-prototypes -g -Os -falign-jumps=3D1 -falign-loops=3D1=
<br>
&gt; -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow<br>
&gt; -DAPPLE_CC=3D1 -fnested-functions -m32 -fno-stack-protector<br>
&gt; -mno-stack-arg-probe -Werror -fno-builtin -m32 -MD -c -o<br>
&gt; kernel_mod-kern_main.o kern/main.c<br>
&gt; In file included from kern/main.c:21:<br>
&gt; ./include/grub/misc.h:23:20: error: stdarg.h: No such file or<br>
&gt; directory<br>
&gt; In file included from kern/main.c:21:<br>
&gt; ./include/grub/misc.h:178: error: syntax error before =91va_list=92<br=
>
&gt; cc1: warnings being treated as errors<br>
&gt; ./include/grub/misc.h:178: warning: function declaration isn=92t a<br>
&gt; prototype<br>
&gt; ./include/grub/misc.h:180: error: syntax error before =91va_list=92<br=
>
&gt; ./include/grub/misc.h:180: warning: function declaration isn=92t a<br>
&gt; prototype<br>
&gt; make: *** [kernel_mod-kern_main.o] Error 1<br>
&gt;<br>
&gt; Any hints, on this problem? The svn tag release_1_97 compiles just<br>
&gt; fine with the include of stdarg.h.<br>
&gt;<br>
<br>
</div>Just revert r2670<br>
<font color=3D"#888888"><br>
<br>
<br>
--<br>
Felix Zielcke<br>
Proud Debian Maintainer and GNU GRUB developer<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Andr=E9 Lop=
es<br><a href=3D"http://www.brainyquote.com/quotes/authors/s/samuel_goldwyn=
.html" target=3D"_blank">Samuel Goldwyn</a> =A0- &quot;I&#39;m willing to a=
dmit that I may not always be right, but I am never wrong.&quot;

--001485f5ea787feba504771aafd5--


