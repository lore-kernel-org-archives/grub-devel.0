Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJpX9-00013y-L1
	for mharc-grub-devel@gnu.org; Mon, 05 Jan 2009 08:30:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJpX7-00013X-PW
	for grub-devel@gnu.org; Mon, 05 Jan 2009 08:30:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJpX6-000132-J2
	for grub-devel@gnu.org; Mon, 05 Jan 2009 08:30:17 -0500
Received: from [199.232.76.173] (port=52096 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJpX6-00012y-DC
	for grub-devel@gnu.org; Mon, 05 Jan 2009 08:30:16 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:52860)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJpX5-0000EL-Qn
	for grub-devel@gnu.org; Mon, 05 Jan 2009 08:30:16 -0500
Received: by bwz5 with SMTP id 5so16310768bwz.18
	for <grub-devel@gnu.org>; Mon, 05 Jan 2009 05:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:cc:in-reply-to:mime-version:content-type:references;
	bh=67izFmjFYVF7QT1+zKL0RLyz1ocb5eedR7ie/JspBcI=;
	b=TDlO42A4Ll7GA/ka6pg47+sHbnyw0A07oUQf1lhdE/+OjCofNNQQO767Z7Hl7DEciY
	kAAjvgF2H82L1/s9EMSXiHWKapsDp0d3c6vBQ5Oz2gU5Bs+C1kLBM2jwf56RTC6EGF9o
	//7z1iQyMil5055rTgHyeLNOqoy98sjhilsos=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:cc:in-reply-to:mime-version
	:content-type:references;
	b=seJQiwOWArhsjRztnvUIsXcuk+CHeLNvscvovqrzbQVdtqxizhZ2KsUAYdY6KA8QMy
	p6bJL92fnLuqnkfnA/2h/YrU93hObqe2L713k7PnaP+6wjl8NI3zY3UiEmrs9gZNoTgi
	07Nyd3T3/OxL2XZDqjMyUM680mJnQPCj7B7b0=
Received: by 10.103.214.8 with SMTP id r8mr7375637muq.6.1231162147425;
	Mon, 05 Jan 2009 05:29:07 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Mon, 5 Jan 2009 05:29:07 -0800 (PST)
Message-ID: <9f50a7a00901050529x36983759l617227ce3e501ef0@mail.gmail.com>
Date: Mon, 5 Jan 2009 07:29:07 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "Colin D Bennett" <colin@gibibit.com>
In-Reply-To: <20090104235949.7129e59f@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_157782_17302152.1231162147418"
References: <20080901092753.3918cf73@gamma.lan> <493ADE06.7080001@nic.fi>
	<20081222091443.7280e623@gibibit.com> <49513053.20207@nic.fi>
	<20081223171711.15128818@gibibit.com> <4956C98F.3030006@nic.fi>
	<9f50a7a00901021444j486addd5he087dd8896afdf87@mail.gmail.com>
	<20090103084552.39b4312e@gibibit.com>
	<9f50a7a00901042105p1f1b7e8ep83b9c1b36775c033@mail.gmail.com>
	<20090104235949.7129e59f@gibibit.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Mon, 05 Jan 2009 13:30:18 -0000

------=_Part_157782_17302152.1231162147418
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I think if it's not too much work it would be worth a try. The thing I see
is often times we think something is temporary and that ends up being a long
time. So having something that works with gcj would be better.

                          Thanks,
                                    Jerone

On Mon, Jan 5, 2009 at 1:59 AM, Colin D Bennett <colin@gibibit.com> wrote:

