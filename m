Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JR1ux-0001CG-Fa
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2008 04:04:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JR1uv-0001Ao-G3
	for grub-devel@gnu.org; Mon, 18 Feb 2008 04:04:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JR1ut-00019p-Uk
	for grub-devel@gnu.org; Mon, 18 Feb 2008 04:04:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JR1ut-00019Z-OF
	for grub-devel@gnu.org; Mon, 18 Feb 2008 04:04:03 -0500
Received: from wa-out-1112.google.com ([209.85.146.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tsahmarco@gmail.com>) id 1JR1ut-0005Q4-6j
	for grub-devel@gnu.org; Mon, 18 Feb 2008 04:04:03 -0500
Received: by wa-out-1112.google.com with SMTP id k34so2953456wah.10
	for <grub-devel@gnu.org>; Mon, 18 Feb 2008 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=sYLi5zgor2dAQMSuTl4Gg7hDS/HzIPaSSkkCULUYITI=;
	b=a9ZHKJj68tVIPQ8eYpMjaMatuFGSEWBB67SjK/VFn5ZFjOYzDQM5K7bpD66mfMX5o+1+cZKt7z3ALRN7ggYI+2cyV4KFgQhFWsyTw/1q3ioJj4guzUamuo8X2eo9hkf4lpWVl2lhNpdBjoX3+msuhVfmY4toyYHstWiFIiU/+3o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=fQEPUwrFqbDtXtzIUc0nEE5Lc9Vg/KKwh7ld8Y7Mzly+U8h08EDF+R6N0zQuL+S2+MIB8uZVF0tjS8PFdgdzFUKnWqA85DRDjzBxryJRyuWpGR9QWB/q80ZyX1JBxOyMhmeE6fSVTVZDLOaLt5+XFfy7Y2f2HZuqLudsmwpxpl8=
Received: by 10.115.49.16 with SMTP id b16mr6579664wak.65.1203325441237;
	Mon, 18 Feb 2008 01:04:01 -0800 (PST)
Received: by 10.114.195.18 with HTTP; Mon, 18 Feb 2008 01:04:01 -0800 (PST)
Message-ID: <23dcc150802180104r798d7daeuc58193b0314d7412@mail.gmail.com>
Date: Mon, 18 Feb 2008 11:04:01 +0200
From: "tsah marco" <tsahmarco@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080217133107.GA15576@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8291_5632660.1203325441229"
References: <47ACA35C.6080803@t-online.de> <20080208231411.GC17287@thorin>
	<47ACE69B.7070101@t-online.de> <47ADDD07.3080203@t-online.de>
	<20080209215923.GA25086@thorin> <1202598270.2418.6.camel@dv>
	<47AEFF8C.6090505@t-online.de> <20080210151412.GA7404@thorin>
	<47B61311.90005@t-online.de> <20080217133107.GA15576@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Mon, 18 Feb 2008 09:04:05 -0000

------=_Part_8291_5632660.1203325441229
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi Robert and Frankie,

I would like to understand is it possible to install grub on usb?
 i  would like to do rescue disk,

and what are the steps you have done in-order to install grub in the usb,

What grub version did you used?
any code change in this version ?

i am working on suse 10.3 and fedora 7 linux dist

thanks Tsah



On Feb 17, 2008 3:31 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Fri, Feb 15, 2008 at 11:32:49PM +0100, Christian Franke wrote:
> > >
> > >I don't think it is really practical to support USB drives in
> > >grub-mkrescue.
> > >You'd have to require root permissions, which IMO beats the point of
> having
> > >a separate script from grub-install in first place.
> >
> > It may be useful to create small rescue images which can be later put o=
n
> > USB key with dd.
> > (BTW: The "floppy" image actually boots from USB at least on one of my
> > PC. It appears as hd0).
>
> Yes, but how different would those be from floppy output?  As you point
> out,
> floppy images work as well.
>
> Besides, dd'ing a grub image to that stick would render the rest of the
> device
> useless for filesystem data.
>
> > The patch also adds a --joliet option, useful to access the long file
> > names on Windows (which has no RR support).
>
> Is there any drawback in using --joliet ?  If not, I think it's better to
> do
> it by default to avoid "option creep".
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Tsah
Marco
Cel - 972-54-5414357
Home - 972-774240642
Fax - 972-77-4240642

------=_Part_8291_5632660.1203325441229
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div>Hi Robert and Frankie,</div>
<div>&nbsp;</div>
<div>I would like to understand is it possible to install grub on usb?</div=
>
<div>
<div>i&nbsp; would like to do rescue disk,</div>
<div>&nbsp;</div></div>
<div>and what are the steps you have done in-order to install grub in the u=
sb,</div>
<div>&nbsp;</div>
<div>What grub version did you used?</div>
<div>any code change in this version ?</div>
<div>&nbsp;</div>
<div>i&nbsp;am working on&nbsp;suse 10.3 and fedora 7 linux dist</div>
<div>&nbsp;</div>
<div>thanks Tsah</div>
<div><br><br>&nbsp;</div>
<div class=3D"gmail_quote">On Feb 17, 2008 3:31 PM, Robert Millan &lt;<a hr=
ef=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">On Fri, Feb 15, 2008 at 11:32:49=
PM +0100, Christian Franke wrote:<br>&gt; &gt;<br>&gt; &gt;I don&#39;t thin=
k it is really practical to support USB drives in<br>
&gt; &gt;grub-mkrescue.<br>&gt; &gt;You&#39;d have to require root permissi=
ons, which IMO beats the point of having<br>&gt; &gt;a separate script from=
 grub-install in first place.<br>&gt;<br>&gt; It may be useful to create sm=
all rescue images which can be later put on<br>
&gt; USB key with dd.<br>&gt; (BTW: The &quot;floppy&quot; image actually b=
oots from USB at least on one of my<br>&gt; PC. It appears as hd0).<br><br>=
Yes, but how different would those be from floppy output? &nbsp;As you poin=
t out,<br>
floppy images work as well.<br><br>Besides, dd&#39;ing a grub image to that=
 stick would render the rest of the device<br>useless for filesystem data.<=
br><br>&gt; The patch also adds a --joliet option, useful to access the lon=
g file<br>
&gt; names on Windows (which has no RR support).<br><br>Is there any drawba=
ck in using --joliet ? &nbsp;If not, I think it&#39;s better to do<br>it by=
 default to avoid &quot;option creep&quot;.<br><br>--<br>Robert Millan<br><=
br>
&lt;GPLv2&gt; I know my rights; I want my phone call!<br>&lt;DRM&gt; What u=
se is a phone call=85 if you are unable to speak?<br>(as seen on /.)<br><br=
><br>_______________________________________________<br>Grub-devel mailing =
list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"=
http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">http://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br><br=
 clear=3D"all">
<br>-- <br>Tsah<br>Marco<br>Cel - 972-54-5414357<br>Home - 972-774240642<br=
>Fax - 972-77-4240642=20

------=_Part_8291_5632660.1203325441229--


