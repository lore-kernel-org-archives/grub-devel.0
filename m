Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSt98-00066w-Dk
	for mharc-grub-devel@gnu.org; Fri, 30 Jan 2009 08:10:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSt95-00063W-Vq
	for grub-devel@gnu.org; Fri, 30 Jan 2009 08:10:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSt93-0005zg-2d
	for grub-devel@gnu.org; Fri, 30 Jan 2009 08:10:54 -0500
Received: from [199.232.76.173] (port=33871 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSt92-0005zU-Ei
	for grub-devel@gnu.org; Fri, 30 Jan 2009 08:10:52 -0500
Received: from wa-out-1112.google.com ([209.85.146.176]:56263)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LSt91-0005gG-UW
	for grub-devel@gnu.org; Fri, 30 Jan 2009 08:10:52 -0500
Received: by wa-out-1112.google.com with SMTP id k17so210821waf.26
	for <grub-devel@gnu.org>; Fri, 30 Jan 2009 05:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=cgmwXbSdlx92Onw7mLAkqj4TcYVZLllP4O4wNeTa4iA=;
	b=a/wGP8knQQiiGxU0iZYtmdbIVWX9UwZOjAFt3gsA4OzWOo57GRcy1JjIkzZDIbwKMy
	CopxmlB4K1i9AJ+L1LikQOeu8wlgZYIGhEzpTvGhAo+Ud5oSRAN/YsAbDjsl9ivP4GmW
	8//2HCE06h40a7p3hU2zvE76aaPUqVDhnnqm4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=RwfV+RTXmfux5Aipvg7phLCkN1T13dCy/HzJUgPmhC7HmAFnrO4q2ENNeWg95/pH+Z
	fZ/SPggQ0T4XHtYEaSVOKLwoRC0zQkhXn8/yLzEDafOpa7s8lZSV1QPVKJV7xBrY/ajN
	CdLJ+GyrreaAi1QZ/hwqtjClC9nYiKq5mkV+8=
MIME-Version: 1.0
Received: by 10.114.211.1 with SMTP id j1mr765113wag.176.1233321050334; Fri, 
	30 Jan 2009 05:10:50 -0800 (PST)
In-Reply-To: <BLU134-W13BABB9AD00019A654F80BBBC60@phx.gbl>
References: <BLU134-W13BABB9AD00019A654F80BBBC60@phx.gbl>
Date: Sat, 31 Jan 2009 00:10:50 +1100
Message-ID: <48f46e890901300510r36170394q7c22008a8bacb8a4@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364584f61968120461b2efa6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 on MacBook4,1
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
X-List-Received-Date: Fri, 30 Jan 2009 13:10:56 -0000

--0016364584f61968120461b2efa6
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

Hi,
 I have the same results on different Apple Macs - hung after the refit boo=
t
screen "Starting grub.efi ". ( Stops in startup.S )
grub2 rev 1952 --with-platform=3Defi --target=3Dx86_64
------------
 MacBook Pro 4,1
 Boot ROM Version: MBP41.00C1.B03
 SMC Version: 1.28f1

 GeForce 8600M GT
 Vendor: NVIDIA (0x10de)
 Resolution: 1920 x 1200
-------------
 iMac8,1
 Boot ROM Version: IM81.00C1.B00
 SMC Version: 1.30f

 ATI Radeon HD 2600 Pro
 Vendor: ATI (0x1002)
 Resolution: 1920 x 1200
------------

The same build runs on earlier 64bit EFI Macbooks.
(with other problems later booting kernel ).

Peter Cros

On Fri, Jan 30, 2009 at 10:42 PM, <pistacchietto@hotmail.com> wrote:

>
>     Hi,
>     I tried grub2 rev 1962 on my
> MacBook4,1
> Boot ROM Version:    MB41.00C1.B00
> SMC Version:    1.31f0
>
> I copied grub.efi mod files to grub folder in efi folder (I use refit 0.1=
2)
> When I select start from grub.efi I'm unable to get grub prompt
> because it stop to "starting grub.efi" without any messages
>
> Thanks
> Davide
>
> ------------------------------
> check out the rest of the Windows Live=99. More than mail=96Windows Live=
=99 goes
> way beyond your inbox. More than messages<http://www.microsoft.com/window=
s/windowslive/>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0016364584f61968120461b2efa6
Content-Type: text/html; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

<div>Hi,</div><div>&nbsp;I have the same results on different Apple Macs - =
hung after the refit boot screen &quot;Starting grub.efi &quot;. ( Stops in=
 startup.S )</div><div>grub2 rev 1952 --with-platform=3Defi --target=3Dx86_=
64</div>
<div>------------</div><div>&nbsp;MacBook Pro 4,1</div><div>&nbsp;Boot ROM =
Version:<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>MB=
P41.00C1.B03</div><div>&nbsp;SMC Version:<span class=3D"Apple-tab-span" sty=
le=3D"white-space:pre">	</span>1.28f1</div>
<div><br></div><div>&nbsp;GeForce 8600M GT</div><div>&nbsp;Vendor:<span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre">	</span>NVIDIA (0x10de)</di=
v><div>&nbsp;Resolution:<span class=3D"Apple-tab-span" style=3D"white-space=
:pre">	</span>1920 x 1200</div>
<div>-------------</div><div>&nbsp;iMac8,1</div><div>&nbsp;Boot ROM Version=
:<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>IM81.00C1=
.B00</div><div>&nbsp;SMC Version:<span class=3D"Apple-tab-span" style=3D"wh=
ite-space:pre">	</span>1.30f</div>
<div><br></div><div>&nbsp;ATI Radeon HD 2600 Pro</div><div>&nbsp;Vendor:<sp=
an class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>ATI (0x1002)<=
/div><div>&nbsp;Resolution:<span class=3D"Apple-tab-span" style=3D"white-sp=
ace:pre">	</span>1920 x 1200</div>
<div>------------</div><div><br></div><div>The same build runs on earlier 6=
4bit EFI Macbooks.</div><div>(with other problems later booting kernel ).</=
div><div><br></div><div>Peter Cros</div><div><br></div><div class=3D"gmail_=
quote">
On Fri, Jan 30, 2009 at 10:42 PM,  <span dir=3D"ltr">&lt;<a href=3D"mailto:=
pistacchietto@hotmail.com">pistacchietto@hotmail.com</a>&gt;</span> wrote:<=
br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex;">




<div>
&nbsp; <br>&nbsp;&nbsp;&nbsp; Hi,<br>&nbsp;&nbsp;&nbsp; I tried grub2 rev 1=
962 on my <br>MacBook4,1 <br>Boot ROM Version:&nbsp;&nbsp;&nbsp; MB41.00C1.=
B00 <br>SMC Version:&nbsp;&nbsp;&nbsp; 1.31f0<br><br>I copied grub.efi mod =
files to grub folder in efi folder (I use refit 0.12)<br>When I select star=
t from grub.efi I&#39;m unable to get grub prompt<br>
because it stop to &quot;starting grub.efi&quot; without any messages<br><b=
r>Thanks <br>Davide<br><br><hr>check out the rest of the Windows Live=99.
More than mail=96Windows Live=99 goes way beyond your inbox.
 <a href=3D"http://www.microsoft.com/windows/windowslive/" target=3D"_blank=
">More than messages</a></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0016364584f61968120461b2efa6--


