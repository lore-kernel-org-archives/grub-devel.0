Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Smpop-0002Bu-1N
	for mharc-grub-devel@gnu.org; Thu, 05 Jul 2012 13:26:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53076)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1Smpol-00025Y-Ki
	for grub-devel@gnu.org; Thu, 05 Jul 2012 13:26:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1Smpoj-0003LZ-Hl
	for grub-devel@gnu.org; Thu, 05 Jul 2012 13:26:15 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:57490)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>)
	id 1Smpoc-0003L4-HT; Thu, 05 Jul 2012 13:26:06 -0400
Received: by yhr47 with SMTP id 47so9997032yhr.0
	for <multiple recipients>; Thu, 05 Jul 2012 10:26:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=1MGpbkP+TmQwzK8sgDxehb1rHhlHZ86OHxlCsYZ3UsM=;
	b=Kcm8ObwNgcOw08VCE4ygJMSKa5ERvQKyiJv2SrOkIuZtef4gTHL9tr+avoWW/7tf8F
	z4F7a/mEwJBIhYEDvC38BPfZbTXAAxdsUyPVQpcyeu2qsLjiS2RDSQKU7SlN13ejP0pT
	wij6JYrpU6ieDUJT5rnLCJMc89Pb1NqmFf0mcu7PxJm2xhuZ18II0XtSpYQnUjy0x3hf
	n5sCzisQtI/p1N4pSbTS75KRxFRtMo6cYTzGdoAM3XjdcQonvnnLmWO8NLiGMS4jfA9r
	iu8qabuDlo20OvaLbcI4AC7ZzrspeaViw4j5YYdkxaRie0hCUGcP22MZf3yKVD4z/a+s
	WzFA==
MIME-Version: 1.0
Received: by 10.50.41.226 with SMTP id i2mr512221igl.4.1341509163606; Thu, 05
	Jul 2012 10:26:03 -0700 (PDT)
Received: by 10.64.28.132 with HTTP; Thu, 5 Jul 2012 10:26:03 -0700 (PDT)
In-Reply-To: <CAHh2SOTOu2gc5puMhvdaT4X4L1o_qRXPG=Q-0PjoXzmL0zWkAw@mail.gmail.com>
References: <CAHCtW1jd5CcadEgOk-8Coz=UOgEQj0RSsyw0kMyxSWtmcE5bCQ@mail.gmail.com>
	<CAHh2SOTOu2gc5puMhvdaT4X4L1o_qRXPG=Q-0PjoXzmL0zWkAw@mail.gmail.com>
Date: Thu, 5 Jul 2012 19:26:03 +0200
Message-ID: <CAHCtW1iXQrgzQY=RcKEVfG2-dC+KAhgzH_PCh+rco+pi=OSDLw@mail.gmail.com>
Subject: Re: --recheck option
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: help-grub@gnu.org, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec5396b5828e16304c4187186
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.213.41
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
X-List-Received-Date: Thu, 05 Jul 2012 17:26:17 -0000

--bcaec5396b5828e16304c4187186
Content-Type: text/plain; charset=ISO-8859-1

2012/7/5 Jordan Uggla <jordan.uggla@gmail.com>

> On Thu, Jul 5, 2012 at 5:19 AM, yannubuntu@gmail.com
> <yannubuntu@gmail.com> wrote:
> > Dear GRUB devs/helpers,
> >
> > A) Which are the situations where the --recheck option of grub-install
> must
> > NOT be used? why grub-install wouldn't systematically probe a device map
> by
> > default?
>
> With grub 2.00, it does.
> http://www.gnu.org/software/grub/manual/grub.html#Device-map .
>
> >
> > B) Some people recommend to use "grub-install /dev/sdX && grub-install
> > --recheck /dev/sdX", do you think it is correct/useful?
>
> As explained in the above documentation, grub utilities no longer need
> a device.map file. Back when they did still need one, the first time
> someone ran grub-install it would write a device.map (if one didn't
> already exist). If that got out sync somehow then a later grub-install
> might fail, and if that happened using the --recheck option (which
> would write a new device.map, overwriting the old one) might allow the
> installation to succeed.
>
> Now, grub-install probes on the fly if no device.map exists, and never
> creates a device.map file itself, and so "grub-install --recheck ..."
> now actually simply deletes the device.map file, causing grub-install
> to go back to the default state of probing on the fly.
>
> Running grub-install twice is redundant, and adding the '--recheck' is
> also usually not needed option at this point but won't hurt anything
> (except in very specific situations like when you're passing an LVM
> logical volume to a virtual machine as if it were a normal disk, in
> which case you should know what you're doing and have a backup of your
> device.map anyway).
>
> So the advice is a little silly at this point, but not harmful.
>
> --
> Jordan Uggla (Jordan_U on irc.freenode.net)
>


