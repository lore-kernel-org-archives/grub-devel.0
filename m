Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMT3X-0006DT-3s
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 15:06:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMT3T-00069u-9q
	for grub-devel@gnu.org; Mon, 12 Jan 2009 15:06:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMT3S-00068t-E0
	for grub-devel@gnu.org; Mon, 12 Jan 2009 15:06:34 -0500
Received: from [199.232.76.173] (port=52199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMT3S-00068l-9v
	for grub-devel@gnu.org; Mon, 12 Jan 2009 15:06:34 -0500
Received: from yx-out-1718.google.com ([74.125.44.154]:43035)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zilingzhao@gmail.com>) id 1LMT3R-0005og-N8
	for grub-devel@gnu.org; Mon, 12 Jan 2009 15:06:33 -0500
Received: by yx-out-1718.google.com with SMTP id 34so3685719yxf.66
	for <grub-devel@gnu.org>; Mon, 12 Jan 2009 12:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=lIJOlMaXoeruxnP5hBL1CyNGoxjVTjk4dzY4VV0AcHs=;
	b=PYTGcB8GMPegSipxS19UTq8FtElQAa449rZ+xRW1d74Oy56zbL1s4RCtiColwD7PTn
	bwKr60dXitlBp0BFTT43DJH5gAkLKGd8GVB9DZF2DpBkTwPBiay0ThZUE6xwP63L/Mio
	Fl/aoZ3jCYw2GoIL7A/zjrEZ6VP0GoikH3lWw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=pFfYy0l2b7xBPu8YNLNokUT9JJgw3+Vrn7XRLGWD2PAlcCaydLZ5Yxeo6tj5x83psC
	WY4OKrl4BIjeeQxuTtCzjdDINr5SwLcXKlEMxjPEY43V1mEstAD2z3K6XqW/wfSBxBdP
	7RbLOez78Gx4gxlj9PCpMMjgTT6bsgaEc8jUs=
Received: by 10.151.157.1 with SMTP id j1mr18394706ybo.94.1231790791617;
	Mon, 12 Jan 2009 12:06:31 -0800 (PST)
Received: by 10.151.116.18 with HTTP; Mon, 12 Jan 2009 12:06:31 -0800 (PST)
Message-ID: <90cb5db20901121206y5d686d7at679d5e73cbe0ac3@mail.gmail.com>
Date: Mon, 12 Jan 2009 12:06:31 -0800
From: "Ziling Zhao" <zilingzhao@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890901091606k3f2ad81btef4ccc4f2a6e1bd0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_171061_21639632.1231790791619"
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
	<200901081659.34166.turkersezer@tsdesign.info>
	<90cb5db20901081332x16ef7321va2a68e3f3f37cdbd@mail.gmail.com>
	<ca0f59980901082236s185c5aaeyc239d8e7dd8f3f01@mail.gmail.com>
	<48f46e890901091606k3f2ad81btef4ccc4f2a6e1bd0@mail.gmail.com>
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
X-List-Received-Date: Mon, 12 Jan 2009 20:06:36 -0000

------=_Part_171061_21639632.1231790791619
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Jan 9, 2009 at 4:06 PM, peter cros <pxwpxw8@gmail.com> wrote:

