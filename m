Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WNvjn-0007U1-DD
	for mharc-grub-devel@gnu.org; Wed, 12 Mar 2014 22:51:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNvjk-0007Qo-2a
	for grub-devel@gnu.org; Wed, 12 Mar 2014 22:51:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNvji-0003Cr-LP
	for grub-devel@gnu.org; Wed, 12 Mar 2014 22:51:12 -0400
Received: from mail-vc0-x22c.google.com ([2607:f8b0:400c:c03::22c]:59861)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linbinbin9527@gmail.com>) id 1WNvji-0003Ci-F6
	for grub-devel@gnu.org; Wed, 12 Mar 2014 22:51:10 -0400
Received: by mail-vc0-f172.google.com with SMTP id la4so442655vcb.3
	for <grub-devel@gnu.org>; Wed, 12 Mar 2014 19:51:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=wWi97X4Bul23uLjsqy9omrtTmQUmqjxgrITyG7HMrTE=;
	b=BeEz3epOqlr+MJTA21dMsaJ8Dc98EDndDwW7lVXZ65U9wabn9YdIWE3esUTRVI4V4z
	DNnqZtz27Oz/fLxX7U9DkI7vWBk6mjE9tLwt6b+V0MYUCfclTQ0l0N+N304N3tt25cvf
	m6aPwL4tej79Uj26BngwT9x719yWzthXXFXQGZBKZUSmWpDsu/TG0S7zJttXsGA4bR+h
	7AkTx4ZbCPMJEphpJEkFRH+BE8Q7jCZYi1adFKCu+6kGNJWjqlJnHFvaPcA1WX53GOhP
	5etU9uAC4FT6VcWORmscpW6L/K5sR21frDvTI3Vcgmxo3y1NPdIi2kwkkX/T3ZUkjPre
	Cr+g==
MIME-Version: 1.0
X-Received: by 10.220.159.4 with SMTP id h4mr680048vcx.1.1394679069882; Wed,
	12 Mar 2014 19:51:09 -0700 (PDT)
Received: by 10.58.99.233 with HTTP; Wed, 12 Mar 2014 19:51:09 -0700 (PDT)
In-Reply-To: <20140312105059.GH12169@bivouac.eciton.net>
References: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
	<20140312105059.GH12169@bivouac.eciton.net>
Date: Thu, 13 Mar 2014 10:51:09 +0800
Message-ID: <CA+iBv_bQKwiPEiyU21-fexEewZTx6z+otyoySv=+yRNdgZXbuQ@mail.gmail.com>
Subject: Re: Questions about booting Linux kernel using AARCH64 GRUB
From: =?UTF-8?B?5p6X5o+G5paM?= <linbinbin9527@gmail.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: multipart/alternative; boundary=001a11c2ca0c893d4604f474063c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22c
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 Mar 2014 02:51:13 -0000

--001a11c2ca0c893d4604f474063c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Leif,

Thanks for your answering, that really helped me a lot!

I will enable CONFIG_EFI_STUB and try again.

Best Regards,
Cedric

On Wed, Mar 12, 2014 at 6:50 PM, Leif Lindholm <leif.lindholm@linaro.org>wr=
ote:

