Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OV9bi-00011i-A5
	for mharc-grub-devel@gnu.org; Sat, 03 Jul 2010 16:46:38 -0400
Received: from [140.186.70.92] (port=57736 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OV9bX-0000wY-3y
	for grub-devel@gnu.org; Sat, 03 Jul 2010 16:46:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OV9am-00031Q-2e
	for grub-devel@gnu.org; Sat, 03 Jul 2010 16:46:23 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:46428)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sh.yaron@gmail.com>) id 1OV9al-000310-O2
	for grub-devel@gnu.org; Sat, 03 Jul 2010 16:45:40 -0400
Received: by fxm17 with SMTP id 17so3443039fxm.0
	for <grub-devel@gnu.org>; Sat, 03 Jul 2010 13:45:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=94Ektq2NsKHW9w2UXM3iubUduFKxs32SM8JwIGCkkv4=;
	b=CGaLVBTh8mhL4YdsVAsroxNyBaOLtsVGygKAkCl07wek0HnSvBsvX1Axl6mdr8CKkP
	oD9RZ/Sc2R34F8nCk0Xbh4W/1wnIl8oDaAcYVKdX2WIqc2uC/LfGEqHj/IF1uvhNBa75
	YSgCJn8Dn2lsB5mDXdFaS3Rg9Q+eySs3acKMk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=aDr2oeICF3CpcFMhg7BDHv9G+Tpg7Lx4nX026ITrnKnoyvasT+043aiA4Uf3c/401U
	Pynxwuo12Dyo73+osScuSJ6qakCa2xLgmbL9egfrCJUmjGbwM3gMnjZHNkKG5cR+DAi3
	yXyaST9XKbsGXioxvEnqj1TWn+SKAFT8vIX1I=
Received: by 10.223.119.135 with SMTP id z7mr597813faq.29.1278189937124; Sat, 
	03 Jul 2010 13:45:37 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.122.201 with HTTP; Sat, 3 Jul 2010 13:45:17 -0700 (PDT)
In-Reply-To: <4C16316E.2070507@gmail.com>
References: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com> 
	<4BEC9A20.7030501@gmail.com>
	<AANLkTinP8l363y8zESL8otSu3vdEb5xFfeih0SpWgvvf@mail.gmail.com> 
	<4BED0F63.6030307@gmail.com>
	<AANLkTilOYo-5LFFnm7zWFR0kPzxcP1ci-Otp-sJ54aHn@mail.gmail.com> 
	<4C16316E.2070507@gmail.com>
From: Yaron Shahrabani <sh.yaron@gmail.com>
Date: Sat, 3 Jul 2010 23:45:17 +0300
Message-ID: <AANLkTil2oWQAzv00a5QtnjVawdJ4zHhu_ylS7lJPL43V@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a8b3286745048a81c917
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RTL Languages support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 03 Jul 2010 20:46:37 -0000

--001636c5a8b3286745048a81c917
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Vladi, I'm glad to say I checked the 1.98 that ships with Ubuntu and found
out that Hebrew is not supported
I can't update my grub since I don't have a virtual machine and I'm a littl=
e
affraid I must say, any suggestions?
Yaron Shahrabani