> It all seems a bit strange,
>  [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
>  Size=50 MB - very big kernel if it is true.
>
>
> On Fri, Jan 9, 2009 at 5:36 PM, Bean <bean123ch@gmail.com> wrote:
>
>> On Fri, Jan 9, 2009 at 5:32 AM, Ziling Zhao <zilingzhao@gmail.com> wrote:
>> > I haven't had much success with testing directly on the XServe that I
>> have
>> > here, but I was able to get as far as getting grub to show up. However,
>> it
>> > stalls after:
>> >
>> >      [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
>> > Video mode: 180x1050-32@0
>> > Video frame buffer: f0000000
>> >
>> > Just as far as I can get the Mac Pro. I don't exactly have a macbook to
>> test
>> > on, so I don't know if I'm just doing something wrong, or the Mac
>> > Pro/XServes are just different. Of course, using refit works on the mac
>> > pros, but applying the same process to the XServes didn't work.
>> >
>> > I've attached my .config just in case someone wants to look it over, I
>> > believe I have all the EFI stuff in there.
>>
>> Hi,
>>
>> The video mode line doesn't seem to be valid, so I guess xserver is
>> indeed different.
>>
>> Fedora also have efi loader, which is basically some hacking with grub
>> legacy. Perhaps you can try that and see if it works.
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
I've just checked the kernel's size, and nothing is 50MB.

After fiddling, now it says. (for x86 kernel) 3.5MB

    [Linux-bzImage, setup=0x3000, size=0x367f70]
Video mode: 1280x1024-32@0
Video frame buffer: f0000000

The x86_64 kernel has:

    [Linux-bzImage, setup=0x2c00, size=0x2ff470]
Video mode: 1280x1024-32@0
Video frame buffer: f0000000


-- 
~Ziling Zhao

------=_Part_171061_21639632.1231790791619
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Jan 9, 2009 at 4:06 PM, peter cros <span dir="ltr">&lt;<a href="mailto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt;</span> wrote:<br><div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
It all seems a bit strange,&nbsp;<div><div class="Ih2E3d"><div><br></div><div>&nbsp;[Linux-bzImage, setup=0x2c00, size=0x2ff4701]</div></div><div>&nbsp;Size=50 MB - very big kernel if it is true.</div><div><div></div><div class="Wj3C7c">
<div><br></div><br><div class="gmail_quote">On Fri, Jan 9, 2009 at 5:36 PM, Bean <span dir="ltr">&lt;<a href="mailto:bean123ch@gmail.com" target="_blank">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div>On Fri, Jan 9, 2009 at 5:32 AM, Ziling Zhao &lt;<a href="mailto:zilingzhao@gmail.com" target="_blank">zilingzhao@gmail.com</a>&gt; wrote:<br>


&gt; I haven&#39;t had much success with testing directly on the XServe that I have<br>
&gt; here, but I was able to get as far as getting grub to show up. However, it<br>
&gt; stalls after:<br>
&gt;<br>
&gt; &nbsp; &nbsp; &nbsp;[Linux-bzImage, setup=0x2c00, size=0x2ff4701]<br>
&gt; Video mode: 180x1050-32@0<br>
&gt; Video frame buffer: f0000000<br>
&gt;<br>
&gt; Just as far as I can get the Mac Pro. I don&#39;t exactly have a macbook to test<br>
&gt; on, so I don&#39;t know if I&#39;m just doing something wrong, or the Mac<br>
&gt; Pro/XServes are just different. Of course, using refit works on the mac<br>
&gt; pros, but applying the same process to the XServes didn&#39;t work.<br>
&gt;<br>
&gt; I&#39;ve attached my .config just in case someone wants to look it over, I<br>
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
<font color="#888888">Bean<br>
</font><div><div></div><div><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org" target="_blank">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div></div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>I&#39;ve just checked the kernel&#39;s size, and nothing is 50MB.<br>
<br>
After fiddling, now it says. (for x86 kernel) 3.5MB<br>
<br>
&nbsp;&nbsp;&nbsp; [Linux-bzImage, setup=0x3000, size=0x367f70]<br>
Video mode: 1280x1024-32@0<br>
Video frame buffer: f0000000<br><br>The x86_64 kernel has:<br><br>&nbsp;&nbsp;&nbsp; [Linux-bzImage, setup=0x2c00, size=0x2ff470]<br>Video mode: 1280x1024-32@0<br>

Video frame buffer: f0000000<br><br><br>-- <br>~Ziling Zhao<br> <br>

------=_Part_171061_21639632.1231790791619--


