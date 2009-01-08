Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKl4R-0001yx-7C
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 21:56:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKl4P-0001xc-DW
	for grub-devel@gnu.org; Wed, 07 Jan 2009 21:56:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKl4O-0001wi-Kr
	for grub-devel@gnu.org; Wed, 07 Jan 2009 21:56:28 -0500
Received: from [199.232.76.173] (port=46921 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKl4O-0001wc-HF
	for grub-devel@gnu.org; Wed, 07 Jan 2009 21:56:28 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:48720)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LKl4N-0006Lx-Uf
	for grub-devel@gnu.org; Wed, 07 Jan 2009 21:56:28 -0500
Received: by bwz5 with SMTP id 5so19117041bwz.18
	for <grub-devel@gnu.org>; Wed, 07 Jan 2009 18:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=fODxXZnIbsiTnbF64xyTYQ4G5vSCy9J0giRRo0LK5yo=;
	b=mlcGrqMSahNnUJ7ty+05EW0/DNXUfGLCGlYwmYQkU7U4hPkTyQgRtosd+RgjZVomiM
	nKGKRLmviHOj/iKAeLsK32ELGm251iLJBc/h0plAUv3fCfgIHERp2n9yz+shllhRoOai
	vI1s1au8baW+WBO9mcBF07cG7pJlmfjAuh2JA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=Iv2XiwcL9MZowp3LDg8Oh1ijoOJ4pS0AZ2JDRwTpfkwib+W8zbYJdgQk+V5Q24ubwK
	1rdIrzKzz2pHVFt3ESaD8QJTGsVRLjRRRByu0Uvx9waSrpC96Uue/Zihv6vBMnhd2uJj
	LCVf7VRIceHrOksREcsmwObM2/w38dEUxuKn8=
Received: by 10.103.239.10 with SMTP id q10mr8569957mur.67.1231383385464;
	Wed, 07 Jan 2009 18:56:25 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Wed, 7 Jan 2009 18:56:25 -0800 (PST)
Message-ID: <9f50a7a00901071856x316b300fx94351476a22dd6a6@mail.gmail.com>
Date: Wed, 7 Jan 2009 20:56:25 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20090106090416.24e96e30@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8311_5904027.1231383385453"
References: <ca0f59980901060607w1a2bfbei4b4951ad594b57ad@mail.gmail.com>
	<49636827.8050303@nic.fi> <20090106090416.24e96e30@gibibit.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Converter for the new font engine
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
X-List-Received-Date: Thu, 08 Jan 2009 02:56:29 -0000

------=_Part_8311_5904027.1231383385453
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Collin does your java converter need to stay in the repo now that
grub-mkfont is there? Any benefits to it over grub-mkfont?

On Tue, Jan 6, 2009 at 11:04 AM, Colin D Bennett <colin@gibibit.com> wrote:

> On Tue, 06 Jan 2009 16:18:15 +0200
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
>
> > Bean wrote:
> > > Hi,
> > >
> > > This patch converts existing font to pf2. It uses the freetype2
> > > library, so it can support most common file format, like bdf,
> > > pcf.gz, ttf, etc.
>
> Wow!  Thanks, Bean.  That is great!
>
> > > Usage: grub-mkfont [OPTIONS] FONT_FILES
> > >
> > > Options:
> > >   -o, --output=3DFILE_NAME    set output file name
> > >   -i, --index=3DN             set font index
> > >   -n, --name=3DS              set font name
> > >   -s, --size=3DN              set font size
> > >   -d, --desc=3DN              set font descent
> > >   -b, --bold                convert to bold font
> > >   -a, --auto-hint           enable autohint
> > >   --no-bitmap               don't use bitmap glyth
> > >   -h, --help                display this message and exit
> > >   -V, --version             print version information and exit
> > >   -v, --verbose             print verbose message
> >
> > Whoa... that was fast. I hope Colin didn't start yet with his
> > implementation.
>
> Nope, I didn't.  And I guess I won't bother making the Java converter
> build with gcj in the GRUB makefile.
>
> Regards,
> Colin
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

------=_Part_8311_5904027.1231383385453
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Collin does your java converter need to stay in the repo now that grub-mkfo=
nt is there? Any benefits to it over grub-mkfont?<br><br><div class=3D"gmai=
l_quote">On Tue, Jan 6, 2009 at 11:04 AM, Colin D Bennett <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:colin@gibibit.com">colin@gibibit.com</a>&gt;</span> =
wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Tue, 06 Jan 20=
09 16:18:15 +0200<br>
<div class=3D"Ih2E3d">Vesa J=E4=E4skel=E4inen &lt;<a href=3D"mailto:chaac@n=
ic.fi">chaac@nic.fi</a>&gt; wrote:<br>
<br>
</div><div class=3D"Ih2E3d">&gt; Bean wrote:<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; This patch converts existing font to pf2. It uses the freetype2<b=
r>
&gt; &gt; library, so it can support most common file format, like bdf,<br>
&gt; &gt; pcf.gz, ttf, etc.<br>
<br>
</div>Wow! &nbsp;Thanks, Bean. &nbsp;That is great!<br>
<div class=3D"Ih2E3d"><br>
&gt; &gt; Usage: grub-mkfont [OPTIONS] FONT_FILES<br>
&gt; &gt;<br>
&gt; &gt; Options:<br>
&gt; &gt; &nbsp; -o, --output=3DFILE_NAME &nbsp; &nbsp;set output file name=
<br>
&gt; &gt; &nbsp; -i, --index=3DN &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
set font index<br>
&gt; &gt; &nbsp; -n, --name=3DS &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp;set font name<br>
&gt; &gt; &nbsp; -s, --size=3DN &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp;set font size<br>
&gt; &gt; &nbsp; -d, --desc=3DN &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp;set font descent<br>
&gt; &gt; &nbsp; -b, --bold &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp;convert to bold font<br>
&gt; &gt; &nbsp; -a, --auto-hint &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; enable =
autohint<br>
&gt; &gt; &nbsp; --no-bitmap &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; don&#39;t use bitmap glyth<br>
&gt; &gt; &nbsp; -h, --help &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp;display this message and exit<br>
&gt; &gt; &nbsp; -V, --version &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; pr=
int version information and exit<br>
&gt; &gt; &nbsp; -v, --verbose &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; pr=
int verbose message<br>
&gt;<br>
&gt; Whoa... that was fast. I hope Colin didn&#39;t start yet with his<br>
&gt; implementation.<br>
<br>
</div>Nope, I didn&#39;t. &nbsp;And I guess I won&#39;t bother making the J=
ava converter<br>
build with gcj in the GRUB makefile.<br>
<br>
Regards,<br>
<font color=3D"#888888">Colin<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

------=_Part_8311_5904027.1231383385453--