> Hi Cedric,
>
> On Wed, Mar 12, 2014 at 11:00:43AM +0800, =E6=9E=97=E6=8F=86=E6=96=8C wro=
te:
> > I got some questions about the routine "grub_linux_boot" in
> "grub-core/loader/
> > arm64/linux.c"
> > from master branch of this repo: "git://git.savannah.gnu.org/grub.git"
> and
> > would like your help.
> > The questions are as follows:
> >
> > 1. From my understanding, this routine uses bootservice->load_image in
> line 274
> > and bootservice->start_image in line 297 to load/start the Linux kernel
> (i.e.
> > zImage), is it correct?
> > Or it is actually loading something else?
> >
> > 2. If question 1 were true, does it mean that the Linux kernel should b=
e
> in PE
> > format? Because
> > bootservice->load_image requires the file to be in that format otherwis=
e
> it
> > will return "UNSUPPORTED", which is the problem I'm facing now.
> >
> > 3. If question 2 were true, how to solve this problem? Do I have to twe=
ak
> > zImage to PE format?
>
> The answer to all three questions is actually the same:
>
> You are correct that load_image/start_image require a valid EFI
> application.
>
> On (U)EFI platforms, Linux can be compiled with a built-in "stub" loader,
> while at the same time remaining a valid bzImage-zImage/Image. The stub
> loader is a PE/COFF EFI application.
> The Linux configuration option is CONFIG_EFI_STUB.
>
> The support for doing this on arm64 is not yet in mainline Linux, but
> we are hoping it can be merged for 3.15. If you want to use it before
> then, support is in https://git.linaro.org/arm/acpi/leg-kernel.git.
>
> Best Regards,
>
> Leif
>

--001a11c2ca0c893d4604f474063c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Leif,<br></div><div><br></div><div>Thanks for your=
 answering, that really helped me a lot!</div><div><br></div><div>I will en=
able CONFIG_EFI_STUB and try again.</div><div class=3D"gmail_extra"><br></d=
iv>
<div class=3D"gmail_extra">Best Regards,</div><div class=3D"gmail_extra">Ce=
dric<br><br><div class=3D"gmail_quote">On Wed, Mar 12, 2014 at 6:50 PM, Lei=
f Lindholm <span dir=3D"ltr">&lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">Hi Cedric,<br>
<div><div class=3D"h5"><br>
On Wed, Mar 12, 2014 at 11:00:43AM +0800, =E6=9E=97=E6=8F=86=E6=96=8C wrote=
:<br>
&gt; I got some questions about the routine &quot;grub_linux_boot&quot; in =
&quot;grub-core/loader/<br>
&gt; arm64/linux.c&quot;<br>
&gt; from master branch of this repo: &quot;git://<a href=3D"http://git.sav=
annah.gnu.org/grub.git" target=3D"_blank">git.savannah.gnu.org/grub.git</a>=
&quot; and<br>
&gt; would like your help.<br>
&gt; The questions are as follows:<br>
&gt;<br>
&gt; 1. From my understanding, this routine uses bootservice-&gt;load_image=
 in line 274<br>
&gt; and bootservice-&gt;start_image in line 297 to load/start the Linux ke=
rnel (i.e.<br>
&gt; zImage), is it correct?<br>
&gt; Or it is actually loading something else?<br>
&gt;<br>
&gt; 2. If question 1 were true, does it mean that the Linux kernel should =
be in PE<br>
&gt; format? Because=C2=A0<br>
&gt; bootservice-&gt;load_image requires the file to be in that format othe=
rwise it<br>
&gt; will return &quot;UNSUPPORTED&quot;, which is the problem I&#39;m faci=
ng now.<br>
&gt;<br>
&gt; 3. If question 2 were true, how to solve this problem? Do I have to tw=
eak<br>
&gt; zImage to PE format?<br>
<br>
</div></div>The answer to all three questions is actually the same:<br>
<br>
You are correct that load_image/start_image require a valid EFI<br>
application.<br>
<br>
On (U)EFI platforms, Linux can be compiled with a built-in &quot;stub&quot;=
 loader,<br>
while at the same time remaining a valid bzImage-zImage/Image. The stub<br>
loader is a PE/COFF EFI application.<br>
The Linux configuration option is CONFIG_EFI_STUB.<br>
<br>
The support for doing this on arm64 is not yet in mainline Linux, but<br>
we are hoping it can be merged for 3.15. If you want to use it before<br>
then, support is in <a href=3D"https://git.linaro.org/arm/acpi/leg-kernel.g=
it" target=3D"_blank">https://git.linaro.org/arm/acpi/leg-kernel.git</a>.<b=
r>
<br>
Best Regards,<br>
<br>
Leif<br>
</blockquote></div><br></div></div>

--001a11c2ca0c893d4604f474063c--

