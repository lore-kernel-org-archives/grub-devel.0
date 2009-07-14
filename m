Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmWO-00024l-SS
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmWM-00022K-Ka
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmWH-0001wY-2r
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:29 -0400
Received: from [199.232.76.173] (port=53195 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmWG-0001w7-Ga
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:24 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:37692)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1MQmWF-0007YB-1b
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:24 -0400
Received: by bwz19 with SMTP id 19so1306957bwz.42
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 11:14:22 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.239.147.18 with SMTP id y18mr595736hba.141.1247595261962; Tue, 
	14 Jul 2009 11:14:21 -0700 (PDT)
In-Reply-To: <d7ead6de0907141104p42579b3fuc65a5c0879ffc2f7@mail.gmail.com>
References: <7fd3376f0907141044i6622b992x56251270a068d0a7@mail.gmail.com>
	<d7ead6de0907141104p42579b3fuc65a5c0879ffc2f7@mail.gmail.com>
Date: Tue, 14 Jul 2009 15:14:21 -0300
Message-ID: <7fd3376f0907141114m64cc59c0i2cc4a02e4f385d74@mail.gmail.com>
From: Gilberto Fenix <gilberto@sistemafenix.com.br>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f99c3069aae8046eae6841
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub change direcional KEYS F9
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
X-List-Received-Date: Tue, 14 Jul 2009 18:14:31 -0000

--001485f99c3069aae8046eae6841
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

ok. So How I can make this in grub2?

2009/7/14 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>

> On Tue, Jul 14, 2009 at 7:44 PM, Gilberto
> Fenix<gilberto@sistemafenix.com.br> wrote:
> > Hi, People Anybody, know how I can put one key to entry automatic in grub
> > option, for example if I push F9 in my keyboard automatic the grub will
> > execute teste in file menu.lst.
> This list is for grub2 and developement exclusively nothing about
> grub-legacy is accepted. Neither are support requests
> > See bellow.
> >
> > # menu.lst - See: grub(8), info grub, update-grub(8)
> > #            grub-install(8), grub-floppy(8),
> > #            grub-md5-crypt, /usr/share/doc/grub
> > #            and /usr/share/doc/grub-legacy-doc/.
> >
> > timeout        5
> >
> >
> > title        Debian GNU/Linux, kernel 2.6.26-2-686
> > root        (hd0,1)
> > kernel        /boot/vmlinuz-2.6.26-2-686 root=/dev/sda2 ro quiet
> > initrd        /boot/initrd.img-2.6.26-2-686
> >
> > ## DO NOT UNCOMMENT THEM, Just edit them to your needs
> >
> >
> > title        Teste
> > root        (hd0,1)
> > kernel        /boot/vmlinuz-2.6.26-1-686-bigmem root=/dev/sda2 ro
> > initrd        /boot/initrd-2.6.26-1-686-bigmem
> >
> > ### END DEBIAN AUTOMAGIC KERNELS LIST
> >
> > I need push F9 and execute Title Teste
> >
> > What I do this?
> >
> > Thanks
> >
> > Regards
> >
> > Gilberto
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001485f99c3069aae8046eae6841
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

ok. So How I can make this in grub2?<br><br><div class=3D"gmail_quote">2009=
/7/14 Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span><br><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">On Tue, Jul 14, 2009 at 7:44 PM, Gilberto<br>
Fenix&lt;<a href=3D"mailto:gilberto@sistemafenix.com.br">gilberto@sistemafe=
nix.com.br</a>&gt; wrote:<br>
&gt; Hi, People Anybody, know how I can put one key to entry automatic in g=
rub<br>
&gt; option, for example if I push F9 in my keyboard automatic the grub wil=
l<br>
&gt; execute teste in file menu.lst.<br>
</div>This list is for grub2 and developement exclusively nothing about<br>
grub-legacy is accepted. Neither are support requests<br>
<div class=3D"im">&gt; See bellow.<br>
&gt;<br>
&gt; # menu.lst - See: grub(8), info grub, update-grub(8)<br>
&gt; #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-install(8), grub-floppy(8),<br=
>
&gt; #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-md5-crypt, /usr/share/doc/grub=
<br>
&gt; #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 and /usr/share/doc/grub-legacy-doc/=
.<br>
&gt;<br>
&gt; timeout=A0=A0=A0 =A0=A0=A0 5<br>
&gt;<br>
&gt;<br>
&gt; title=A0=A0=A0 =A0=A0=A0 Debian GNU/Linux, kernel 2.6.26-2-686<br>
&gt; root=A0=A0=A0 =A0=A0=A0 (hd0,1)<br>
&gt; kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-2-686 root=3D/dev/sda2 =
ro quiet<br>
&gt; initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd.img-2.6.26-2-686<br>
&gt;<br>
&gt; ## DO NOT UNCOMMENT THEM, Just edit them to your needs<br>
&gt;<br>
&gt;<br>
&gt; title=A0=A0=A0 =A0=A0=A0 Teste<br>
&gt; root=A0=A0=A0 =A0=A0=A0 (hd0,1)<br>
&gt; kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-1-686-bigmem root=3D/de=
v/sda2 ro<br>
&gt; initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd-2.6.26-1-686-bigmem<br>
&gt;<br>
&gt; ### END DEBIAN AUTOMAGIC KERNELS LIST<br>
&gt;<br>
&gt; I need push F9 and execute Title Teste<br>
&gt;<br>
&gt; What I do this?<br>
&gt;<br>
&gt; Thanks<br>
&gt;<br>
&gt; Regards<br>
&gt;<br>
&gt; Gilberto<br>
&gt;<br>
</div>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<br>
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
<br>
Personal git repository: <a href=3D"http://repo.or.cz/w/grub2/phcoder.git" =
target=3D"_blank">http://repo.or.cz/w/grub2/phcoder.git</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--001485f99c3069aae8046eae6841--


