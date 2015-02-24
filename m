Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQEsd-0001kY-Qi
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 07:46:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45476)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQErr-0001Lo-BC
	for grub-devel@gnu.org; Tue, 24 Feb 2015 07:46:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQErZ-0000oe-S1
	for grub-devel@gnu.org; Tue, 24 Feb 2015 07:45:39 -0500
Received: from mail-wg0-x22f.google.com ([2a00:1450:400c:c00::22f]:46206)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQElw-00071X-L2
	for grub-devel@gnu.org; Tue, 24 Feb 2015 07:39:32 -0500
Received: by wggy19 with SMTP id y19so4979915wgg.13
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 04:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:from:date:message-id:subject:to
	:content-type; bh=s97Ph1d0wor1aGRFzNrDMTLnrd+WKPpFd4y3gWHaG2Q=;
	b=sLFDw9MstNOOxPonHQzEu9JFoIMDVTx9wxMvbKV7Pl8pDTtNj+U5+sI5h0ZQG15BAe
	BuV23klviBSKVNOzHTtwK9ckNvBcJfTs/14Iq3ApSsczf7buAmlCMpvKQyfdxh6ssRRo
	yUBRzVisqVAKAtc4FwCzO4xHWdZq+Wlz2O9WTWurjz4eFiMTfjPbueGIfqv83HDRv1yq
	PjqpMRK2VDXc6z4nSMmWnFYNnr28jc029h3VUzF/c2J7efPXDwLerG1kGcBKEe1aZazI
	hCxrQ2qbRbyHk67Vce/8nXx+OSGfPJCoG17hkgEEwdr5y4FnTPoHcxhI2tr7eZMdRt/0
	tzjA==
X-Received: by 10.180.211.111 with SMTP id nb15mr13606204wic.37.1424781571949; 
	Tue, 24 Feb 2015 04:39:31 -0800 (PST)
MIME-Version: 1.0
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
	<CAN9vWDLGndjv1xcQ=LVwJXaCP6vqDZiZAqVYFK80hNbc7Hgjag@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Feb 2015 12:39:31 +0000
Message-ID: <CAEaD8JMOX+G23vTCKzMRjZXtGsfkosJvb8tyN9UOC_uv9qvF1g@mail.gmail.com>
Subject: Re: Image scaling performance
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c348547a8ae8050fd4cfaf
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22f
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
X-List-Received-Date: Tue, 24 Feb 2015 12:46:26 -0000

--001a11c348547a8ae8050fd4cfaf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Tue Feb 24 2015 at 12:48:10 PM, Michael Zimmermann <
sigmaepsilon92@gmail.com> a =C3=A9crit :

> thx I'll try that but wouldn't it make more sense to implement a hw
> version of this function?(do I need a different compiler?)
>
> AFAIK there isn't a consistent division instruction across all ARMs and
which is enabled on boot time.
You can implement hw version of division but it will crash on some machines=
.
Division is a slow operation on any platform and should be avoided as far
as possible.

> Almost all modules use this call and I guess it could really improve
> the performance.
>
> On Tue, Feb 24, 2015 at 12:27 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> >
> > Le Tue Feb 24 2015 at 11:01:03 AM, Michael Zimmermann
> > <sigmaepsilon92@gmail.com> a =C3=A9crit :
> >>
> >> the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
> >> or hw implementation.
> >
> > software. Try attached patch
> >>
> >> Full code:
> >> ASM: http://pastebin.com/FnPRZt1H
> >> pseudo-C: http://pastebin.com/dH3YBk46
> >>
> >> On Tue, Feb 24, 2015 at 10:51 AM, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >> > Did you try to look at ASM of the function in question? Do you compi=
le
> >> > to
> >> > thumb? Multiplication sometimes generates function calls in thumb. T=
ry
> >> > marking the scaling function as arm explicitly
> >> >
> >> > Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com>
> a
> >> > =C3=A9crit
> >> > :
> >> >>
> >> >> Any ideas what could slow down the image scaling algorithm?
> >> >> The only reasons I could think of would either be slow memory or so=
me
> >> >> compiler problems. Since my Ram is mapped cachable I don't think th=
e
> >> >> RAM is too slow.
> >> >>
> >> >> I even forces using the Nearest neighbor algorithm already. It spee=
ds
> >> >> things up a lot but it's not as fast as you'd expect.
> >> >>
> >> >> Some technical info:
> >> >> ARMv7
> >> >> Linaro GCC 4.9
> >> >> MMU setup is done by the previous bootloader(I disabled GRUB's
> (uboot)
> >> >> MMU setup - it prooved to be faster)
> >> >>
> >> >> _______________________________________________
> >> >> Grub-devel mailing list
> >> >> Grub-devel@gnu.org
> >> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c348547a8ae8050fd4cfaf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote">Le=C2=A0Tue Feb 24 2015=
 at 12:48:10 PM, Michael Zimmermann &lt;<a href=3D"mailto:sigmaepsilon92@gm=
