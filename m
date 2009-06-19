Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHgtg-0001oK-1R
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 12:25:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHgte-0001mF-8s
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:24:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHgtZ-0001dV-4n
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:24:57 -0400
Received: from [199.232.76.173] (port=59523 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHgtY-0001d5-U2
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:24:52 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:61897)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHgtY-0006H4-Cc
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:24:52 -0400
Received: by bwz12 with SMTP id 12so423951bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 09:24:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=5zlW+OhR6Yf43FhCCubQCzwnoYrDdFZ0bKkFIp2s/0A=;
	b=vJwzL2ylFicP9XI9nYsV8QgqakY1Rf6PsLZlEfiG0eJ1QbXW0A+jIkxtHyrn5tyUrY
	7Yu//SX5mxDBf6YI3o3y7jwTGxC3nFx/uCCGzb5+jh2xh4/jr1S/D9ajezSPhXWQCxdg
	89vXCITI8CheBs6N6SdUOmey1pIJQk2cg3XXE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	b=wQRRgtdQmtTOspdfCiCwp4HR2W+984kMuP0FRB5Dlt6SX0dqfFltfSHuFfYIbIexR1
	vpgfg3+VJ5l8n9/guzYcz7QPmfzeWdRR9CjhIUloaWP2WuejzlJZsAzeTkDPArOHFKh7
	arHJGzE+rbq6Gad5LJO/ebNmzZEeBwV7+DMls=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr2752904bkh.39.1245428691213; Fri, 
	19 Jun 2009 09:24:51 -0700 (PDT)
In-Reply-To: <1245428129.2820.20.camel@mj>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890906182308i67d33260w7e5c6ea71ab3c44c@mail.gmail.com>
	<d7ead6de0906190453y7e5754cdm32f1931495afc56a@mail.gmail.com>
	<1245428129.2820.20.camel@mj>
Date: Fri, 19 Jun 2009 18:24:51 +0200
Message-ID: <d7ead6de0906190924m4f9ae946gb2fe3647ff2a20ae@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5bf1cbb9f1b046cb5f622
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Bean <bean123ch@gmail.com>
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Fri, 19 Jun 2009 16:24:59 -0000

--001636c5bf1cbb9f1b046cb5f622
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, Jun 19, 2009 at 6:15 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Fri, 2009-06-19 at 13:53 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
> >  Attached to this e-mail and on my personal git repository in branch
> > bless the rediff. I was thinking of adding ppc mac support but haven't
> > done it yet I think we can incorporate apple intel support without the
> > ppc counterpart yet. Does anyone object?
>
> I don't see how PowerPC support would be different.  It's a filesystem
> issue.  Actually, on PowerPC blessing on HFS (not on HFS+) would be
> needed.
>
You need to set file type to tbxi on PowerPC. On HFS+ there are 2 relevant
entries: blessed directory and blessed file. On EFI it works like:
first tries blessed file if it's missing it tries (blessed
directory)/boot.efi
On PowerPC it searches for the first file of type tbxi in blessed directory

>
> I think it would be better to name the command "hfsbless".  The way, HFS
> support could be added to the same command later.

I'm ok with renaming

>
>
> Adding commands/hfspbless.c to grub_emu_SOURCES only on i386-pc seems
> inconsistent.  Either it should be added everywhere or nowhere.  I think
> we need a build system reorganization to allow grub_emu_SOURCES to be
> mostly platform independent.
>
I completely agree. Bean was interested in doing so. Bean: what's your
status?

>
> The spacing change in conf/i386-pc.rmk is unnecessary.
>
> "(void) mod;" is unnecessary.
>
> fs/hfsplus.c should include grub/hfsplus.h or it won't compile.
>
> In find_inode(), the core start with
>
> if(! info->inodeset)
>  return 0;
>
> It's both faster and more readable.
>
> Please run hfspbless.c through indent.  It would fix such things as
>
> (fs->dir) (dev, *path == 0 ?"/":path, find_inode);
>
Thank you for these comments. I'll fix it as soon as I finish the build
system additions I promised Carles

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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5bf1cbb9f1b046cb5f622
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 6:15 PM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">On Fri, 2009-06-19 at 13:53 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
<br>
&gt; =A0Attached to this e-mail and on my personal git repository in branch=
<br>
&gt; bless the rediff. I was thinking of adding ppc mac support but haven&#=
39;t<br>
&gt; done it yet I think we can incorporate apple intel support without the=
<br>
&gt; ppc counterpart yet. Does anyone object?<br>
<br>
</div>I don&#39;t see how PowerPC support would be different. =A0It&#39;s a=
 filesystem<br>
issue. =A0Actually, on PowerPC blessing on HFS (not on HFS+) would be<br>
needed.<br>
</blockquote><div>You need to set file type to tbxi on PowerPC. On HFS+ the=
re are 2 relevant entries: blessed directory and blessed file. On EFI it wo=
rks like:<br>first tries blessed file if it&#39;s missing it tries (blessed=
 directory)/boot.efi<br>
On PowerPC it searches for the first file of type tbxi in blessed directory=
<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid=
 rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
I think it would be better to name the command &quot;hfsbless&quot;. =A0The=
 way, HFS<br>
support could be added to the same command later.</blockquote><div>I&#39;m =
ok with renaming <br></div><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<br>
<br>
Adding commands/hfspbless.c to grub_emu_SOURCES only on i386-pc seems<br>
inconsistent. =A0Either it should be added everywhere or nowhere. =A0I thin=
k<br>
we need a build system reorganization to allow grub_emu_SOURCES to be<br>
mostly platform independent.<br>
</blockquote><div>I completely agree. Bean was interested in doing so. Bean=
: what&#39;s your status? <br></div><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
<br>
The spacing change in conf/i386-pc.rmk is unnecessary.<br>
<br>
&quot;(void) mod;&quot; is unnecessary.<br>
<br>
fs/hfsplus.c should include grub/hfsplus.h or it won&#39;t compile.<br>
<br>
In find_inode(), the core start with<br>
<br>
if(! info-&gt;inodeset)<br>
 =A0return 0;<br>
<br>
It&#39;s both faster and more readable.<br>
<br>
Please run hfspbless.c through indent. =A0It would fix such things as<br>
<br>
(fs-&gt;dir) (dev, *path =3D=3D 0 ?&quot;/&quot;:path, find_inode);<br>
</blockquote><div>Thank you for these comments. I&#39;ll fix it as soon as =
I finish the build system additions I promised Carles <br></div><blockquote=
 class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); =
margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
--<br>
Regards,<br>
<font color=3D"#888888">Pavel Roskin<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--001636c5bf1cbb9f1b046cb5f622--


