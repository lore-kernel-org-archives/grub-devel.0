Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6lVk-0002sS-C6
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 16:43:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hufman@gmail.com>) id 1c6lVg-0002qe-MV
	for grub-devel@gnu.org; Tue, 15 Nov 2016 16:43:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hufman@gmail.com>) id 1c6lVe-00043B-Ol
	for grub-devel@gnu.org; Tue, 15 Nov 2016 16:43:20 -0500
Received: from mail-oi0-x233.google.com ([2607:f8b0:4003:c06::233]:34547)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <hufman@gmail.com>) id 1c6lVe-00042d-HZ
	for grub-devel@gnu.org; Tue, 15 Nov 2016 16:43:18 -0500
Received: by mail-oi0-x233.google.com with SMTP id z62so40540400oiz.1
	for <grub-devel@gnu.org>; Tue, 15 Nov 2016 13:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=gN3IU1yIZzh+floxUG+Gx0XsI8mSY/btrzvZ5vwWRmw=;
	b=TyA8n1aA1q1+0XQywqBERtFQXgjsoPWB/TEksETSvIDa+aRDb7lIbJh7TeGvPxYRpf
	cqfrIg/EOOjIqvSx4zSPw9Egjc2VEwyuTRR34k26HBFy9EiI8cyszAmAW9WJCUDwFen0
	K+JJrqRxih5coT+cGFJXtfgdWayWI+mQIGpnHO7TVNvK/s6AyL1fdq1SJjuIwpXEiO3f
	SYPC2jOBIV0fnTfI7esnaq4ig58FFglDFZxvBmN0bltUCP2H7+zHjtnDfTRWiUjHA/h6
	/6q9fkPXxwvbomr4aCldK468iF7dKqthncVXUjWwSPOmdaY3sCBaOhhZo0Qih61rjVbz
	3y7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=gN3IU1yIZzh+floxUG+Gx0XsI8mSY/btrzvZ5vwWRmw=;
	b=Zmzy9sGVMWMQ4XQDg8/A79bcw+c7/HpCKed+rypzkkAZsRyT19BLqTDgZ4kZxAwzfb
	rJ8EKTQwto7t9frFYPeQO/alEsUFQBw4GJBdBxN2OnlT5F+7iYR8sLsvHIEs/KxX/BAK
	QKvlZcm2gmYQ3rJjevABLK395GSNOx/XqbyO0Zz/sOHVL6nKdW0X2HQfpTH8oFZfhxKU
	P+tBSths8i7WnTOMIpCVGvazgQ46rtJ+r7okPFSdbhwBRfCy3mH1o5u9A2R9blga1nt+
	jrMvVQu/SRXLs2SwLmnTbazSa/EYqKo7CZFH60blbwIOZeYetJOasbjd2PzPtUbBtB+z
	OCpQ==
X-Gm-Message-State: ABUngveMQteDzx8PrAgWHtoEODY8YCpfVMvadQs2GsPkCIFdWnLy8WHrAk98wenxM0Jy6ynQ1fvbVJsghUHG9w==
X-Received: by 10.157.29.65 with SMTP id m59mr9082230otm.53.1479246197045;
	Tue, 15 Nov 2016 13:43:17 -0800 (PST)
MIME-Version: 1.0
Received: by 10.157.29.146 with HTTP; Tue, 15 Nov 2016 13:43:16 -0800 (PST)
In-Reply-To: <20161115204451.GF16470@router-fw-old.local.net-space.pl>
References: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
	<20161115132157.GD16470@router-fw-old.local.net-space.pl>
	<CAA91j0Xq+wzOM=Y=eESTbEnSDNujoy9oNw-nbTkDVmw8VXM8LQ@mail.gmail.com>
	<20161115204451.GF16470@router-fw-old.local.net-space.pl>
