Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1bcM-0006xJ-CB
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 04:04:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1bcK-0006x2-6o
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:04:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1bcF-0006w5-FF
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:04:51 -0400
Received: from [199.232.76.173] (port=37242 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1bcF-0006w2-8W
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:04:47 -0400
Received: from mail-vw0-f183.google.com ([209.85.212.183]:47821)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1N1bcE-000457-LK
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:04:46 -0400
Received: by vws13 with SMTP id 13so541504vws.14
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 01:04:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Sy1ShLw3fJXros7CE3FOek3YzukCbsJWKuve+gtfxk4=;
	b=JpuLO+E/70NvgjQEcdA4EQRzPxYffjq7Q/1ZDht+T8cszdNppQVvcoiS8WoX71S52d
	m11UwJSitZ719K2nwcTeAFrxCYZ+1qZOSHo3ZpXa9+n7IHA3ct8xU98oI2qQxmOmqetj
	SuntrRlLioPNHfizP3dmgTNJaQD6cOH+vw4Zo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=NY6u4SalRaLSbqnGs7qtuVH/s/WEEsHdKDNk8yO1LN1b31dduGXlQux+KsSp3ZWDT/
	e/PAD9eSTcXOxuFiw3y1VlOhDWQzKX7jRe8DR7DeoqVND2W75pxga8zAyxQcEpK6tLgH
	NdOHA/rR0DILyF7wprsXQPAjTXPO9B2gvaUkM=
MIME-Version: 1.0
Received: by 10.220.127.74 with SMTP id f10mr6554768vcs.83.1256371484935; Sat, 
	24 Oct 2009 01:04:44 -0700 (PDT)
In-Reply-To: <ca0f59980910230031j6bdeb36em1f5422cca6f0d2d5@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910181001m2bd8b87ck11117e8cec06b847@mail.gmail.com>
	<a5d587fb0910201220o677e522bxa277afa6c034998a@mail.gmail.com>
	<ca0f59980910202045l44646f23h511567c3b5d32878@mail.gmail.com>
	<a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
	<ca0f59980910212134y2c4dd2b8pc2527d898ead34a9@mail.gmail.com>
	<a5d587fb0910220041u54517d8cm3af9eeb93b491e01@mail.gmail.com>
	<ca0f59980910220115gfdcdd43sc44a7515f477a390@mail.gmail.com>
	<48f46e890910222259t1c8508b3h413d69020a373f32@mail.gmail.com>
	<ca0f59980910230031j6bdeb36em1f5422cca6f0d2d5@mail.gmail.com>
Date: Sat, 24 Oct 2009 19:04:44 +1100
Message-ID: <48f46e890910240104o47421525o2cb7013a12696dc3@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d26cb810c48e0476a9c885
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sat, 24 Oct 2009 08:04:52 -0000

--0016e6d26cb810c48e0476a9c885
Content-Type: text/plain; charset=ISO-8859-1

I can use grub-mkrescue to create an El Torito image and burn CD which boots
and can run menu. Is that what you mean, or is there a way to boot  direct
from iso?

Thanks

On Fri, Oct 23, 2009 at 6:31 PM, Bean <bean123ch@gmail.com> wrote:

> On Fri, Oct 23, 2009 at 1:59 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
> > I don't know what is the testing status for pc machines, but I have
> > grub-install problem for platform pc on Apple with the current menu
> source.
> >
> > commit eb03e2575b2c0b1b4fd83f33a741f6fef3b93339
> > Author: Bean <bean123ch@gmail.com>
> > Date:   Wed Oct 21 01:11:27 2009 +0800
> >
> > Compiling for grub-pc test of menu on Apple, --wth-platform=pc, I get
> this
> > stopper in grub-install (after successful make && make install). OS is
> > ubuntu904 on imac81.
> >
> >
> > pxw@im:~/src/grub/buildpc$ sudo ./grub-install --no-floppy --force
> /dev/sda
> > ./grub-install: 312: realpath: not found
> >
> >
> > ( I got the same back from start of the menu tests with git branch
> master,
> > the change to realpath problem, then I went to efi tests, no problems).
> >
> > I had no problem --with-platform=pc from the new Bazaar mirror
> > bzr branch http://bzr.savannah.gnu.org/r/grub/
> >  which  compiles installs and boots grub-pc with no errors .
>
> Hi,
>
> My menu patch haven't synced with latest svn yet, perhaps it's some
> bug fixed after my last sync. Anyway, I always create iso image when
> testing pc mode, so it's possible that there is issue in grub-install
> and I don't even noticed.
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016e6d26cb810c48e0476a9c885
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I can use grub-mkrescue to create an El Torito image and burn CD which boot=
s and can run menu. Is that what you mean, or is there a way to boot=A0 dir=
ect from iso?<br><br>Thanks <br><br><div class=3D"gmail_quote">On Fri, Oct =
23, 2009 at 6:31 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch=
@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>On Fri, Oct 23, 2009 at 1:59 PM, Peter Cros &lt;<a href=3D"mailto:pxwpxw8@=
gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>

&gt; I don&#39;t know what is the testing status for pc machines, but I hav=
e<br>
&gt; grub-install problem for platform pc on Apple with the current menu so=
urce.<br>
&gt;<br>
&gt; commit eb03e2575b2c0b1b4fd83f33a741f6fef3b93339<br>
&gt; Author: Bean &lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmai=
l.com</a>&gt;<br>
&gt; Date:=A0=A0 Wed Oct 21 01:11:27 2009 +0800<br>
&gt;<br>
&gt; Compiling for grub-pc test of menu on Apple, --wth-platform=3Dpc, I ge=
t this<br>
&gt; stopper in grub-install (after successful make &amp;&amp; make install=
). OS is<br>
&gt; ubuntu904 on imac81.<br>
&gt;<br>
&gt;<br>
&gt; pxw@im:~/src/grub/buildpc$ sudo ./grub-install --no-floppy --force /de=
v/sda<br>
&gt; ./grub-install: 312: realpath: not found<br>
&gt;<br>
&gt;<br>
&gt; ( I got the same back from start of the menu tests with git branch mas=
ter,<br>
&gt; the change to realpath problem, then I went to efi tests, no problems)=
.<br>
&gt;<br>
&gt; I had no problem --with-platform=3Dpc from the new Bazaar mirror<br>
&gt; bzr branch <a href=3D"http://bzr.savannah.gnu.org/r/grub/" target=3D"_=
blank">http://bzr.savannah.gnu.org/r/grub/</a><br>
&gt; =A0which=A0 compiles installs and boots grub-pc with no errors .<br>
<br>
</div>Hi,<br>
<br>
My menu patch haven&#39;t synced with latest svn yet, perhaps it&#39;s some=
<br>
bug fixed after my last sync. Anyway, I always create iso image when<br>
testing pc mode, so it&#39;s possible that there is issue in grub-install<b=
r>
and I don&#39;t even noticed.<br>
<div><div></div><div class=3D"h5"><br>
--<br>
Bean<br>
<br>
gitgrub home: <a href=3D"http://github.com/grub/grub/" target=3D"_blank">ht=
tp://github.com/grub/grub/</a><br>
my fork page: <a href=3D"http://github.com/bean123/grub/" target=3D"_blank"=
>http://github.com/bean123/grub/</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016e6d26cb810c48e0476a9c885--


