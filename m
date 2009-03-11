Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhDiV-0004Q0-2C
	for mharc-grub-devel@gnu.org; Tue, 10 Mar 2009 21:58:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhDiT-0004OR-5p
	for grub-devel@gnu.org; Tue, 10 Mar 2009 21:58:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhDiQ-0004La-Hk
	for grub-devel@gnu.org; Tue, 10 Mar 2009 21:58:39 -0400
Received: from [199.232.76.173] (port=34696 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhDiQ-0004LX-Ej
	for grub-devel@gnu.org; Tue, 10 Mar 2009 21:58:38 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:37343)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LhDiP-00079i-TH
	for grub-devel@gnu.org; Tue, 10 Mar 2009 21:58:38 -0400
Received: by wf-out-1314.google.com with SMTP id 28so2654901wfc.24
	for <grub-devel@gnu.org>; Tue, 10 Mar 2009 18:58:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=pZLKiyO5HF3DGbjjblRPRJpC7j+daPtLtLuJLWEW3s0=;
	b=gODmOqa2j31PlUF2QDvanzLQWm8V9douFCn/OXTDbaU2YmVVlr93Ziqc5HhzFXw8Vm
	dlPKzgRPEu7adUAtOGBTEN4HwSSAjwRQCQSuEJVyu0x9eSXNIQrZTnlz5s7VFKapSSyA
	g7h3m03fkMoU0YDKSQ/7o/R533aURYwt2YUOQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=IiX6erLxfzzz9FEqmSfUDmWbbhrq9h7COusVUWhzXqq/kgEUJom3rMtfG0q47Dw728
	LMoPAP0WXfnyPAZgGkJAnD8HzLv/yQCt+pmAOM59ousiOUrvYQd43COAosRTLkHftsWm
	Iapn3VtnI4oAiLFojPGopDZ6tqEh76vK0VrKI=
MIME-Version: 1.0
Received: by 10.142.58.20 with SMTP id g20mr3405732wfa.191.1236736716370; Tue, 
	10 Mar 2009 18:58:36 -0700 (PDT)
In-Reply-To: <gp6u7p$sc8$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
Date: Wed, 11 Mar 2009 12:58:36 +1100
Message-ID: <48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e8ffd2a8f3bc0464ce34cf
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Wed, 11 Mar 2009 01:58:41 -0000

--001636e8ffd2a8f3bc0464ce34cf
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,


Try the other instructions for MacBook


http://grub.enbug.org/TestingOnMacbook ( recentlu updated )

including bless --folder --file --setBoot

(not --mount)


Some more tests done at ubuntuforums.org

http://ubuntuforums.org/showthread.php?t=995704


On Wed, Mar 11, 2009 at 10:48 AM, Grant Edwards <grante@visi.com> wrote:

> On 2009-03-10, Grant Edwards <grante@visi.com> wrote:
>
> > I installed EFI grub (svn r2024) on a Mac Mini (1.8GHz Core 2
> > Duo) following the instructions at http://grub.enbug.org/TestingOnEFI.
> >
> > Grub seems to work fine: the menu works, and I can either boot
> > a Linux kernel or I can "chainload" OS X via
> /usr/standalone/i386/boot.efi.
>
> One more problem I haven't figured out: the control keys don't
> work (known issue), so after you've edited a menu entry, how do
> you boot it?
>
> --
> Grant Edwards                   grante             Yow! Quick, sing me the
>                                  at               BUDAPEST NATIONAL
> ANTHEM!!
>                               visi.com
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--001636e8ffd2a8f3bc0464ce34cf
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica">Hi,</p=
><p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica"><br><=
/p><p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica">Try=
 the other instructions for MacBook</p>

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica; min-he=
ight: 14.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica"><a hre=
f=3D"http://grub.enbug.org/TestingOnMacbook">http://grub.enbug.org/TestingO=
nMacbook</a> ( recentlu updated )</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica">includ=
ing bless --folder --file --setBoot</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica">(not -=
-mount)</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica; min-he=
ight: 14.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica">Some m=
ore tests done at <a href=3D"http://ubuntuforums.org">ubuntuforums.org</a><=
/p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Helvetica"><a hre=
f=3D"http://ubuntuforums.org/showthread.php?t=3D995704">http://ubuntuforums=
.org/showthread.php?t=3D995704</a></p><div><span class=3D"Apple-style-span"=
 style=3D"font-family: Helvetica; font-size: 12px;"><br>
</span></div><br><div class=3D"gmail_quote">On Wed, Mar 11, 2009 at 10:48 A=
M, Grant Edwards <span dir=3D"ltr">&lt;<a href=3D"mailto:grante@visi.com">g=
rante@visi.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">On 2009-03-10, Grant Edwards &lt;<a href=3D"mailto:grante=
@visi.com">grante@visi.com</a>&gt; wrote:<br>
<br>
&gt; I installed EFI grub (svn r2024) on a Mac Mini (1.8GHz Core 2<br>
&gt; Duo) following the instructions at <a href=3D"http://grub.enbug.org/Te=
stingOnEFI" target=3D"_blank">http://grub.enbug.org/TestingOnEFI</a>.<br>
&gt;<br>
&gt; Grub seems to work fine: the menu works, and I can either boot<br>
&gt; a Linux kernel or I can &quot;chainload&quot; OS X via /usr/standalone=
/i386/boot.efi.<br>
<br>
</div>One more problem I haven&#39;t figured out: the control keys don&#39;=
t<br>
work (known issue), so after you&#39;ve edited a menu entry, how do<br>
you boot it?<br>
<font color=3D"#888888"><br>
--<br>
Grant Edwards =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grante =A0 =A0 =A0 =A0 =
=A0 =A0 Yow! Quick, sing me the<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0at =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 BUDAPEST NATIONAL ANTHEM!!<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 <a href=3D"htt=
p://visi.com" target=3D"_blank">visi.com</a><br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--001636e8ffd2a8f3bc0464ce34cf--