From: Walter Huf <hufman@gmail.com>
Date: Tue, 15 Nov 2016 13:43:16 -0800
Message-ID: <CAFfisSyqUcPG9GEhzQri1zzoEmMc=yHtz=n=NEnEPoC03apgYA@mail.gmail.com>
Subject: Re: Patch: Improve HTTP time by sending Connection:close
To: grub-devel@gnu.org
Cc: arvidjaar@gmail.com, Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary=001a1137ad521c410705415dd84e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Nov 2016 21:43:22 -0000

--001a1137ad521c410705415dd84e
Content-Type: text/plain; charset=UTF-8

GRUB has a bug where it waits a minimum of 400ms for every file it fetches
over HTTP, unless the server serves it with Transfer-Encoding:chunked or
the file just happens to be split into 20 TCP packets. When using
pxeboot.img built with just pxe and http module (following instructions
from https://www.gnu.org/software/grub/manual/html_node/Network.html), this
causes an initial text menu to take about 7 seconds to load with all the
modules being dynamically fetched.
The SOB (statement of benefit?) of this patch is to fix this bug with the
smallest change to existing data structures and logic.
GRUB specifically checks for existing connections that are attached to file
objects when seeking and closes them. New file requests don't have any
sockets attached, and so it always opens a new connection to fetch new
files. Adding the Connection:close header does not reduce performance.

The alternate patch on that bug ticket is a larger change, involving
changing a (module-internal) data structure. I was also less sure of the
flow of logic in http_receive(), so I did not immediately suggest it. It
seems that the GRUB project is understandably conservative about changes,
so I first provided the change that would have the smallest side-effect.

I couched my phrasing with "I believe" and "I think" because I am not sure
if I've fully understood the 3000+ lines of undocumented C code in net.c,
netbuff.c, http.c, and tcp.c in only one week. I submitted this bug to
bring a performance problem to your attention, and included a possible
patch that fixes it for me, in the hope that someone on the project who is
familiar with this code can review it and offer feedback.

If the suggestion is to instead implement a more complete implementation of
Connection:keepalive, I can try that out and offer a rough patch to improve
that. As a newcomer to this project, I would feel more comfortable
contributing a small change to fix the problem immediately instead of a
large possibly-breaking change.

Thank you!

On Tue, Nov 15, 2016 at 12:44 PM, Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Nov 15, 2016 at 05:30:28PM +0300, Andrei Borzenkov wrote:
> > On Tue, Nov 15, 2016 at 4:21 PM, Daniel Kiper <dkiper@net-space.pl>
> wrote:
> > > On Sat, Nov 12, 2016 at 09:26:17AM -0800, Walter Huf wrote:
> > >> GRUB's HTTP module declares support for HTTP/1.1, which defaults to
> > >> Connection:keepalive. At the end of the content, the server holds the
> TCP
> > >> connection open waiting for the next request.
> > >> It seems that grub_net_poll_cards() is watching for the HTTP module
> to set
> > >
> > > Do you have a feeling or are you sure? I think that we have to be sure
> here.
> > >
> >
> > See http://savannah.gnu.org/bugs/?49531 which has more details.
>
> OK but I think that this should be a part of commit meesage.
>
> > >> net->stall, and otherwise waits the full 400ms GRUB_NET_INTERVAL to
> return
> > >> to processing. However, HTTP module only sets that flag in specific
> > >> conditions:
> > >>
> > >>    - parse_line detects that we are at the end of downloading a
> chunked
> > >>    Transfer-Encoding
> > >>    - http_err detects a problem with the underlying TCP connection
> > >>    - http_receive has queued 20 netbuffer packets for processing
> > >>
> > >> If the file is small and takes less than 20 packets, and the server
> is not
> > >> using chunked encoding, grub_net_poll_cards() will wait the full 400ms
> > >> before continuing to process and finish the file download.
> > >>
> > >> This patch sets Connection:close, which will tell the server to close
> the
> > >> connection as soon as it has finished sending the file. GRUB closes
> any
> > >> connections that are left open (in http_seek), so it does not change
> > >
> > > Why in http_seek? Is it correct or not?
> > >
> > >> performance. When the server disconnects, I think it triggers
> http_err and
> > >
> > > "I think" is too soft. You have to be sure here.
> > >
> > >> then quits out of grub_net_poll_cards early.
> > >
> > > Lack of SOB.
> > >
> >
> > I must have missed it. Is it now required?
>
> No (probably it should be sooner or later but we have to discuss this
> issue separetly), however, nice to have.
>
> > > Have you tested this patch with large/huge number of files to
> transfer? I have
> > > a feeling that it can slowdown whole transfer in such cases due to
> number of
> > > connects/disconnects. Maybe this feature should be conditional thing.
> > >
> >
> > Currently grub will always establish new connection in http_open ->
> > http_establish, so it should not change anything from grub PoV, but
> > reduce amount of lingering connections on server. But I would really
> > like to explore another patch in above bug report - gracefully close
> > connection when we finished receive data. That said, this one does not
>
> Looking (shortly) at problem description I am not sure that it will fix
> the issue. Though I am not convinced that we should play with keep alive
> too. Hence, better/nicer solution is appreciated.
>
> Daniel
>

--001a1137ad521c410705415dd84e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">GRUB has a bug where it waits a minimum of 400ms for every=
 file it fetches over HTTP, unless the server serves it with Transfer-Encod=
ing:chunked or the file just happens to be split into 20 TCP packets. When =
using pxeboot.img built with just pxe and http module (following instructio=
ns from <a href=3D"https://www.gnu.org/software/grub/manual/html_node/Netwo=
rk.html">https://www.gnu.org/software/grub/manual/html_node/Network.html</a=
>), this causes an initial text menu to take about 7 seconds to load with a=
ll the modules being dynamically fetched.<div>The SOB (statement of benefit=
?) of this patch is to fix this bug with the smallest change to existing da=
ta structures and logic.</div><div>GRUB specifically checks for existing co=
nnections that are attached to file objects when seeking and closes them. N=
ew file requests don&#39;t have any sockets attached, and so it always open=
s a new connection to fetch new files. Adding the Connection:close header d=
oes not reduce performance.</div><div><br></div><div>The alternate patch on=
 that bug ticket is a larger change, involving changing a (module-internal)=
 data structure. I was also less sure of the flow of logic in http_receive(=
), so I did not immediately suggest it. It seems that the GRUB project is u=
nderstandably conservative about changes, so I first provided the change th=
at would have the smallest side-effect.</div><div><br></div><div>I couched =
my phrasing with &quot;I believe&quot; and &quot;I think&quot; because I am=
 not sure if I&#39;ve fully understood the 3000+ lines of undocumented C co=
de in net.c, netbuff.c, http.c, and tcp.c in only one week. I submitted thi=
s bug to bring a performance problem to your attention, and included a poss=
ible patch that fixes it for me, in the hope that someone on the project wh=
o is familiar with this code can review it and offer feedback.</div><div><b=
r></div><div>If the suggestion is to instead implement a more complete impl=
ementation of Connection:keepalive, I can try that out and offer a rough pa=
tch to improve that. As a newcomer to this project, I would feel more comfo=
rtable contributing a small change to fix the problem immediately instead o=
f a large possibly-breaking change.</div><div><br></div><div>Thank you!</di=
v></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Tue, N=
ov 15, 2016 at 12:44 PM, Daniel Kiper <span dir=3D"ltr">&lt;<a href=3D"mail=
to:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;</span=
> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex"><span class=3D"">On Tue, Nov 15,=
 2016 at 05:30:28PM +0300, Andrei Borzenkov wrote:<br>
&gt; On Tue, Nov 15, 2016 at 4:21 PM, Daniel Kiper &lt;<a href=3D"mailto:dk=
iper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt; &gt; On Sat, Nov 12, 2016 at 09:26:17AM -0800, Walter Huf wrote:<br>
&gt; &gt;&gt; GRUB&#39;s HTTP module declares support for HTTP/1.1, which d=
efaults to<br>
&gt; &gt;&gt; Connection:keepalive. At the end of the content, the server h=
olds the TCP<br>
&gt; &gt;&gt; connection open waiting for the next request.<br>
&gt; &gt;&gt; It seems that grub_net_poll_cards() is watching for the HTTP =
module to set<br>
&gt; &gt;<br>
&gt; &gt; Do you have a feeling or are you sure? I think that we have to be=
 sure here.<br>
&gt; &gt;<br>
&gt;<br>
&gt; See <a href=3D"http://savannah.gnu.org/bugs/?49531" rel=3D"noreferrer"=
 target=3D"_blank">http://savannah.gnu.org/bugs/?<wbr>49531</a> which has m=
ore details.<br>
<br>
</span>OK but I think that this should be a part of commit meesage.<br>
<span class=3D""><br>
&gt; &gt;&gt; net-&gt;stall, and otherwise waits the full 400ms GRUB_NET_IN=
TERVAL to return<br>
&gt; &gt;&gt; to processing. However, HTTP module only sets that flag in sp=
ecific<br>
&gt; &gt;&gt; conditions:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 - parse_line detects that we are at the end of d=
ownloading a chunked<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 Transfer-Encoding<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 - http_err detects a problem with the underlying=
 TCP connection<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 - http_receive has queued 20 netbuffer packets f=
or processing<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; If the file is small and takes less than 20 packets, and the =
server is not<br>
&gt; &gt;&gt; using chunked encoding, grub_net_poll_cards() will wait the f=
ull 400ms<br>
&gt; &gt;&gt; before continuing to process and finish the file download.<br=
>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; This patch sets Connection:close, which will tell the server =
to close the<br>
&gt; &gt;&gt; connection as soon as it has finished sending the file. GRUB =
closes any<br>
&gt; &gt;&gt; connections that are left open (in http_seek), so it does not=
 change<br>
&gt; &gt;<br>
&gt; &gt; Why in http_seek? Is it correct or not?<br>
&gt; &gt;<br>
&gt; &gt;&gt; performance. When the server disconnects, I think it triggers=
 http_err and<br>
&gt; &gt;<br>
&gt; &gt; &quot;I think&quot; is too soft. You have to be sure here.<br>
&gt; &gt;<br>
&gt; &gt;&gt; then quits out of grub_net_poll_cards early.<br>
&gt; &gt;<br>
&gt; &gt; Lack of SOB.<br>
&gt; &gt;<br>
&gt;<br>
&gt; I must have missed it. Is it now required?<br>
<br>
</span>No (probably it should be sooner or later but we have to discuss thi=
s<br>
issue separetly), however, nice to have.<br>
<span class=3D""><br>
&gt; &gt; Have you tested this patch with large/huge number of files to tra=
nsfer? I have<br>
&gt; &gt; a feeling that it can slowdown whole transfer in such cases due t=
o number of<br>
&gt; &gt; connects/disconnects. Maybe this feature should be conditional th=
ing.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Currently grub will always establish new connection in http_open -&gt;=
<br>
&gt; http_establish, so it should not change anything from grub PoV, but<br=
>
&gt; reduce amount of lingering connections on server. But I would really<b=
r>
&gt; like to explore another patch in above bug report - gracefully close<b=
r>
&gt; connection when we finished receive data. That said, this one does not=
<br>
<br>
</span>Looking (shortly) at problem description I am not sure that it will =
fix<br>
the issue. Though I am not convinced that we should play with keep alive<br=
>
too. Hence, better/nicer solution is appreciated.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
Daniel<br>
</font></span></blockquote></div><br></div>

--001a1137ad521c410705415dd84e--