2010/6/14 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 06/14/2010 03:33 PM, Yaron Shahrabani wrote:
> > I thought It would be a bit easier
> > The problem is that I can't run a virtual machine on my junk so i'm a
> > little stuck
> >
> Have you tried qemu? I haven't seen a single machine where qemu wouldn't
> run. In order to use grub with qemu the easiest way is to:
> ./grub-mkrescue --output=3Dgrub.iso --override-directory=3D. <extra
> directories>
> qemu -cdrom grub.iso
> > I'll check with other Hebrew community members and I'm terribly sorry
> > for the dealy I caused
> >
> > =D0=91=D0=BE=D0=BB=D1=8C=D1=88=D0=BE=D0=B5 =D1=81=D0=BF=D0=B0=D1=81=D0=
=B8=D0=B1=D0=BE,
> > Yaron Shahrabani
> >
> > 2010/5/14 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com
> > <mailto:phcoder@gmail.com>>
> >
> >     Yaron Shahrabani wrote:
> >     >
> >     >     Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf2)
> >     because VGA
> >     >     doesn't support any non-ASCII characters.
> >     >
> >     This should have been insmod vbe; loadfont /unifont.pf2;
> >     terminal_output
> >     gfxterm
> >     > I got into some building problems
> >     > I installed flex and bison becuase I didn't have them and tried t=
o
> >     > build using "make"
> >     > I got the following error:
> >     > make: *** No rule to make target `grub_script.tab.h', needed by
> >     > `all-local'.  Stop.
> >     I've just successfully compiled it. Procedure is:
> >     Cleaning:
> >     bzr clean-tree --ignored
> >     bzr clean-tree
> >     Building:
> >     ./autogen.sh
> >     ./configure
> >     make
> >
> >     Installing:
> >     sudo make install
> >     sudo grub-install /dev/sda
> >
> >     Be sure to have a LiveCD under the hand when booting experimental
> >     grub.
> >     If it still fails can you tell your autotools versions and post
> >     complete
> >     build log?
> >     > There were some warning before but I guess they weren't so critic=
al
> >     > Do you have any idea what I should do next?
> >     > I branched the 1603 revision from savannah
> >     >
> >     >
> >     >
> >     http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00092.html
> >     >
> >     >     >
> >     >     > If nobody is familiar with that issue I will need some
> >     help with
> >     >     > checking this out myself, what should I do?
> >     >     >
> >     >
> >     >     > Kind regards,
> >     >     > Yaron Shahrabani
> >     >     >
> >     >
> >
> ------------------------------------------------------------------------
> >     >     >
> >     >     > _______________________________________________
> >     >     > Grub-devel mailing list
> >     >     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
> >     >     > http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >     >
> >     >
> >     >
> >     >     --
> >     >     Regards
> >     >     Vladimir '=CF=86-coder/phcoder' Serbinenko
> >     >
> >     >
> >     >
> >     >     _______________________________________________
> >     >     Grub-devel mailing list
> >     >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
> >     >     http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >     >
> >     >
> >
> ------------------------------------------------------------------------
> >     >
> >     > _______________________________________________
> >     > Grub-devel mailing list
> >     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     > http://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >
> >
> >     --
> >     Regards
> >     Vladimir '=CF=86-coder/phcoder' Serbinenko
> >
> >
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001636c5a8b3286745048a81c917
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Vladi, I&#39;m glad to say I checked the 1.98 that ships w=
ith Ubuntu and found out that Hebrew is not supported<br>I can&#39;t update=
 my grub since I don&#39;t have a virtual machine and I&#39;m a little affr=
aid I must say, any suggestions?<br clear=3D"all">

Yaron Shahrabani<br>
<br><br><div class=3D"gmail_quote">2010/6/14 Vladimir &#39;=CF=86-coder/phc=
oder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.=
com">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" =
style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 20=
4); padding-left: 1ex;">

