Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gn2SD-0007e7-FR
	for mharc-grub-devel@gnu.org; Wed, 22 Nov 2006 19:28:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gn2SC-0007dy-7a
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:28:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gn2SB-0007dl-L5
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:28:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gn2SB-0007di-IG
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:28:35 -0500
Received: from [64.233.182.185] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gn2SB-0002Tf-Au
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:28:35 -0500
Received: by nf-out-0910.google.com with SMTP id d4so719366nfe
	for <grub-devel@gnu.org>; Wed, 22 Nov 2006 16:28:34 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=LXVKn4S4lpfEaGse4R8NYOHQU5+WFmBO5ABYEIg2FmKJ7GD7rvceRCfcBQQz0lb1VtTuemQzhcoTNISz4BYCpPLDSYGLSsB//BRHq9JeWHY6J2l8HS73BSx2FsyVVEoKKqd3hTLkW5sn9SBs9fN3rsKDHfcoSvHfa0XgtEh5yQ4=
Received: by 10.48.80.8 with SMTP id d8mr3220499nfb.1164241713848;
	Wed, 22 Nov 2006 16:28:33 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Wed, 22 Nov 2006 16:28:33 -0800 (PST)
Message-ID: <212696550611221628y47dd086cn41a04cd7c3141a9e@mail.gmail.com>
Date: Thu, 23 Nov 2006 08:28:33 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1164125776.29331.22.camel@basalt>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_21724_33169104.1164241713814"
References: <212696550611181942ja737a24uf938c5553fae2b63@mail.gmail.com>
	<1164049811.32262.42.camel@basalt>
	<212696550611210127t2d4a9265i9127a2f4089a9d42@mail.gmail.com>
	<1164125776.29331.22.camel@basalt>
Subject: Re: why I can't build grub under the ubuntu 6.10? Here is the log
	file.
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
X-List-Received-Date: Thu, 23 Nov 2006 00:28:36 -0000

------=_Part_21724_33169104.1164241713814
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

it is in the same directory with configure.
just in the grub directory.
I run ./configure in this directory.

On 11/22/06, Hollis Blanchard <hollis@penguinppc.org> wrote:
>
> It is in the top level source directory, next to "configure".
>
> -Hollis
>
> On Tue, 2006-11-21 at 17:27 +0800, zhihang wang wrote:
> > what is autogen.sh?
> > Where can I download it?
> >
> > On 11/21/06, Hollis Blanchard <hollis@penguinppc.org> wrote:
> >         On Sat, 2006-11-18 at 22:42 -0500, zhihang wang wrote:
> >         >
> >         > configure:2132: checking for C compiler default output file
> >         name
> >         > configure:2135: gcc    conftest.c  >&5
> >         > as: unrecognized option `--32'
> >
> >         This seems to be the problem. I cannot see anything in GRUB
> >         that uses
> >         this (invalid) switch, so I wonder where it could come from.
> >
> >         Does running "autogen.sh" fix it?
> >
> >         -Hollis
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Best Regards
zhihang wang

------=_Part_21724_33169104.1164241713814
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

it is in the same directory with configure.<br>just in the grub directory.<br>I run ./configure in this directory.<br><br><div><span class="gmail_quote">On 11/22/06, <b class="gmail_sendername">Hollis Blanchard</b> &lt;<a href="mailto:hollis@penguinppc.org">
hollis@penguinppc.org</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">It is in the top level source directory, next to &quot;configure&quot;.
<br><br>-Hollis<br><br>On Tue, 2006-11-21 at 17:27 +0800, zhihang wang wrote:<br>&gt; what is autogen.sh?<br>&gt; Where can I download it?<br>&gt;<br>&gt; On 11/21/06, Hollis Blanchard &lt;<a href="mailto:hollis@penguinppc.org">
hollis@penguinppc.org</a>&gt; wrote:<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; On Sat, 2006-11-18 at 22:42 -0500, zhihang wang wrote:<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &gt; configure:2132: checking for C compiler default output file<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; name
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &gt; configure:2135: gcc&nbsp;&nbsp;&nbsp;&nbsp;conftest.c&nbsp;&nbsp;&gt;&amp;5<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &gt; as: unrecognized option `--32'<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; This seems to be the problem. I cannot see anything in GRUB<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; that uses
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; this (invalid) switch, so I wonder where it could come from.<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Does running &quot;autogen.sh&quot; fix it?<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -Hollis<br><br><br><br><br><br>_______________________________________________
<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote>
</div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_21724_33169104.1164241713814--


