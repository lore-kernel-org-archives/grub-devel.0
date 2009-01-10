Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLRMi-0002F3-Dl
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 19:06:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLRMg-0002Ek-7b
	for grub-devel@gnu.org; Fri, 09 Jan 2009 19:06:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLRMd-0002EI-KT
	for grub-devel@gnu.org; Fri, 09 Jan 2009 19:06:08 -0500
Received: from [199.232.76.173] (port=47504 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLRMd-0002EC-Dw
	for grub-devel@gnu.org; Fri, 09 Jan 2009 19:06:07 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:59722)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LLRMc-0001O1-Mo
	for grub-devel@gnu.org; Fri, 09 Jan 2009 19:06:07 -0500
Received: by bwz5 with SMTP id 5so21090347bwz.18
	for <grub-devel@gnu.org>; Fri, 09 Jan 2009 16:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=aoZlMP7OLKaKbi15KaODl4jcIHztBTWzIrSfucWLnjE=;
	b=E8NXUxmmUZDjxr8809xyNjxEyEVXZHscHyDPV8mD75DGZQ/sKYL2IYR08KEvz7kg0T
	S49C6Lqjtg41mcDVQcKjjyXUyA7HOE6Xjm0ozaSuj1PLZaUgxk9vBbcVzjlEu2FVWC0c
	apsgl7K1Dy0S48vnkIIUtvmiqmJj5u/K9YgbA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Ri+YbSqyDewG57gO7M1941acZHiyMk0+Qf3WjA9fekG6lo1v5OmQv9oKm88Z2fqfeW
	+qSYL78NNKey+YNpVfn2cF86HUyHSom3F8492CJUMn10+vlwgzLO2PSB3MRgJwkqezqa
	lPMXfW78YABTr2bY6zZHQW2OcxYfJ8H+gn+1k=
MIME-Version: 1.0
Received: by 10.181.218.14 with SMTP id v14mr9926375bkq.48.1231545963947; Fri, 
	09 Jan 2009 16:06:03 -0800 (PST)
In-Reply-To: <ca0f59980901082236s185c5aaeyc239d8e7dd8f3f01@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
	<200901081659.34166.turkersezer@tsdesign.info>
	<90cb5db20901081332x16ef7321va2a68e3f3f37cdbd@mail.gmail.com>
	<ca0f59980901082236s185c5aaeyc239d8e7dd8f3f01@mail.gmail.com>
Date: Sat, 10 Jan 2009 11:06:03 +1100
Message-ID: <48f46e890901091606k3f2ad81btef4ccc4f2a6e1bd0@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d99befb4a57d046015a3c3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Sat, 10 Jan 2009 00:06:10 -0000

--0016e6d99befb4a57d046015a3c3
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

It all seems a bit strange,
 [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
 Size=50 MB - very big kernel if it is true.


On Fri, Jan 9, 2009 at 5:36 PM, Bean <bean123ch@gmail.com> wrote:

> On Fri, Jan 9, 2009 at 5:32 AM, Ziling Zhao <zilingzhao@gmail.com> wrote:
> > I haven't had much success with testing directly on the XServe that I
> have
> > here, but I was able to get as far as getting grub to show up. However,
> it
> > stalls after:
> >
> >      [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
> > Video mode: 180x1050-32@0
> > Video frame buffer: f0000000
> >
> > Just as far as I can get the Mac Pro. I don't exactly have a macbook to
> test
> > on, so I don't know if I'm just doing something wrong, or the Mac
> > Pro/XServes are just different. Of course, using refit works on the mac
> > pros, but applying the same process to the XServes didn't work.
> >
> > I've attached my .config just in case someone wants to look it over, I
> > believe I have all the EFI stuff in there.
>
> Hi,
>
> The video mode line doesn't seem to be valid, so I guess xserver is
> indeed different.
>
> Fedora also have efi loader, which is basically some hacking with grub
> legacy. Perhaps you can try that and see if it works.
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0016e6d99befb4a57d046015a3c3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

It all seems a bit strange,&nbsp;<div><div><br></div><div>&nbsp;[Linux-bzIm=
age, setup=3D0x2c00, size=3D0x2ff4701]</div><div>&nbsp;Size=3D50 MB - very =
big kernel if it is true.</div><div><br></div><br><div class=3D"gmail_quote=
">On Fri, Jan 9, 2009 at 5:36 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div class=3D"Ih2E3d">On Fri, Jan 9, 2009 a=
t 5:32 AM, Ziling Zhao &lt;<a href=3D"mailto:zilingzhao@gmail.com">zilingzh=
ao@gmail.com</a>&gt; wrote:<br>

&gt; I haven&#39;t had much success with testing directly on the XServe tha=
t I have<br>
&gt; here, but I was able to get as far as getting grub to show up. However=
, it<br>
&gt; stalls after:<br>
&gt;<br>
&gt; &nbsp; &nbsp; &nbsp;[Linux-bzImage, setup=3D0x2c00, size=3D0x2ff4701]<=
br>
&gt; Video mode: 180x1050-32@0<br>
&gt; Video frame buffer: f0000000<br>
&gt;<br>
&gt; Just as far as I can get the Mac Pro. I don&#39;t exactly have a macbo=
ok to test<br>
&gt; on, so I don&#39;t know if I&#39;m just doing something wrong, or the =
Mac<br>
&gt; Pro/XServes are just different. Of course, using refit works on the ma=
c<br>
&gt; pros, but applying the same process to the XServes didn&#39;t work.<br=
>
&gt;<br>
&gt; I&#39;ve attached my .config just in case someone wants to look it ove=
r, I<br>
&gt; believe I have all the EFI stuff in there.<br>
<br>
</div>Hi,<br>
<br>
The video mode line doesn&#39;t seem to be valid, so I guess xserver is<br>
indeed different.<br>
<br>
Fedora also have efi loader, which is basically some hacking with grub<br>
legacy. Perhaps you can try that and see if it works.<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div class=3D"Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

--0016e6d99befb4a57d046015a3c3--


