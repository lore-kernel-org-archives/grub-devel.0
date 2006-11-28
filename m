Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GovVG-00049R-Oc
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 00:27:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GovV8-0003xD-Ip
	for grub-devel@gnu.org; Tue, 28 Nov 2006 00:27:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GovV4-0003qs-EO
	for grub-devel@gnu.org; Tue, 28 Nov 2006 00:27:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GovV2-0003oo-JH
	for grub-devel@gnu.org; Tue, 28 Nov 2006 00:27:21 -0500
Received: from [64.233.182.184] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GovV1-00047J-Dv
	for grub-devel@gnu.org; Tue, 28 Nov 2006 00:27:20 -0500
Received: by nf-out-0910.google.com with SMTP id d4so2481789nfe
	for <grub-devel@gnu.org>; Mon, 27 Nov 2006 21:27:18 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=O1D2CM9qxFzBQ5r22IMG8z+hxGA2pYzr4X30OC27F3rtan6ZBThvgloiN/hBFJhpT1EHP3pXu+p7a7WcmZpYafzaeTieJZsY+NuR7qcft6I7wASapMQR7/YQnsbMW9YcamDEAsRjrT9v+fnCpooUgI3U7I6fXrRL4C0uAPBywmk=
Received: by 10.49.41.18 with SMTP id t18mr4055137nfj.1164691637931;
	Mon, 27 Nov 2006 21:27:17 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Mon, 27 Nov 2006 21:27:17 -0800 (PST)
Message-ID: <212696550611272127y31d65622nb28d2c20eda46662@mail.gmail.com>
Date: Tue, 28 Nov 2006 13:27:17 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <36E12BE9-792F-4690-B82B-F989C88AC851@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_19537_9358212.1164691637875"
References: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
	<212696550611270206k3869a96yd4d77be66520dc53@mail.gmail.com>
	<1164623017.24090.11.camel@colyT43.site>
	<212696550611271546u59956c56ya81e908248a4abef@mail.gmail.com>
	<36E12BE9-792F-4690-B82B-F989C88AC851@gmail.com>
Subject: Re: how can I boot xp with grub? How to load ntldr?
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
X-List-Received-Date: Tue, 28 Nov 2006 05:27:30 -0000

------=_Part_19537_9358212.1164691637875
Content-Type: text/plain; charset=ISO-2022-JP; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

ok. Thank you very much.

On 11/28/06, Andrei E. Warkentin <andrey.warkentin@gmail.com> wrote:
>
> Shouldn't have done that. I'm assuming "sys" here is from Win9X or DOS.
> The bootsector provided by NT looks for a file in the root of the
> partition called "ntldr", which in turn looks for "boot.ini" "ntdetect.com",
> and (obviously) ntoskrnl.exe and the initial drivers loaded.
>
> Basically, if you didn't "sys a: c:", it would have worked just fine (the
> way you chainload from grub looks right). But you overwrote the NT
> bootsector with a DOS/Win9X one that looks for io.sys/msdos.sys. Go boot
> from a Windows installation disk and tell it to repair your system.
>
> Andrei Evgenievich Warkentin
> andrey.warkentin@gmail.com
> Cell: (+1) (847) 321-15-55
>
>
> On 27.11.2006, at 17:46, zhihang wang wrote:
>
> Hi ,Coly:
>   Thank you for your answer.
>   I have used the command
> sys a: c:
> then when I boot from the harddisk, an error occure "missing operation
> system"
> Then I boot from my flash disk and enter the grub
> grub>root (hd0,0)
> grub>makeactive
> grub>chainloader +1
> grub>boot
> then I entered the DOS.
> How can I load the ntldr?
>
>
>
> On 11/27/06, colyli <colyli@263.net> wrote:
> >
> > Wang:
> >
> > in the grub shell, type:
> >
> > >chainloader +1
> > >boot
> >
> > this will help you to boot the xp. BTW, maybe you need to re-install the
> > grub in your ubuntu.
> >
> > Coly
> >
> > 在 2006-11-27一的 18:06 +0800，zhihang wang写道：
> > > Nobody?
> > >
> > > On 11/23/06, zhihang wang <zhihang.wang@gmail.com> wrote:
> > >         There are something wrong with my mbr information.
> > >         I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot
> >
> > >         my pc directly from the hardisk. I can only boot it from my
> > >         flash (u) disk.
> > >         Because there is a grub for dos on my flash disk, I can use
> > >         the grub.
> > >         Then I can type
> > >         kernel (hd0,1)/vmlinuz root=/dev/hda2
> > >         initrd (hd0,1)/initrd.img
> > >         boot
> > >         So that I can boot my pc and entered the ubuntu.
> > >         But how can I enter the xp?
> > >         Is it possible?
> > >
> > >         --
> > >         Best Regards
> > >         zhihang wang
> > >
> > >
> > >
> > > --
> > > Best Regards
> > > zhihang wang
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > http://lists.gnu.org/mailman/listinfo/grub-devel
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
>
> --
> Best Regards
> zhihang wang
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>


