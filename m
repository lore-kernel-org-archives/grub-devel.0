Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZOnr-0003Cn-Ia
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2009 07:11:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZOnp-0003C2-Oe
	for grub-devel@gnu.org; Tue, 17 Feb 2009 07:11:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZOno-0003BI-3v
	for grub-devel@gnu.org; Tue, 17 Feb 2009 07:11:53 -0500
Received: from [199.232.76.173] (port=50968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZOnn-0003BF-Ua
	for grub-devel@gnu.org; Tue, 17 Feb 2009 07:11:51 -0500
Received: from wa-out-1112.google.com ([209.85.146.180]:29674)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LZOnn-0000wL-BY
	for grub-devel@gnu.org; Tue, 17 Feb 2009 07:11:51 -0500
Received: by wa-out-1112.google.com with SMTP id k17so1320694waf.26
	for <grub-devel@gnu.org>; Tue, 17 Feb 2009 04:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=0+sKtFX+ksq6fgAuLLSoIcMStCDeWelsphtcXIBJUTU=;
	b=LALWmZQuzX0pijlq7bUlpBzjV67qU266CuefnWn3q800DBIzni6/HlnFrjxQTSt1rm
	B99MH44HedNH3IWh2TXmnn1Cbs/8q6+8yFTcqacyMzMRZ4zYovT0mGtEznve7z/res8a
	6q3wYEp5cVnTudOgWYaY1LM9o+gCTZ6w5KnVE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=E03nlgNX1J6I9cZyOFTJD5QVPgqAYq1Cn6vUGFFfmWnmQ4Rwd2/3TRS7ZB4MhqGUJp
	X6wkkGzxnNVdXWyom7XhE2hfIZ/hYSMtGs9IjAeIYt+VWUPvhznRdoEfcZiO/6vA+g4O
	PmaQBSjFtdQQ2Nytp9/ghh1HvPMRIdKjawskc=
MIME-Version: 1.0
Received: by 10.114.24.1 with SMTP id 1mr2594868wax.179.1234872710263; Tue, 17 
	Feb 2009 04:11:50 -0800 (PST)
In-Reply-To: <48f46e890902162101q7f4a2feau443791fe27ff0014@mail.gmail.com>
References: <4999EE71.100@gmail.com>
	<48f46e890902161856p59ea40acxdb26903f02d3238f@mail.gmail.com>
	<ca0f59980902161902s183101b7jed2df851f0652d21@mail.gmail.com>
	<48f46e890902162101q7f4a2feau443791fe27ff0014@mail.gmail.com>
Date: Tue, 17 Feb 2009 23:11:50 +1100
Message-ID: <48f46e890902170411x6664a5ei561c75033b0a4886@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f3be623cf2d904631c3512
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub_machine_fini on efi systems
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
X-List-Received-Date: Tue, 17 Feb 2009 12:11:54 -0000

--001485f3be623cf2d904631c3512
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Update - with Imac8,1 booting linux now with 4GB RAM,
the linux load video settings shown for 4GB RAM (with blank boot linux video
screen) are now

Video mode 1920x1200 - 32@60
Video frame buffer: d0520000    ( was 0x90520000 for 2GB RAM )

The VFB value needs changing again, when I have the source update to enable
running with 4GB.

On Tue, Feb 17, 2009 at 4:01 PM, Peter Cros <pxwpxw8@gmail.com> wrote:

> 1. Initially - With 2GB RAM
>
> Imac8,1 has 256MB VRAM Radeon HD2600 1920x1200
> MBP4,1 has 512MB VRAM Nvidia 8600 1920x1200
>
> Imac8,1 grub boot linux shows Video frame buffer at 90520000 and blank
> screen.
>
> MBP4,1  gives 90000000 and scrambled video.
>
> 2. By overriding video_base  to set it at 2GB
>
> grub_linux_setup_video ()
>
> video_base = 0;
>   grub_pci_iterate (grub_find_video_card);
> /* override */
> video_base = 0x80000000;
>
> Result  -
> MBP gets readable text screens from kernel boot and init.
> Imac gets scrambled video (better than nothing)
>
> 3. further fiddling with
> grub_linux_setup_video()
>
> params->lfb_line_len = 8192;
>  changed fromm 8192 to = width*4 gets clear script for Imac, but MBP wants
> 8192.
>
> 4. The results with 4GB RAM will differ I expect, and later effects unknown
> as the linux initialization is not completing (other issues with libata).
>
>
> On Tue, Feb 17, 2009 at 2:02 PM, Bean <bean123ch@gmail.com> wrote:
>
>> On Tue, Feb 17, 2009 at 10:56 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>> > There is also a problem with Apple 64 bit grub.efi booting ubuntu 2.6.27
>> > linux in which the kernel is booted and starting but all video is lost
>> after
>> > the boot command. I don't know if there may be a connection.
>> >  A temporary fix is to change Video frame buufer settings in
>> > /loader/i386/efi/linux.c:
>> > grub_find_video_card and grub_linux_setup_video
>> > Then proceeds to the next bug (libata hangup during initrd ).
>>
>> Hi,
>>
>> What's your frame buffer address, does grub_find_video_card detect it
>> wrong ?
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Cros
>



-- 
Cros (pxw)

--001485f3be623cf2d904631c3512
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Update - with Imac8,1 booting linux now with 4GB RAM, <br>the linux load vi=
deo settings shown for 4GB RAM (with blank boot linux video screen) are now=
<br><br>Video mode 1920x1200 - 32@60<br>Video frame buffer: d0520000&nbsp;&=
nbsp;&nbsp; ( was 0x90520000 for 2GB RAM )<br>
<br>The VFB value needs changing again, when I have the source update to en=
able running with 4GB.<br><br><div class=3D"gmail_quote">On Tue, Feb 17, 20=
09 at 4:01 PM, Peter Cros <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@g=
mail.com">pxwpxw8@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div>1. Initially=
 - With 2GB RAM</div><div><br></div><div>Imac8,1 has 256MB VRAM Radeon HD26=
00 1920x1200</div>
<div>MBP4,1 has 512MB VRAM Nvidia 8600 1920x1200</div><div><br></div><div>I=
mac8,1 grub boot linux shows Video frame buffer at 90520000 and blank scree=
n.</div>
<div><br></div><div>MBP4,1 &nbsp;gives 90000000 and scrambled video.</div><=
div><br></div><div>2. By overriding video_base &nbsp;to set it at 2GB</div>=
<div><br></div><div>grub_linux_setup_video ()</div><div><br></div><div>vide=
o_base =3D 0;</div>

<div>&nbsp;&nbsp;grub_pci_iterate (grub_find_video_card);</div><div>/* over=
ride */</div><div>video_base =3D 0x80000000;</div><div><br></div><div>Resul=
t &nbsp;-&nbsp;</div><div>MBP gets readable text screens from kernel boot a=
nd init.</div><div>

Imac gets scrambled video (better than nothing)&nbsp;</div><div><br></div><=
div>3. further fiddling with</div><div>grub_linux_setup_video()</div><div><=
br></div><div>params-&gt;lfb_line_len =3D 8192;</div><div>&nbsp;changed fro=
mm 8192 to =3D width*4 gets clear script for Imac, but MBP wants 8192.</div=
>

<div><br></div><div>4. The results with 4GB RAM will differ I expect, and l=
ater effects unknown as the linux initialization is not completing (other i=
ssues with libata).</div><div><div></div><div class=3D"Wj3C7c"><div><br>
</div><br><div class=3D"gmail_quote">On Tue, Feb 17, 2009 at 2:02 PM, Bean =
<span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com" target=3D"_bla=
nk">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div>On Tue, Feb =
17, 2009 at 10:56 AM, Peter Cros &lt;<a href=3D"mailto:pxwpxw8@gmail.com" t=
arget=3D"_blank">pxwpxw8@gmail.com</a>&gt; wrote:<br>


&gt; There is also a problem with Apple 64 bit grub.efi booting ubuntu 2.6.=
27<br>
&gt; linux in which the kernel is booted and starting but all video is lost=
 after<br>
&gt; the boot command. I don&#39;t know if there may be a connection.<br>
&gt; &nbsp;A temporary fix is to change Video frame buufer settings in<br>
&gt; /loader/i386/efi/linux.c:<br>
&gt; grub_find_video_card and grub_linux_setup_video<br>
&gt; Then proceeds to the next bug (libata hangup during initrd ).<br>
<br>
</div>Hi,<br>
<br>
What&#39;s your frame buffer address, does grub_find_video_card detect it w=
rong ?<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br></div></div>-- <br=
><font color=3D"#888888">Cros<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><b=
r><br>

--001485f3be623cf2d904631c3512--