<div class=3D"im">On 06/14/2010 03:33 PM, Yaron Shahrabani wrote:<br>
&gt; I thought It would be a bit easier<br>
&gt; The problem is that I can&#39;t run a virtual machine on my junk so i&=
#39;m a<br>
&gt; little stuck<br>
&gt;<br>
</div>Have you tried qemu? I haven&#39;t seen a single machine where qemu w=
ouldn&#39;t<br>
run. In order to use grub with qemu the easiest way is to:<br>
./grub-mkrescue --output=3Dgrub.iso --override-directory=3D. &lt;extra dire=
ctories&gt;<br>
qemu -cdrom grub.iso<br>
<div class=3D"im">&gt; I&#39;ll check with other Hebrew community members a=
nd I&#39;m terribly sorry<br>
&gt; for the dealy I caused<br>
&gt;<br>
&gt; =D0=91=D0=BE=D0=BB=D1=8C=D1=88=D0=BE=D0=B5 =D1=81=D0=BF=D0=B0=D1=81=D0=
=B8=D0=B1=D0=BE,<br>
&gt; Yaron Shahrabani<br>
&gt;<br>
&gt; 2010/5/14 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko &lt;<a hr=
ef=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a><br>
</div>&gt; &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.co=
m</a>&gt;&gt;<br>
<div><div></div><div class=3D"h5">&gt;<br>
&gt; =C2=A0 =C2=A0 Yaron Shahrabani wrote:<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 Be sure to use gfxterm (insmod vbe; l=
oadfont /unifont.pf2)<br>
&gt; =C2=A0 =C2=A0 because VGA<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 doesn&#39;t support any non-ASCII cha=
racters.<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 This should have been insmod vbe; loadfont /unifont.pf2;=
<br>
&gt; =C2=A0 =C2=A0 terminal_output<br>
&gt; =C2=A0 =C2=A0 gfxterm<br>
&gt; =C2=A0 =C2=A0 &gt; I got into some building problems<br>
&gt; =C2=A0 =C2=A0 &gt; I installed flex and bison becuase I didn&#39;t hav=
e them and tried to<br>
&gt; =C2=A0 =C2=A0 &gt; build using &quot;make&quot;<br>
&gt; =C2=A0 =C2=A0 &gt; I got the following error:<br>
&gt; =C2=A0 =C2=A0 &gt; make: *** No rule to make target `grub_script.tab.h=
&#39;, needed by<br>
&gt; =C2=A0 =C2=A0 &gt; `all-local&#39;. =C2=A0Stop.<br>
&gt; =C2=A0 =C2=A0 I&#39;ve just successfully compiled it. Procedure is:<br=
>
&gt; =C2=A0 =C2=A0 Cleaning:<br>
&gt; =C2=A0 =C2=A0 bzr clean-tree --ignored<br>
&gt; =C2=A0 =C2=A0 bzr clean-tree<br>
&gt; =C2=A0 =C2=A0 Building:<br>
&gt; =C2=A0 =C2=A0 ./autogen.sh<br>
&gt; =C2=A0 =C2=A0 ./configure<br>
&gt; =C2=A0 =C2=A0 make<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 Installing:<br>
&gt; =C2=A0 =C2=A0 sudo make install<br>
&gt; =C2=A0 =C2=A0 sudo grub-install /dev/sda<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 Be sure to have a LiveCD under the hand when booting exp=
erimental<br>
&gt; =C2=A0 =C2=A0 grub.<br>
&gt; =C2=A0 =C2=A0 If it still fails can you tell your autotools versions a=
nd post<br>
&gt; =C2=A0 =C2=A0 complete<br>
&gt; =C2=A0 =C2=A0 build log?<br>
&gt; =C2=A0 =C2=A0 &gt; There were some warning before but I guess they wer=
en&#39;t so critical<br>
&gt; =C2=A0 =C2=A0 &gt; Do you have any idea what I should do next?<br>
&gt; =C2=A0 =C2=A0 &gt; I branched the 1603 revision from savannah<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 <a href=3D"http://lists.gnu.org/archive/html/grub-devel/=
2010-01/msg00092.html" target=3D"_blank">http://lists.gnu.org/archive/html/=
grub-devel/2010-01/msg00092.html</a><br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; If nobody is familiar with that =
issue I will need some<br>
&gt; =C2=A0 =C2=A0 help with<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; checking this out myself, what s=
hould I do?<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; Kind regards,<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; Yaron Shahrabani<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 --------------------------------------------------------=
----------------<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; ________________________________=
_______________<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu=
.org">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.or=
g">Grub-devel@gnu.org</a>&gt;<br>
</div></div>&gt; =C2=A0 =C2=A0 &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.=
org">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org=
">Grub-devel@gnu.org</a>&gt;&gt;<br>
<div class=3D"im">&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt; <a href=3D"htt=
p://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">http://lis=
ts.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 --<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 Regards<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 _____________________________________=
__________<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 <a href=3D"mailto:Grub-devel@gnu.org"=
>Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Gr=
ub-devel@gnu.org</a>&gt;<br>
</div>&gt; =C2=A0 =C2=A0 &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">G=
rub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub=
-devel@gnu.org</a>&gt;&gt;<br>
<div><div></div><div class=3D"h5">&gt; =C2=A0 =C2=A0 &gt; =C2=A0 =C2=A0 <a =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank"=
>http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 --------------------------------------------------------=
----------------<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 &gt; _______________________________________________<br>
&gt; =C2=A0 =C2=A0 &gt; Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gn=
u.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</a>&gt;<br>
&gt; =C2=A0 =C2=A0 &gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/gr=
ub-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-deve=
l</a><br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 --<br>
&gt; =C2=A0 =C2=A0 Regards<br>
&gt; =C2=A0 =C2=A0 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 _______________________________________________<br>
&gt; =C2=A0 =C2=A0 Grub-devel mailing list<br>
&gt; =C2=A0 =C2=A0 <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org=
</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a=
>&gt;<br>
&gt; =C2=A0 =C2=A0 <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-de=
vel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--001636c5a8b3286745048a81c917--