ail.com">sigmaepsilon92@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">thx I&#39;ll try that but wouldn&#39;t it make more se=
nse to implement a hw<br>
version of this function?(do I need a different compiler?)<br>
<br></blockquote><div>AFAIK there isn&#39;t a consistent division instructi=
on across all ARMs and which is enabled on boot time.</div><div>You can imp=
lement hw version of division but it will crash on some machines.</div><div=
>Division is a slow operation on any platform and should be avoided as far =
as possible.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Almost all modules use this call and I guess it could really improve<br>
the performance.<br>
<br>
On Tue, Feb 24, 2015 at 12:27 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt; Le Tue Feb 24 2015 at 11:01:03 AM, Michael Zimmermann<br>
&gt; &lt;<a href=3D"mailto:sigmaepsilon92@gmail.com" target=3D"_blank">sigm=
aepsilon92@gmail.com</a>&gt; a =C3=A9crit :<br>
&gt;&gt;<br>
&gt;&gt; the function seems to use __aeabi_uidiv. I&#39;m not sure if this =
is a sw<br>
&gt;&gt; or hw implementation.<br>
&gt;<br>
&gt; software. Try attached patch<br>
&gt;&gt;<br>
&gt;&gt; Full code:<br>
&gt;&gt; ASM: <a href=3D"http://pastebin.com/FnPRZt1H" target=3D"_blank">ht=
tp://pastebin.com/FnPRZt1H</a><br>
&gt;&gt; pseudo-C: <a href=3D"http://pastebin.com/dH3YBk46" target=3D"_blan=
k">http://pastebin.com/dH3YBk46</a><br>
&gt;&gt;<br>
&gt;&gt; On Tue, Feb 24, 2015 at 10:51 AM, Vladimir &#39;phcoder&#39; Serbi=
nenko<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder=
@gmail.com</a>&gt; wrote:<br>
&gt;&gt; &gt; Did you try to look at ASM of the function in question? Do yo=
u compile<br>
&gt;&gt; &gt; to<br>
&gt;&gt; &gt; thumb? Multiplication sometimes generates function calls in t=
humb. Try<br>
&gt;&gt; &gt; marking the scaling function as arm explicitly<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Le 2015-02-24 10:39, &quot;Michael Zimmermann&quot; &lt;<a hr=
ef=3D"mailto:sigmaepsilon92@gmail.com" target=3D"_blank">sigmaepsilon92@gma=
il.com</a>&gt; a<br>
&gt;&gt; &gt; =C3=A9crit<br>
&gt;&gt; &gt; :<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Any ideas what could slow down the image scaling algorith=
m?<br>
&gt;&gt; &gt;&gt; The only reasons I could think of would either be slow me=
mory or some<br>
&gt;&gt; &gt;&gt; compiler problems. Since my Ram is mapped cachable I don&=
#39;t think the<br>
&gt;&gt; &gt;&gt; RAM is too slow.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; I even forces using the Nearest neighbor algorithm alread=
y. It speeds<br>
&gt;&gt; &gt;&gt; things up a lot but it&#39;s not as fast as you&#39;d exp=
ect.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Some technical info:<br>
&gt;&gt; &gt;&gt; ARMv7<br>
&gt;&gt; &gt;&gt; Linaro GCC 4.9<br>
&gt;&gt; &gt;&gt; MMU setup is done by the previous bootloader(I disabled G=
RUB&#39;s (uboot)<br>
&gt;&gt; &gt;&gt; MMU setup - it prooved to be faster)<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; ______________________________<u></u>_________________<br=
>
&gt;&gt; &gt;&gt; Grub-devel mailing list<br>
&gt;&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">G=
rub-devel@gnu.org</a><br>
&gt;&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-de=
vel" target=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-d=
evel</a><br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; ______________________________<u></u>_________________<br>
&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-=
devel@gnu.org</a><br>
&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 target=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel=
</a><br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt; ______________________________<u></u>_________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" targ=
et=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><=
br>
&gt;<br>
&gt;<br>
&gt; ______________________________<u></u>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br=
>
&gt;<br>
<br>
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br>
</blockquote></div></div>

--001a11c348547a8ae8050fd4cfaf--

