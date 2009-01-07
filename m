Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKQRR-0007lW-PG
	for mharc-grub-devel@gnu.org; Tue, 06 Jan 2009 23:54:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKQRP-0007k0-Uh
	for grub-devel@gnu.org; Tue, 06 Jan 2009 23:54:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKQRO-0007jT-Oc
	for grub-devel@gnu.org; Tue, 06 Jan 2009 23:54:50 -0500
Received: from [199.232.76.173] (port=37970 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKQRO-0007jP-I5
	for grub-devel@gnu.org; Tue, 06 Jan 2009 23:54:50 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:53885)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LKQRN-0004MK-Vf
	for grub-devel@gnu.org; Tue, 06 Jan 2009 23:54:50 -0500
Received: by bwz5 with SMTP id 5so18106286bwz.18
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 20:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=PaKYu8H18PIggQfa3z1KstSkwTlPy4svmgPhG61wjkQ=;
	b=v+Eu7iHTklClBcH2YfFNYQEdy2Qn2TcS1jPA5ZT4oYhQsXK0wmX5do/Xi2AOo14PHT
	QpfqARm2bZ7miYLg3URdjiBhCV62wZLJeW9Kfv7va4Y+NKivHpoUT8idWuFUqsQd6Fcr
	TIxRoUNPmFrVgKYV/kwLYbvW5RQK3aZlHaEyg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=ouXvX+Js1/7Fc8vJ/i/0Qx88YkTIwfK0r0562I1e0PppO7w25VeEA5T/sZRgO3HZ7h
	aPvo/pOpiv9IQBtlylhgeBV8k6AoSeVTVW54ZxJEJLDQJZwq89eiPAFaM/q7MqT180wm
	9kH2qjp+YV7AmrWZ6bfeMV11qPhvw2e6bBeyI=
Received: by 10.181.138.13 with SMTP id q13mr8776691bkn.42.1231304087580;
	Tue, 06 Jan 2009 20:54:47 -0800 (PST)
Received: by 10.181.5.11 with HTTP; Tue, 6 Jan 2009 20:54:47 -0800 (PST)
Message-ID: <48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
Date: Wed, 7 Jan 2009 15:54:47 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_19372_15667665.1231304087572"
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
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
X-List-Received-Date: Wed, 07 Jan 2009 04:54:52 -0000

------=_Part_19372_15667665.1231304087572
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

The kernel vesion may be the bug there, I have found grub.efi needs 2.6.26
or later, configured with EFI enabled, else the result is similar to yours.

I have had a grub.efi test package built from vesion 1913, running  in
ubuntuforums.com (apple intel) for a while, a number of people tried it.

grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but no
reports   for Apple xserver, Imac or Mac Pro.

It is therefore very interesting that grub.efi loads and runs on the Mac
Pro, I would like to know what your the Model version is.

peter cros


On Wed, Jan 7, 2009 at 8:42 AM, Ziling Zhao <zilingzhao@gmail.com> wrote:

> I'm trying to get grub2 working on a Mac Pro using pure EFI.
>
> So, I've mucked around a bit and grub is loading. I can have it load the
> linux image as well, but it freezes soon after.
>
> Output is:
>
>   Booting 'Gentoo'
>
>      [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
> Video mode: 180x1050-32@0
> Video frame buffer: f0000000
>
> -- Then it freezes --
>
> I seeded a bunch of grub_printf statements to see where it dies, and it
> seems like it calls grub_machine_fini() (grub_loader_noreturn) is set to 1.
> However, it doesn't seem to get back to grub_cmd_boot, which is calling
> grub_loader_boot.
>
> Anybody know what this is doing?
>
> I've heard that people have successfully gotten non rEFItted makes to boot
> Linux, can anybody confirm this?
>
>
> I compiled the grub2 stuff with "./configure --with-platform=efi
> --target=i386", this is grub trunk.
>
>
>
> --
> ~Ziling Zhao
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

------=_Part_19372_15667665.1231304087572
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi, <br><br>The kernel vesion may be the bug there, I have found grub.efi needs 2.6.26 or later, configured with EFI enabled, else the result is similar to yours.<br><br>I have had a grub.efi test package built from vesion 1913, running&nbsp; in <a href="http://ubuntuforums.com">ubuntuforums.com</a> (apple intel) for a while, a number of people tried it.<br>
<br>grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1 <br>MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but no reports&nbsp;&nbsp; for Apple xserver, Imac or Mac Pro.<br>&nbsp;<br>It is therefore very interesting that grub.efi loads and runs on the Mac Pro, I would like to know what your the Model version is.<br>
<br>peter cros<br><br><br><div class="gmail_quote">On Wed, Jan 7, 2009 at 8:42 AM, Ziling Zhao <span dir="ltr">&lt;<a href="mailto:zilingzhao@gmail.com">zilingzhao@gmail.com</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class="gmail_quote">I&#39;m trying to get grub2 working on a Mac Pro using pure EFI. <br>
<br>
So, I&#39;ve mucked around a bit and grub is loading. I can have it load the linux image as well, but it freezes soon after.<br><br>Output is:<br><br>&nbsp; Booting &#39;Gentoo&#39;<br>&nbsp;&nbsp;&nbsp; <br>&nbsp;&nbsp;&nbsp;&nbsp; [Linux-bzImage, setup=0x2c00, size=0x2ff4701]<br>


Video mode: 180x1050-32@0<br>Video frame buffer: f0000000<br><br>-- Then it freezes --<br><br>I
seeded a bunch of grub_printf statements to see where it dies, and it
seems like it calls grub_machine_fini() (grub_loader_noreturn) is set
to 1. However, it doesn&#39;t seem to get back to grub_cmd_boot, which is
calling grub_loader_boot.<br>
<br>Anybody know what this is doing?<br><br>I&#39;ve heard that people have successfully gotten non rEFItted makes to boot Linux, can anybody confirm this?<br>
<br><br>I compiled the grub2 stuff with &quot;./configure --with-platform=efi --target=i386&quot;, this is grub trunk.</div><br><br clear="all"><br>-- <br><font color="#888888">~Ziling Zhao<br> <br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

------=_Part_19372_15667665.1231304087572--


