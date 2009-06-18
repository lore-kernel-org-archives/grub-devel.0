Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHKUa-0007Lb-Gv
	for mharc-grub-devel@gnu.org; Thu, 18 Jun 2009 12:29:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHKUY-0007Kg-W3
	for grub-devel@gnu.org; Thu, 18 Jun 2009 12:29:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHKUT-0007HL-VM
	for grub-devel@gnu.org; Thu, 18 Jun 2009 12:29:33 -0400
Received: from [199.232.76.173] (port=47762 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHKUR-0007Gh-R8
	for grub-devel@gnu.org; Thu, 18 Jun 2009 12:29:28 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:63821)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHKUQ-0006t8-Rg
	for grub-devel@gnu.org; Thu, 18 Jun 2009 12:29:27 -0400
Received: by bwz22 with SMTP id 22so623412bwz.42
	for <grub-devel@gnu.org>; Thu, 18 Jun 2009 09:29:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=dLyoQJQxOVUNK0QTMsFdXmI3PS+9m+7hA3WsOPwDL60=;
	b=sjFeFfjVQuae/nrkUI7VYo1LzondMkJXbu4OPtRMfeMSNj1GgR9dF0u0qCiFi2Cx3R
	c+/gSbmq1sBogGPIbbT6acJuSNRE8ugEvug4ro4LZZZ4zN15Oi+2d8oU1qH0ikGxCQSz
	lBE3g2eXXroL9rZwN6w0ZOI8zyrRQd4UHephI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=PAOFYc77pwHQLKDQXPgj010dx3VzsQUItwGLI1iTR40HPV/7v0zobSw130Zf+tH4Q/
	ZYsTuR1WO/EOF4vdvN9rqVzGRtmV43fG8QBL8HqmGhfzrIWn/XdLdtGNWvjqY4nLk/cO
	02etCc827kjzCMR5p5xzBm9yhDifwgUq+AKnQ=
MIME-Version: 1.0
Received: by 10.204.31.196 with SMTP id z4mr1537290bkc.73.1245342565444; Thu, 
	18 Jun 2009 09:29:25 -0700 (PDT)
In-Reply-To: <87ocso32ff.fsf@tac.ki.iif.hu>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	<87zld9l1il.fsf@tac.ki.iif.hu>
	<d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
	<87prdibhg4.fsf@tac.ki.iif.hu>
	<d7ead6de0906091136s5209349cx10de0af5b8870104@mail.gmail.com>
	<87ocso32ff.fsf@tac.ki.iif.hu>
Date: Thu, 18 Jun 2009 18:29:25 +0200
Message-ID: <d7ead6de0906180929l6585bfcdr73dec919fa784d20@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e64c1be83cae48046ca1e941
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: porting Grub to Xen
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
X-List-Received-Date: Thu, 18 Jun 2009 16:29:35 -0000

--0016e64c1be83cae48046ca1e941
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 12:20 PM, Ferenc Wagner <wferi@niif.hu> wrote:

> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:
>
> > On Fri, Jun 5, 2009 at 9:37 PM, Ferenc Wagner<wferi@niif.hu> wrote:
> >> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:
> >>
> >>>> Neither have I, but xen-devel says MiniOS is BSD, and should be
> >>>> acceptable for Grub.
> >>>
> >>> If it's under MIT or new BSD license it is. However no code with
> >>> unclear licensing can be used in grub2
> >>
> >> The mini-os code has been reviewed and gained an explicit BSD license
> >> just now to clear this issue up.
> >
> > Can you post the link? There are different BSD licenses and we need to
> > check that it's really compatible.
>
> xen-unstable.hg/extras/minios/COPYING contains the following:
>
> Copyright (c) 2009 Citrix Systems, Inc. All rights reserved.
>
> Redistribution and use in source and binary forms, with or without
> modification, are permitted provided that the following conditions
> are met:
> 1. Redistributions of source code must retain the above copyright
>   notice, this list of conditions and the following disclaimer.
> 2. Redistributions in binary form must reproduce the above copyright
>   notice, this list of conditions and the following disclaimer in the
>   documentation and/or other materials provided with the distribution.
>
> THIS SOFTWARE IS PROVIDED BY AUTHOR AND CONTRIBUTORS ``AS IS'' AND
> ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
> IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
> ARE DISCLAIMED.  IN NO EVENT SHALL AUTHOR OR CONTRIBUTORS BE LIABLE
> FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
> DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
> OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
> HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
> LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
> OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
> SUCH DAMAGE.
>
This license is GPLv3 compatible and as such can be linked with grub2. To
incorporate to grub2 a non-originl code we would need a maintainer or
co-maintainer approval. In any case it won't be merged unless you present
something which actually works (e.g. shows menu in xen w/o need of MiniOS).
I haven't tested your patch at all because I still haven't familarized
myself with xen. I recommend to setup a your own repository under
repo.or.czand upload there your WIP.
I also inform you that if someone wants to reimplement it we would prefer a
reimplementation

