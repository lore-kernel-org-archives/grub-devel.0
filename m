Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gouil-0002Bv-1c
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2006 23:37:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gouih-0002A4-GH
	for grub-devel@gnu.org; Mon, 27 Nov 2006 23:37:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gouig-00029P-Bp
	for grub-devel@gnu.org; Mon, 27 Nov 2006 23:37:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gouif-000293-VE
	for grub-devel@gnu.org; Mon, 27 Nov 2006 23:37:22 -0500
Received: from [199.232.41.67] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1Gor84-000711-HK
	for grub-devel@gnu.org; Mon, 27 Nov 2006 19:47:20 -0500
Received: from [64.233.182.189] (helo=nf-out-0910.google.com)
	by mx20.gnu.org with esmtp (Exim 4.52) id 1GoqBr-0006b9-T9
	for grub-devel@gnu.org; Mon, 27 Nov 2006 18:47:12 -0500
Received: by nf-out-0910.google.com with SMTP id d4so2403035nfe
	for <grub-devel@gnu.org>; Mon, 27 Nov 2006 15:46:10 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=Q1WlyEAnsclq/PT1FpVMvkQONOEHyxRlY1OzJ9BZ51sxQm+gONFHj3yBiUfr1nBHlJF+Y+PI91d7AxazEuOJTxCGtKS3Cn1DiSoxbZwxryH2q/T2XbCr0wmTbsoH/ZSsK6iwoT9uJr8NZkl+tVibRFXh/IqYbQmxmHlwZJGYrTw=
Received: by 10.49.91.14 with SMTP id t14mr7245668nfl.1164671169693;
	Mon, 27 Nov 2006 15:46:09 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Mon, 27 Nov 2006 15:46:09 -0800 (PST)
Message-ID: <212696550611271546u59956c56ya81e908248a4abef@mail.gmail.com>
Date: Tue, 28 Nov 2006 07:46:09 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1164623017.24090.11.camel@colyT43.site>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_13525_19261146.1164671169640"
References: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
	<212696550611270206k3869a96yd4d77be66520dc53@mail.gmail.com>
	<1164623017.24090.11.camel@colyT43.site>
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
X-List-Received-Date: Tue, 28 Nov 2006 04:37:24 -0000

------=_Part_13525_19261146.1164671169640
Content-Type: text/plain; charset=ISO-2022-JP; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi ,Coly:
  Thank you for your answer.
  I have used the command
sys a: c:
then when I boot from the harddisk, an error occure "missing operation
system"
Then I boot from my flash disk and enter the grub
grub>root (hd0,0)
grub>makeactive
grub>chainloader +1
grub>boot
then I entered the DOS.
How can I load the ntldr?



On 11/27/06, colyli <colyli@263.net> wrote:
>
> Wang:
>
> in the grub shell, type:
>
> >chainloader +1
> >boot
>
> this will help you to boot the xp. BTW, maybe you need to re-install the
> grub in your ubuntu.
>
> Coly
>
> 在 2006-11-27一的 18:06 +0800，zhihang wang写道：
> > Nobody?
> >
> > On 11/23/06, zhihang wang <zhihang.wang@gmail.com> wrote:
> >         There are something wrong with my mbr information.
> >         I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot
> >         my pc directly from the hardisk. I can only boot it from my
> >         flash (u) disk.
> >         Because there is a grub for dos on my flash disk, I can use
> >         the grub.
> >         Then I can type
> >         kernel (hd0,1)/vmlinuz root=/dev/hda2
> >         initrd (hd0,1)/initrd.img
> >         boot
> >         So that I can boot my pc and entered the ubuntu.
> >         But how can I enter the xp?
> >         Is it possible?
> >
> >         --
> >         Best Regards
> >         zhihang wang
> >
> >
> >
> > --
> > Best Regards
> > zhihang wang
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Best Regards
zhihang wang

------=_Part_13525_19261146.1164671169640
Content-Type: text/html; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi ,Coly:<br>&nbsp; Thank you for your answer.<br>&nbsp; I have used the command <br>sys a: c:<br>then when I boot from the harddisk, an error occure &quot;missing operation system&quot;<br>Then I boot from my flash disk and enter the grub
<br>grub&gt;root (hd0,0)<br>grub&gt;makeactive<br>grub&gt;chainloader +1<br>grub&gt;boot<br>then I entered the DOS.<br>How can I load the ntldr?<br><br><br><br><div><span class="gmail_quote">On 11/27/06, <b class="gmail_sendername">
colyli</b> &lt;<a href="mailto:colyli@263.net">colyli@263.net</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Wang:<br>
<br>in the grub shell, type:<br><br>&gt;chainloader +1<br>&gt;boot<br><br>this will help you to boot the xp. BTW, maybe you need to re-install the<br>grub in your ubuntu.<br><br>Coly<br><br>在 2006-11-27一的 18:06 +0800，zhihang wang写道：
<br>&gt; Nobody?<br>&gt;<br>&gt; On 11/23/06, zhihang wang &lt;<a href="mailto:zhihang.wang@gmail.com">zhihang.wang@gmail.com</a>&gt; wrote:<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; There are something wrong with my mbr information.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; my pc directly from the hardisk. I can only boot it from my<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; flash (u) disk.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Because there is a grub for dos on my flash disk, I can use<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; the grub.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Then I can type
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kernel (hd0,1)/vmlinuz root=/dev/hda2<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; initrd (hd0,1)/initrd.img<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; boot<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; So that I can boot my pc and entered the ubuntu.<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; But how can I enter the xp?
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Is it possible?<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Best Regards<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; zhihang wang<br>&gt;<br>&gt;<br>&gt;<br>&gt; --<br>&gt; Best Regards<br>&gt; zhihang wang<br>&gt; _______________________________________________
<br>&gt; Grub-devel mailing list<br>&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>&gt; <a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br><br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel
</a><br></blockquote></div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_13525_19261146.1164671169640--


