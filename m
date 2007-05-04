Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hk4Yc-0006CB-V0
	for mharc-grub-devel@gnu.org; Fri, 04 May 2007 16:39:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hk4Ya-0006B6-RI
	for grub-devel@gnu.org; Fri, 04 May 2007 16:39:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hk4YZ-0006AR-Ib
	for grub-devel@gnu.org; Fri, 04 May 2007 16:39:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hk4YZ-0006AM-CI
	for grub-devel@gnu.org; Fri, 04 May 2007 16:39:11 -0400
Received: from wx-out-0506.google.com ([66.249.82.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jyckcrl@gmail.com>) id 1Hk4Rt-0000AI-3i
	for grub-devel@gnu.org; Fri, 04 May 2007 16:32:17 -0400
Received: by wx-out-0506.google.com with SMTP id s17so906948wxc
	for <grub-devel@gnu.org>; Fri, 04 May 2007 13:32:01 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=kZn5UBGI8m5K6A1eOSTfXK+aHPv24x+dYAZQc0QITOkzs3GnRds6jNGjApC0TQm7e4FhncK323Q0b2U1RTgSgtgt4abXgaRahAbTNZRyN7jcfIp6NP8tyjP0duPRaLyPZrbwWkxNBq596AyHIqxmHTKdTfojQIKWcVllyCV3RsU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=E+nsSLWjK56lj+FParLz4MLBCume3j73Tyq/Tp0ylstwi4kA3rdXKdxoRaEH7EedsHKHFLB68abV2fPJGMfBSW0x/SBWDXMaEoOpmxj6Mq5zeFMwzYGrjoi7BLiVvAbXsp7JNo8DEGW1eX60M+2VE6AjXNH3Rvnl/oDL1PDueoE=
Received: by 10.90.49.19 with SMTP id w19mr3817211agw.1178310720704;
	Fri, 04 May 2007 13:32:00 -0700 (PDT)
Received: by 10.90.100.11 with HTTP; Fri, 4 May 2007 13:32:00 -0700 (PDT)
Message-ID: <5f4e66f70705041332s2d42eb9ava289910ed5ae339a@mail.gmail.com>
Date: Fri, 4 May 2007 22:32:00 +0200
From: "=?ISO-8859-1?Q?Javier_Rodr=EDguez_S=E1nchez?=" <jyckcrl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <5f4e66f70705030727u12b40f5al56260660d5afce95@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_30055_29198874.1178310720624"
References: <20070501191808.GA19766@aragorn>
	<5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
	<20070503141708.GA1668@aragorn>
	<5f4e66f70705030727u12b40f5al56260660d5afce95@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GPT on PC/BIOS computers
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
X-List-Received-Date: Fri, 04 May 2007 20:39:13 -0000

------=_Part_30055_29198874.1178310720624
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello, I have tried the patch and it works well, but I have one question.
It's necessary  to be a MBR partition scheme? because I  need a MBR
emulation from the GPT scheme to Grub2 loader works. If I only let the GPT
scheme with the EFI protective partition on MBR, grub doesn't find any
bootable device.

Bye

2007/5/3, Javier Rodr=EDguez S=E1nchez <jyckcrl@gmail.com>:
>
> Great!, now It compile, when I return to home, I will try it on my
> MacBookPro. When I have the results I will post them here.
>
> Thanks
>
> 2007/5/3, Robert Millan < rmh@aybabtu.com>:
> >
> > On Thu, May 03, 2007 at 03:33:58PM +0200, Javier Rodr=EDguez S=E1nchez
> > wrote:
> > > Hello Robert,
> > >
> > > I have applied the patch to the latest CVS rev. but when I compile
> > grub2 I
> > > get this error:
> > >
> > > grub_setup-util_i386_pc_grub_setup.o: In function `main':
> > > /usr/src/grub2/util/i386/pc/grub- setup.c:666: undefined reference to
> > > `grub_gpt_partition_map_init'
> > > /usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined reference to
> > > `grub_gpt_partition_map_fini'
> > > collect2: ld returned 1 exit status
> > > make: *** [grub-setup] Error 1
> >
> > Did you regenerate conf/i386-pc.mk ?
> >
> >   ruby genmk.rb < conf/i386-pc.rmk > conf/i386-pc.mk
> >
> > --
> > Robert Millan
> >
> > My spam trap is honeypot@aybabtu.com.  Note: this address is only
> > intended
> > for spam harvesters.  Writing to it will get you added to my black list=
.
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>

------=_Part_30055_29198874.1178310720624
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello, I have tried the patch and it works well, but I have one question. I=
t&#39;s necessary&nbsp; to be a MBR partition scheme? because I&nbsp; need =
a MBR emulation from the GPT scheme to Grub2 loader works. If I only let th=
e GPT scheme with the EFI protective partition on MBR, grub doesn&#39;t fin=
d any bootable device.
<br><br>Bye<br><br><div><span class=3D"gmail_quote">2007/5/3, Javier Rodr=
=EDguez S=E1nchez &lt;<a href=3D"mailto:jyckcrl@gmail.com">jyckcrl@gmail.co=
m</a>&gt;:</span><blockquote class=3D"gmail_quote" style=3D"border-left: 1p=
x solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Great!, now It compile, when I return to home, I will try it on my MacBookP=
ro. When I have the results I will post them here.<br><br>Thanks<br><br><di=
v><span class=3D"gmail_quote">2007/5/3, Robert Millan &lt;<a href=3D"mailto=
:rmh@aybabtu.com" target=3D"_blank" onclick=3D"return top.js.OpenExtLink(wi=
ndow,event,this)">

rmh@aybabtu.com</a>&gt;:</span><div><span class=3D"e" id=3D"q_11252567b019a=
ff9_1"><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rg=
b(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Thu, Ma=
y 03, 2007 at 03:33:58PM +0200, Javier Rodr=EDguez S=E1nchez wrote:
<br>&gt; Hello Robert,<br>&gt;<br>&gt; I have applied the patch to the late=
st CVS rev. but when I compile grub2 I<br>&gt; get this error:<br>&gt;<br>&=
gt; grub_setup-util_i386_pc_grub_setup.o: In function `main&#39;:<br>&gt; /=
usr/src/grub2/util/i386/pc/grub-
setup.c:666: undefined reference to<br>&gt; `grub_gpt_partition_map_init&#3=
9;<br>&gt; /usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined referenc=
e to<br>&gt; `grub_gpt_partition_map_fini&#39;<br>&gt; collect2: ld returne=
d 1 exit status
<br>&gt; make: *** [grub-setup] Error 1<br><br>Did you regenerate conf/i386=
-<a href=3D"http://pc.mk" target=3D"_blank" onclick=3D"return top.js.OpenEx=
tLink(window,event,this)">pc.mk</a> ?<br><br>&nbsp;&nbsp;ruby genmk.rb &lt;=
 conf/i386-
pc.rmk &gt; conf/i386-<a href=3D"http://pc.mk" target=3D"_blank" onclick=3D=
"return top.js.OpenExtLink(window,event,this)">pc.mk</a><br><br>--<br>Rober=
t Millan
<br><br>My spam trap is <a href=3D"mailto:honeypot@aybabtu.com" target=3D"_=
blank" onclick=3D"return top.js.OpenExtLink(window,event,this)">honeypot@ay=
babtu.com</a>.&nbsp;&nbsp;Note: this address is only intended<br>for spam h=
arvesters.&nbsp;&nbsp;Writing to it will get you added to my black list.
<br><br><br>_______________________________________________
<br>Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org" target=
=3D"_blank" onclick=3D"return top.js.OpenExtLink(window,event,this)">Grub-d=
evel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/grub-d=
evel" target=3D"_blank" onclick=3D"return top.js.OpenExtLink(window,event,t=
his)">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote>
</span></div></div><br>
</blockquote></div><br>

------=_Part_30055_29198874.1178310720624--


