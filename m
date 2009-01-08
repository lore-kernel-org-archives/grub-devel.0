Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKijX-00086L-3N
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 19:26:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKijV-000865-F3
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:26:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKijT-00085t-KN
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:26:44 -0500
Received: from [199.232.76.173] (port=60908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKijT-00085q-FU
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:26:43 -0500
Received: from mail-gx0-f17.google.com ([209.85.217.17]:41161)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zilingzhao@gmail.com>) id 1LKijT-0003IP-4K
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:26:43 -0500
Received: by gxk10 with SMTP id 10so618240gxk.18
	for <grub-devel@gnu.org>; Wed, 07 Jan 2009 16:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=teD/UTv1zmw/7gHdDmrfloLBuFKKwpOxVoi5lo4wm54=;
	b=tZem3VrpHP8eH5Sj5xrqx6Ye3lklPq89ybTBv46Z02qja8lX47rJcylnSbWA5oQZ12
	Q0tXoDsxNnwoB+20Gh7EJwQqHNCeVk7XZPaxdJx8u/FziSRyOiwO//cwzFxDikXxvjOX
	d0160q9vxZTI/EYUBsYo5K/qJdpRyw4DvmK9Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=pg7iCeN0t7/3Gh0BhVzQAhwIxUetzuxXg1/wBm/+WM0Nk6JUeiGfOXPkWV7bopOFun
	obpcqRvoi1wdWPIwl/pM0/NnlcnA4WBp0E4GIYZEh7hsk5HaAq4PcH54Q+GYAzOkcD23
	g3SRaZV1/UWNOGwkyH/SqZBalBUE4kYknDa/g=
Received: by 10.151.83.12 with SMTP id k12mr848606ybl.116.1231374401981;
	Wed, 07 Jan 2009 16:26:41 -0800 (PST)
Received: by 10.151.117.7 with HTTP; Wed, 7 Jan 2009 16:26:41 -0800 (PST)
Message-ID: <90cb5db20901071626n7108db91q5c6a767d62598e59@mail.gmail.com>
Date: Wed, 7 Jan 2009 16:26:41 -0800
From: "Ziling Zhao" <zilingzhao@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901062243.07171.zilingzhao@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_133074_30207640.1231374401974"
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
	<ca0f59980901062114q68328488g1b9ed28b2dc050f5@mail.gmail.com>
	<200901062243.07171.zilingzhao@gmail.com>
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
X-List-Received-Date: Thu, 08 Jan 2009 00:26:45 -0000

------=_Part_133074_30207640.1231374401974
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Jan 6, 2009 at 10:43 PM, Ziling Zhao <zilingzhao@gmail.com> wrote:

> On Tuesday 06 January 2009 21:14:48 Bean wrote:
> > On Wed, Jan 7, 2009 at 12:54 PM, peter cros <pxwpxw8@gmail.com> wrote:
> > > Hi,
> > >
> > > The kernel vesion may be the bug there, I have found grub.efi needs
> > > 2.6.26 or later, configured with EFI enabled, else the result is
> similar
> > > to yours.
> > >
> > > I have had a grub.efi test package built from vesion 1913, running  in
> > > ubuntuforums.com (apple intel) for a while, a number of people tried
> it.
> > >
> > > grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
> > > MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks,
> but
> > > no reports   for Apple xserver, Imac or Mac Pro.
> >
> > Later models have switched to 64-bit firmware, you need to use
> > x86_64-efi version of grub2.
>
> Which models switched to 64bit firmware? Form the looks of it, all of them
> are
> still using EFI 1.x, does Grub2 support EFI 1.x with x86_64?
>
> I believe the kernel version that I am running is 2.6.27.
>
> I'll try again with the x86_64 version of Grub2 tomorrow.
>
> ~Ziling Zhao
>


I haven't been able to get the x86_64 version of grub2 to boot yet. However,
I did try a x86 kernel vs. the x86_64 one i was using before, and it stalled
at the same point that the x86_64 kernel.

It is, still a 2.6.27 kernel though, I still need to test with 2.6.26 and
see what happens.

Is there a .config I can look at?

-- 
~Ziling Zhao

------=_Part_133074_30207640.1231374401974
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Jan 6, 2009 at 10:43 PM, Ziling Zhao <span dir="ltr">&lt;<a href="mailto:zilingzhao@gmail.com">zilingzhao@gmail.com</a>&gt;</span> wrote:<br><div class="gmail_quote"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class="Ih2E3d">On Tuesday 06 January 2009 21:14:48 Bean wrote:<br>
&gt; On Wed, Jan 7, 2009 at 12:54 PM, peter cros &lt;<a href="mailto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; The kernel vesion may be the bug there, I have found grub.efi needs<br>
&gt; &gt; 2.6.26 or later, configured with EFI enabled, else the result is similar<br>
&gt; &gt; to yours.<br>
&gt; &gt;<br>
&gt; &gt; I have had a grub.efi test package built from vesion 1913, running &nbsp;in<br>
&gt; &gt; <a href="http://ubuntuforums.com" target="_blank">ubuntuforums.com</a> (apple intel) for a while, a number of people tried it.<br>
&gt; &gt;<br>
&gt; &gt; grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1<br>
&gt; &gt; MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but<br>
&gt; &gt; no reports &nbsp; for Apple xserver, Imac or Mac Pro.<br>
&gt;<br>
&gt; Later models have switched to 64-bit firmware, you need to use<br>
&gt; x86_64-efi version of grub2.<br>
<br>
</div>Which models switched to 64bit firmware? Form the looks of it, all of them are<br>
still using EFI 1.x, does Grub2 support EFI 1.x with x86_64?<br>
<br>
I believe the kernel version that I am running is 2.6.27.<br>
<br>
I&#39;ll try again with the x86_64 version of Grub2 tomorrow.<br>
<font color="#888888"><br>
~Ziling Zhao<br>
</font></blockquote></div><br><br>I haven&#39;t been able to get the x86_64 version of grub2 to boot yet. However, I did try a x86 kernel vs. the x86_64 one i was using before, and it stalled at the same point that the x86_64 kernel.<br>
<br>It is, still a 2.6.27 kernel though, I still need to test with 2.6.26 and see what happens.<br><br>Is there a .config I can look at?<br><br>-- <br>~Ziling Zhao<br> <br><br>

------=_Part_133074_30207640.1231374401974--