>
> >
> > They can be used only if they didn't drop "or later" clause of grub1's
> > license and only under same terms as BSD code.
>
> OMG.  Who/what are the two "they"s above?  But only if it's really
> important.  This legal stuff is such a drag..

The patches released with xen contain no license header. Unless XenSource
clearly states that  grub patches is under gplv2+ you can't use this code
directly or indirectly and shouldn't even look at it. You can take the code
from MiniOS though if the license attached to it is the one you posted in
your e-mail. Be sure to mark copied parts as such.
It's not my decision if current amount of uncertainty and BSDL code resage
is ok, it's not my decision. But even if it isn't added to mainstream it is
still a nice feature to have and yo can distribute your code through other
channels

> .
> --
> Thanks,
> Feri.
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

--0016e64c1be83cae48046ca1e941
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 12:20 PM, Ferenc=
 Wagner <span dir=3D"ltr">&lt;<a href=3D"mailto:wferi@niif.hu">wferi@niif.h=
u</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">&quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a =
href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; writes:<br>
<br>
&gt; On Fri, Jun 5, 2009 at 9:37 PM, Ferenc Wagner&lt;<a href=3D"mailto:wfe=
ri@niif.hu">wferi@niif.hu</a>&gt; wrote:<br>
&gt;&gt; &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"m=
ailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; writes:<br>
&gt;&gt;<br>
&gt;&gt;&gt;&gt; Neither have I, but xen-devel says MiniOS is BSD, and shou=
ld be<br>
&gt;&gt;&gt;&gt; acceptable for Grub.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; If it&#39;s under MIT or new BSD license it is. However no cod=
e with<br>
&gt;&gt;&gt; unclear licensing can be used in grub2<br>
&gt;&gt;<br>
&gt;&gt; The mini-os code has been reviewed and gained an explicit BSD lice=
nse<br>
&gt;&gt; just now to clear this issue up.<br>
&gt;<br>
&gt; Can you post the link? There are different BSD licenses and we need to=
<br>
&gt; check that it&#39;s really compatible.<br>
<br>
</div>xen-unstable.hg/extras/minios/COPYING contains the following:<br>
<br>
Copyright (c) 2009 Citrix Systems, Inc. All rights reserved.<br>
<br>
Redistribution and use in source and binary forms, with or without<br>
modification, are permitted provided that the following conditions<br>
are met:<br>
1. Redistributions of source code must retain the above copyright<br>
 =A0 notice, this list of conditions and the following disclaimer.<br>
2. Redistributions in binary form must reproduce the above copyright<br>
 =A0 notice, this list of conditions and the following disclaimer in the<br=
>
 =A0 documentation and/or other materials provided with the distribution.<b=
r>
<br>
THIS SOFTWARE IS PROVIDED BY AUTHOR AND CONTRIBUTORS ``AS IS&#39;&#39; AND<=
br>
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE<br>
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE<=
br>
ARE DISCLAIMED. =A0IN NO EVENT SHALL AUTHOR OR CONTRIBUTORS BE LIABLE<br>
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL<=
br>
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS<br>
OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)<br>
HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT<=
br>
LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY<b=
r>
OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF<br>
SUCH DAMAGE.<br>
<div class=3D"im"></div></blockquote><div>This license is GPLv3 compatible =
and as such can be linked with grub2. To incorporate to grub2 a non-originl=
 code we would need a maintainer or co-maintainer approval. In any case it =
won&#39;t be merged unless you present something which actually works (e.g.=
 shows menu in xen w/o need of MiniOS). I haven&#39;t tested your patch at =
all because I still haven&#39;t familarized myself with xen. I recommend to=
 setup a your own repository under <a href=3D"http://repo.or.cz">repo.or.cz=
</a> and upload there your WIP. <br>
I also inform you that if someone wants to reimplement it we would prefer a=
 reimplementation<br></div><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im"><br>
&gt;<br>
&gt; They can be used only if they didn&#39;t drop &quot;or later&quot; cla=
use of grub1&#39;s<br>
</div>&gt; license and only under same terms as BSD code.<br>
<br>
OMG. =A0Who/what are the two &quot;they&quot;s above? =A0But only if it&#39=
;s really<br>
important. =A0This legal stuff is such a drag..</blockquote><div>The patche=
s released with xen contain no license header. Unless XenSource clearly sta=
tes that=A0 grub patches is under gplv2+ you can&#39;t use this code direct=
ly or indirectly and shouldn&#39;t even look at it. You can take the code f=
rom MiniOS though if the license attached to it is the one you posted in yo=
ur e-mail. Be sure to mark copied parts as such. <br>
It&#39;s not my decision if current amount of uncertainty and BSDL code res=
age is ok, it&#39;s not my decision. But even if it isn&#39;t added to main=
stream it is still a nice feature to have and yo can distribute your code t=
hrough other channels <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">.<br>
<font color=3D"#888888">--<br>
Thanks,<br>
</font><div><div></div><div class=3D"h5">Feri.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0016e64c1be83cae48046ca1e941--


