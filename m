Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKSve-0005dh-9p
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 02:34:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKSvc-0005bR-2O
	for grub-devel@gnu.org; Wed, 07 Jan 2009 02:34:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKSvZ-0005b7-JF
	for grub-devel@gnu.org; Wed, 07 Jan 2009 02:34:10 -0500
Received: from [199.232.76.173] (port=51823 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKSvZ-0005b4-Dd
	for grub-devel@gnu.org; Wed, 07 Jan 2009 02:34:09 -0500
Received: from fk-out-0910.google.com ([209.85.128.189]:25298)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LKSvY-0000DD-TJ
	for grub-devel@gnu.org; Wed, 07 Jan 2009 02:34:09 -0500
Received: by fk-out-0910.google.com with SMTP id 18so4347989fkq.10
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 23:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=hVvtHNB7Mt2SDAX9tcaa6xlO9zYBihErHs7T6lnmehg=;
	b=JhJIS1t1iCPxlDAgbYe3GK9kkLQd5e7B5i2IxiTLieIrC9Ub/FE9YoJp0xxeR2hW7s
	2wo14Pd42OLolZ0wQszBNE+kGqsHPZVk9BLoDP6y+9DNdjHb6ojShTB8PvkT6NPNfMaA
	yfczqx8dXdL7B4pXeSOqbU3BKb9c2gLkNSr/8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=e6XreBfzqcqfLbAfBY/OPwBx6n10eqtonsVu33zeON4Ogh/LuVceVNYhywhYiHg7QU
	/eAWplHk0tDXw9zm80oITmC4e5dmA0O+j7vMWSylwLZllVsDa5phJy6gzWBhIXvOARg2
	OIVcO9+wFOI2HGQ2XR9fSbtnROQe2hmk7xAlw=
Received: by 10.181.212.10 with SMTP id o10mr8805297bkq.199.1231313647986;
	Tue, 06 Jan 2009 23:34:07 -0800 (PST)
Received: by 10.181.5.11 with HTTP; Tue, 6 Jan 2009 23:34:07 -0800 (PST)
Message-ID: <48f46e890901062334h43434afbu24093096914db662@mail.gmail.com>
Date: Wed, 7 Jan 2009 18:34:07 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901062243.07171.zilingzhao@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_20191_25210668.1231313647978"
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
X-List-Received-Date: Wed, 07 Jan 2009 07:34:12 -0000

------=_Part_20191_25210668.1231313647978
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I am using ubuntu 810, kernel 2.6.27 no problem with grub.efi i386
MacBook2,1.

On Wed, Jan 7, 2009 at 5:43 PM, Ziling Zhao <zilingzhao@gmail.com> wrote:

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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_20191_25210668.1231313647978
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I am using ubuntu 810, kernel 2.6.27 no problem with grub.efi i386 MacBook2,1.<br><br><div class="gmail_quote">On Wed, Jan 7, 2009 at 5:43 PM, Ziling Zhao <span dir="ltr">&lt;<a href="mailto:zilingzhao@gmail.com">zilingzhao@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class="Ih2E3d">On Tuesday 06 January 2009 21:14:48 Bean wrote:<br>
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
</font><div><div></div><div class="Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_20191_25210668.1231313647978--