-- 
Best Regards
zhihang wang

------=_Part_19537_9358212.1164691637875
Content-Type: text/html; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

ok. Thank you very much.<br><br><div><span class="gmail_quote">On 11/28/06, <b class="gmail_sendername">Andrei E. Warkentin</b> &lt;<a href="mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</a>&gt; wrote:</span>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div style="">Shouldn't have done that. I'm assuming &quot;sys&quot; here is from Win9X or DOS.&nbsp;
<div><br></div><div>The bootsector provided by NT looks for a file in the root of the partition called &quot;ntldr&quot;, which in turn looks for &quot;boot.ini&quot; &quot;<a href="http://ntdetect.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">
ntdetect.com</a>&quot;, and (obviously) ntoskrnl.exe and the initial drivers loaded.&nbsp;</div><div><br></div><div>Basically, if you didn't &quot;sys a: c:&quot;, it would have worked just fine (the way you chainload from grub looks right). But you overwrote the NT bootsector with a DOS/Win9X one that looks for 
io.sys/msdos.sys. Go boot from a Windows installation disk and tell it to repair your system.&nbsp;</div><div><br><div> <span style="border-collapse: separate; border-spacing: 0px; color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant: normal; font-weight: normal; letter-spacing: normal; line-height: normal; text-indent: 0px; text-transform: none; white-space: normal; word-spacing: 0px;">
<div>Andrei Evgenievich Warkentin</div><div><a href="mailto:andrey.warkentin@gmail.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">andrey.warkentin@gmail.com</a></div><div>Cell: (+1) (847) 321-15-55
</div><br></span> </div><br><div><div><span class="e" id="q_10f2ce6376168151_1"><div>On 27.11.2006, at 17:46, zhihang wang wrote:</div><br></span></div><blockquote type="cite"><div><span class="e" id="q_10f2ce6376168151_3">
Hi ,Coly:<br>&nbsp; Thank you for your answer.<br>&nbsp; I have used the command <br>sys a: c:<br>then when I boot from the harddisk, an error occure &quot;missing operation system&quot;<br>Then I boot from my flash disk and enter the grub 
<br>grub&gt;root (hd0,0)<br>grub&gt;makeactive<br>grub&gt;chainloader +1<br>grub&gt;boot<br>then I entered the DOS.<br>How can I load the ntldr?<br><br><br><br><div><span class="gmail_quote">On 11/27/06, <b class="gmail_sendername">
 colyli</b> &lt;<a href="mailto:colyli@263.net" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">colyli@263.net</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Wang:<br> <br>in the grub shell, type:<br><br>&gt;chainloader +1<br>&gt;boot<br><br>this will help you to boot the xp. BTW, maybe you need to re-install the<br>grub in your ubuntu.<br><br>Coly<br><br>在 2006-11-27一的 18:06 +0800，zhihang wang写道： 
<br>&gt; Nobody?<br>&gt;<br>&gt; On 11/23/06, zhihang wang &lt;<a href="mailto:zhihang.wang@gmail.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">zhihang.wang@gmail.com</a>&gt; wrote:<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; There are something wrong with my mbr information.
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot <br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; my pc directly from the hardisk. I can only boot it from my<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; flash (u) disk.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Because there is a grub for dos on my flash disk, I can use
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; the grub.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Then I can type <br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kernel (hd0,1)/vmlinuz root=/dev/hda2<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; initrd (hd0,1)/initrd.img<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; boot<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; So that I can boot my pc and entered the ubuntu.
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; But how can I enter the xp? <br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Is it possible?<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Best Regards<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; zhihang wang<br>&gt;<br>&gt;<br>&gt;<br>&gt; --<br>&gt; Best Regards<br>
&gt; zhihang wang<br>&gt; _______________________________________________ <br>&gt; Grub-devel mailing list<br>&gt; <a href="mailto:Grub-devel@gnu.org" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">
Grub-devel@gnu.org</a><br>&gt; <a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br> <br>
<br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">
http://lists.gnu.org/mailman/listinfo/grub-devel </a><br></blockquote></div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang</span></div><div style="margin: 0px;">_______________________________________________
</div><span class="q"><div style="margin: 0px;">Grub-devel mailing list</div><div style="margin: 0px;"><a href="mailto:Grub-devel@gnu.org" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">Grub-devel@gnu.org
</a></div><div style="margin: 0px;"><a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">http://lists.gnu.org/mailman/listinfo/grub-devel</a></div>
 </span></blockquote></div><br></div></div>
<br>_______________________________________________<br>Grub-devel mailing list<br><a onclick="return top.js.OpenExtLink(window,event,this)" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a onclick="return top.js.OpenExtLink(window,event,this)" href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br><br></blockquote></div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_19537_9358212.1164691637875--