> On Sun, 4 Jan 2009 23:05:40 -0600
> "Jerone Young" <jerone@gmail.com> wrote:
>
> > File util/fonttool/src/org/gnu/grub/fonttool/PFF2Loader.java didn't
> > make it into the repository.
> >
> >               Jerone
>
> Oops!  You're right; my patch is irrelevant since PFF2Loader.java is
> used only for the 'Viewer' tools, which Vesa decided not to include.
> I had not yet synced with GRUB SVN since Vesa checked in the font
> utilities, so I was working with my own feature branch.
>
> Never mind, then.  I can still do a temporary hack to support building
> the font converter tool with gcj.  I made this work in my shell script,
> and though I think doing it properly would require some autotools
> magic, I could add a quick-and-dirty target to a makefile to build
> using gcj.  Should I try to do this?
>
> Regards,
> Colin
>
>
> > On Sat, Jan 3, 2009 at 10:45 AM, Colin D Bennett <colin@gibibit.com>
> > wrote:
> >
> > > On Fri, 2 Jan 2009 16:44:49 -0600
> > > "Jerone Young" <jerone@gmail.com> wrote:
> > >
> > > > I just paid attention to this (sorry). So everything seems fine.
> > > > But the dependency on  a proprietary java stack  to generate
> > > > fonts isn't good. Does it happen to work with gcc java ?
> > >
> > > The font tool does work with gcj (gcc's Java compiler).  I just had
> > > to make a trivial change (see attached) since gcj 4.3.2 does not yet
> > > implement the String(byte[], Charset) constructor.
> > >
> > > Regards,
> > > Colin
> > >
>

------=_Part_157782_17302152.1231162147418
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I think if it&#39;s not too much work it would be worth a try. The thing I see is often times we think something is temporary and that ends up being a long time. So having something that works with gcj would be better.<br>
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Thanks,<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Jerone<br><br><div class="gmail_quote">On Mon, Jan 5, 2009 at 1:59 AM, Colin D Bennett <span dir="ltr">&lt;<a href="mailto:colin@gibibit.com">colin@gibibit.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Sun, 4 Jan 2009 23:05:40 -0600<br>
<div class="Ih2E3d">&quot;Jerone Young&quot; &lt;<a href="mailto:jerone@gmail.com">jerone@gmail.com</a>&gt; wrote:<br>
<br>
</div><div class="Ih2E3d">&gt; File util/fonttool/src/org/gnu/grub/fonttool/PFF2Loader.java didn&#39;t<br>
&gt; make it into the repository.<br>
&gt;<br>
&gt; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Jerone<br>
<br>
</div>Oops! &nbsp;You&#39;re right; my patch is irrelevant since PFF2Loader.java is<br>
used only for the &#39;Viewer&#39; tools, which Vesa decided not to include.<br>
I had not yet synced with GRUB SVN since Vesa checked in the font<br>
utilities, so I was working with my own feature branch.<br>
<br>
Never mind, then. &nbsp;I can still do a temporary hack to support building<br>
the font converter tool with gcj. &nbsp;I made this work in my shell script,<br>
and though I think doing it properly would require some autotools<br>
magic, I could add a quick-and-dirty target to a makefile to build<br>
using gcj. &nbsp;Should I try to do this?<br>
<br>
Regards,<br>
<font color="#888888">Colin<br>
</font><div><div></div><div class="Wj3C7c"><br>
<br>
&gt; On Sat, Jan 3, 2009 at 10:45 AM, Colin D Bennett &lt;<a href="mailto:colin@gibibit.com">colin@gibibit.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt; &gt; On Fri, 2 Jan 2009 16:44:49 -0600<br>
&gt; &gt; &quot;Jerone Young&quot; &lt;<a href="mailto:jerone@gmail.com">jerone@gmail.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; I just paid attention to this (sorry). So everything seems fine.<br>
&gt; &gt; &gt; But the dependency on &nbsp;a proprietary java stack &nbsp;to generate<br>
&gt; &gt; &gt; fonts isn&#39;t good. Does it happen to work with gcc java ?<br>
&gt; &gt;<br>
&gt; &gt; The font tool does work with gcj (gcc&#39;s Java compiler). &nbsp;I just had<br>
&gt; &gt; to make a trivial change (see attached) since gcj 4.3.2 does not yet<br>
&gt; &gt; implement the String(byte[], Charset) constructor.<br>
&gt; &gt;<br>
&gt; &gt; Regards,<br>
&gt; &gt; Colin<br>
&gt; &gt;<br>
</div></div></blockquote></div><br>

------=_Part_157782_17302152.1231162147418--