If I understood well,
- we should recommend using --recheck for 1.98<=GRUB<2.00. Advanced users
using device.map will know if they don't need --recheck.
- using --recheck or not makes no difference for GRUB>=2.00

Am I correct?

(is the --recheck option kept in 2.00+ for retro-compatibility?)

Thanks a lot
Yann

--bcaec5396b5828e16304c4187186
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote">2012/7/5 Jordan Uggla <span dir=3D"ltr">&lt;=
<a href=3D"mailto:jordan.uggla@gmail.com" target=3D"_blank">jordan.uggla@gm=
ail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div class=3D"im">On Thu, Jul 5, 2012 at 5:19 AM, <a href=3D"mailto:yannubu=
ntu@gmail.com">yannubuntu@gmail.com</a><br>
&lt;<a href=3D"mailto:yannubuntu@gmail.com">yannubuntu@gmail.com</a>&gt; wr=
ote:<br>
&gt; Dear GRUB devs/helpers,<br>
&gt;<br>
&gt; A) Which are the situations where the --recheck option of grub-install=
 must<br>
&gt; NOT be used? why grub-install wouldn&#39;t systematically probe a devi=
ce map by<br>
&gt; default?<br>
<br>
</div>With grub 2.00, it does.<br>
<a href=3D"http://www.gnu.org/software/grub/manual/grub.html#Device-map" ta=
rget=3D"_blank">http://www.gnu.org/software/grub/manual/grub.html#Device-ma=
p</a> .<br>
<div class=3D"im"><br>
&gt;<br>
&gt; B) Some people recommend to use &quot;grub-install /dev/sdX &amp;&amp;=
 grub-install<br>
&gt; --recheck /dev/sdX&quot;, do you think it is correct/useful?<br>
<br>
</div>As explained in the above documentation, grub utilities no longer nee=
d<br>
a device.map file. Back when they did still need one, the first time<br>
someone ran grub-install it would write a device.map (if one didn&#39;t<br>
already exist). If that got out sync somehow then a later grub-install<br>
might fail, and if that happened using the --recheck option (which<br>
would write a new device.map, overwriting the old one) might allow the<br>
installation to succeed.<br>
<br>
Now, grub-install probes on the fly if no device.map exists, and never<br>
creates a device.map file itself, and so &quot;grub-install --recheck ...&q=
uot;<br>
now actually simply deletes the device.map file, causing grub-install<br>
to go back to the default state of probing on the fly.<br>
<br>
Running grub-install twice is redundant, and adding the &#39;--recheck&#39;=
 is<br>
also usually not needed option at this point but won&#39;t hurt anything<br=
>
(except in very specific situations like when you&#39;re passing an LVM<br>
logical volume to a virtual machine as if it were a normal disk, in<br>
which case you should know what you&#39;re doing and have a backup of your<=
br>
device.map anyway).<br>
<br>
So the advice is a little silly at this point, but not harmful.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
--<br>
Jordan Uggla (Jordan_U on <a href=3D"http://irc.freenode.net" target=3D"_bl=
ank">irc.freenode.net</a>)<br>
</font></span></blockquote></div><br><br>If I understood well,<br>- we shou=
ld recommend using --recheck for 1.98&lt;=3DGRUB&lt;2.00. Advanced users us=
ing device.map will know if they don&#39;t need --recheck.<br>- using --rec=
heck or not makes no difference for GRUB&gt;=3D2.00<br>
<br>Am I correct?<br><br>(is the --recheck option kept in 2.00+ for retro-c=
ompatibility?)<br><br>Thanks a lot<br>Yann<br><br><br>

--bcaec5396b5828e16304c4187186--

