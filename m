Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMyyM-0002Vb-NV
	for mharc-grub-devel@gnu.org; Wed, 14 Jan 2009 01:11:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMyyK-0002Th-1p
	for grub-devel@gnu.org; Wed, 14 Jan 2009 01:11:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMyyI-0002RM-0f
	for grub-devel@gnu.org; Wed, 14 Jan 2009 01:11:23 -0500
Received: from [199.232.76.173] (port=40675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMyyH-0002R9-Eo
	for grub-devel@gnu.org; Wed, 14 Jan 2009 01:11:21 -0500
Received: from mail-bw0-f16.google.com ([209.85.218.16]:52666)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LMyyG-00017Q-PU
	for grub-devel@gnu.org; Wed, 14 Jan 2009 01:11:21 -0500
Received: by bwz9 with SMTP id 9so66404bwz.18
	for <grub-devel@gnu.org>; Tue, 13 Jan 2009 22:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=EfHN3YM2bLpZ5cCD0Ts6tC4JJ6IQPjbt1BCXk47Dy7Y=;
	b=VmjEcs5Vufo+HgbnBI/YS35iL2myGFQC/qnPB+4ux67daN2OS6PvsWxFXAsP4UMSQB
	rKWj5UhXLvVQHsYso8WD3bxLzR4aqB6N+JMxcP0JniI3Nr81jJ7J4E056v4276EKfNGg
	IxAb2On1QTgeXKLCrtV2yjW0YlzSB5ChEs+ug=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Ny5B0IiVGz2pNQt/q4iOqq8035fddsDXNG5Lf+Msxvk6JqlcuOWB5phfOdWhgSaFiz
	Ee7vGqqdzz3Ix+7d4/321iOwM+T4JxyEV5OUJmA1Dco4QUM0nUf/v+xP8SVkapY1U8ib
	9p2XZfEGP8qDVwBCogfSL8MsZJXcRR3COrgmg=
MIME-Version: 1.0
Received: by 10.181.135.12 with SMTP id m12mr263768bkn.34.1231913477712; Tue, 
	13 Jan 2009 22:11:17 -0800 (PST)
In-Reply-To: <90cb5db20901121206y5d686d7at679d5e73cbe0ac3@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
	<200901081659.34166.turkersezer@tsdesign.info>
	<90cb5db20901081332x16ef7321va2a68e3f3f37cdbd@mail.gmail.com>
	<ca0f59980901082236s185c5aaeyc239d8e7dd8f3f01@mail.gmail.com>
	<48f46e890901091606k3f2ad81btef4ccc4f2a6e1bd0@mail.gmail.com>
	<90cb5db20901121206y5d686d7at679d5e73cbe0ac3@mail.gmail.com>
Date: Wed, 14 Jan 2009 17:11:17 +1100
Message-ID: <48f46e890901132211o393dddc6o1c58503e8dca136b@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636457c723bac0704606b35ef
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Wed, 14 Jan 2009 06:11:24 -0000

--001636457c723bac0704606b35ef
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Those numbers look better.
Hanging at that stage can be due to incorrect boot command - trying to boot
a kernel which requires an initrd. (not the only possibility).

In my case I use -

linux /vmlinuz root=/dev/sda3 video=efifb
initrd /initrd.img

If I try to boot without initrd I get your result.


On Tue, Jan 13, 2009 at 7:06 AM, Ziling Zhao <zilingzhao@gmail.com> wrote:

> On Fri, Jan 9, 2009 at 4:06 PM, peter cros <pxwpxw8@gmail.com> wrote:
>
>> It all seems a bit strange,
>>  [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
>>  Size=50 MB - very big kernel if it is true.
>>
>>
>> On Fri, Jan 9, 2009 at 5:36 PM, Bean <bean123ch@gmail.com> wrote:
>>
>>> On Fri, Jan 9, 2009 at 5:32 AM, Ziling Zhao <zilingzhao@gmail.com>
>>> wrote:
>>> > I haven't had much success with testing directly on the XServe that I
>>> have
>>> > here, but I was able to get as far as getting grub to show up. However,
>>> it
>>> > stalls after:
>>> >
>>> >      [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
>>> > Video mode: 180x1050-32@0
>>> > Video frame buffer: f0000000
>>> >
>>> > Just as far as I can get the Mac Pro. I don't exactly have a macbook to
>>> test
>>> > on, so I don't know if I'm just doing something wrong, or the Mac
>>> > Pro/XServes are just different. Of course, using refit works on the mac
>>> > pros, but applying the same process to the XServes didn't work.
>>> >
>>> > I've attached my .config just in case someone wants to look it over, I
>>> > believe I have all the EFI stuff in there.
>>>
>>> Hi,
>>>
>>> The video mode line doesn't seem to be valid, so I guess xserver is
>>> indeed different.
>>>
>>> Fedora also have efi loader, which is basically some hacking with grub
>>> legacy. Perhaps you can try that and see if it works.
>>>
>>> --
>>> Bean
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
> I've just checked the kernel's size, and nothing is 50MB.
>
> After fiddling, now it says. (for x86 kernel) 3.5MB
>
>     [Linux-bzImage, setup=0x3000, size=0x367f70]
> Video mode: 1280x1024-32@0
> Video frame buffer: f0000000
>
> The x86_64 kernel has:
>
>     [Linux-bzImage, setup=0x2c00, size=0x2ff470]
> Video mode: 1280x1024-32@0
> Video frame buffer: f0000000
>
>
> --
> ~Ziling Zhao
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001636457c723bac0704606b35ef
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Those numbers look better.</div><div>Hanging at that stage can be due =
to incorrect boot command - trying to boot a kernel which requires an initr=
d. (not the only possibility).</div><div><br></div><div>In my case I use -<=
/div>
<div><br></div><div>linux /vmlinuz root=3D/dev/sda3 video=3Defifb</div><div=
>initrd /initrd.img</div><div><br></div><div>If I try to boot without initr=
d I get your result.</div><div><br></div><br><div class=3D"gmail_quote">On =
Tue, Jan 13, 2009 at 7:06 AM, Ziling Zhao <span dir=3D"ltr">&lt;<a href=3D"=
mailto:zilingzhao@gmail.com">zilingzhao@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div><div></div><div class=3D"Wj3C7c">On Fr=
i, Jan 9, 2009 at 4:06 PM, peter cros <span dir=3D"ltr">&lt;<a href=3D"mail=
to:pxwpxw8@gmail.com" target=3D"_blank">pxwpxw8@gmail.com</a>&gt;</span> wr=
ote:<br>
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"borde=
r-left:1px solid rgb(204, 204, 204);margin:0pt 0pt 0pt 0.8ex;padding-left:1=
ex">
It all seems a bit strange,&nbsp;<div><div><div><br></div><div>&nbsp;[Linux=
-bzImage, setup=3D0x2c00, size=3D0x2ff4701]</div></div><div>&nbsp;Size=3D50=
 MB - very big kernel if it is true.</div><div><div></div><div>
<div><br></div><br><div class=3D"gmail_quote">On Fri, Jan 9, 2009 at 5:36 P=
M, Bean <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com" target=
=3D"_blank">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left:1px solid rgb(204, 2=
04, 204);margin:0pt 0pt 0pt 0.8ex;padding-left:1ex"><div>On Fri, Jan 9, 200=
9 at 5:32 AM, Ziling Zhao &lt;<a href=3D"mailto:zilingzhao@gmail.com" targe=
t=3D"_blank">zilingzhao@gmail.com</a>&gt; wrote:<br>



&gt; I haven&#39;t had much success with testing directly on the XServe tha=
t I have<br>
&gt; here, but I was able to get as far as getting grub to show up. However=
, it<br>
&gt; stalls after:<br>
&gt;<br>
&gt; &nbsp; &nbsp; &nbsp;[Linux-bzImage, setup=3D0x2c00, size=3D0x2ff4701]<=
br>
&gt; Video mode: 180x1050-32@0<br>
&gt; Video frame buffer: f0000000<br>
&gt;<br>
&gt; Just as far as I can get the Mac Pro. I don&#39;t exactly have a macbo=
ok to test<br>
&gt; on, so I don&#39;t know if I&#39;m just doing something wrong, or the =
Mac<br>
&gt; Pro/XServes are just different. Of course, using refit works on the ma=
c<br>
&gt; pros, but applying the same process to the XServes didn&#39;t work.<br=
>
&gt;<br>
&gt; I&#39;ve attached my .config just in case someone wants to look it ove=
r, I<br>
&gt; believe I have all the EFI stuff in there.<br>
<br>
</div>Hi,<br>
<br>
The video mode line doesn&#39;t seem to be valid, so I guess xserver is<br>
indeed different.<br>
<br>
Fedora also have efi loader, which is basically some hacking with grub<br>
legacy. Perhaps you can try that and see if it works.<br>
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
</div></div></blockquote></div><br></div></div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div>I&#39;ve just checked the kernel&#39=
;s size, and nothing is 50MB.<br>
<br>
After fiddling, now it says. (for x86 kernel) 3.5MB<br>
<br>
&nbsp;&nbsp;&nbsp; [Linux-bzImage, setup=3D0x3000, size=3D0x367f70]<br>
Video mode: 1280x1024-32@0<br>
Video frame buffer: f0000000<br><br>The x86_64 kernel has:<br><br>&nbsp;&nb=
sp;&nbsp; [Linux-bzImage, setup=3D0x2c00, size=3D0x2ff470]<br>Video mode: 1=
280x1024-32@0<br>

Video frame buffer: f0000000<br><br><br>-- <br><font color=3D"#888888">~Zil=
ing Zhao<br> <br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--001636457c723bac0704606b35ef--


