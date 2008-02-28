Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUlOe-0006Mn-R7
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 11:14:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUlOd-0006Mc-6i
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:14:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUlOa-0006M7-QT
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:14:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUlOa-0006M4-La
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:14:08 -0500
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JUlOZ-0000ap-Vi
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:14:08 -0500
Received: by ti-out-0910.google.com with SMTP id a20so3102608tia.10
	for <grub-devel@gnu.org>; Thu, 28 Feb 2008 08:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=fNOxwKeoOBmxZ5OCCAOULLJCXkiKjG084UnFhIaZdog=;
	b=i2US+iLX00/ngSfI5JHE/3GWWGKexnkhDNW9bLFGQ+r3Ih8mv7OXuag0vE315GXGPKyEnSPo9r9w4x/PzB0pcAezgE6HIJ7VAh0ymp/zndhC4P1RlB2EfU5glfLi+MRbkaCkkbMtsy0JN/lUbFeWnCuCltdn8g8y5p5ULF/4g3Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=kOAzZ1euku4/zK5l9f4Z7AecfvVWbcbRDgtBwPxEOYk5kXvhd8VQPnPPgu/9GHn85QWL5OXLzq14uRO8may5RUc4LxKo9CO+PnlqKoDoPkBO0KWICeDNPTizvkKaKFwlMxdtnUDS4VE9n7qhShvQ+hEDEaNvxOD8JcI3vlMYUnU=
Received: by 10.110.11.10 with SMTP id 10mr6901878tik.44.1204215246209;
	Thu, 28 Feb 2008 08:14:06 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Thu, 28 Feb 2008 08:14:06 -0800 (PST)
Message-ID: <ca0f59980802280814w2eb2c57h3c7129ddf458e12a@mail.gmail.com>
Date: Fri, 29 Feb 2008 00:14:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080228153321.GA22615@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
	<20080225021046.e0sy9t06o0o8gwcc@webmail.spamcop.net>
	<20080228101821.GB350@thorin>
	<ca0f59980802280426y2eff94dbt2f688def789749@mail.gmail.com>
	<20080228153321.GA22615@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Thu, 28 Feb 2008 16:14:11 -0000

On Thu, Feb 28, 2008 at 11:33 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
>  [ readding CC to grub-devel ]
>
>
>
>  On Thu, Feb 28, 2008 at 08:26:12PM +0800, Bean wrote:
>  > On Thu, Feb 28, 2008 at 6:18 PM, Robert Millan <rmh@aybabtu.com> wrote:
>  > > On Mon, Feb 25, 2008 at 02:10:46AM -0500, Pavel Roskin wrote:
>  > >  > Quoting Bean <bean123ch@gmail.com>:
>  > >  >
>  > >  > >This patch allow passing command line options to core.img or g2ldr:
>  > >  >
>  > >  > Isn't it an overkill?  When do you think it would be really needed in
>  > >  > practice?  I don't feel good about adding code just because we can.
>  > >
>  > >  I agree with Pavel.  Size is in init.c is very important.  The MBI structure
>  > >  already contains the info for GRUB to figure out $prefix and $root, and other
>  > >  variables can be set by user after GRUB has started.  So what is the purpose
>  > >  of an additional interface?
>  >
>  > The problem of MBI boot device is that it's quite limited, it can only
>  > represent (hdx,y,z) and (fdx,y,z). But in fact, the root device can be
>  > of other form. For example, cd boot device (cd0). The current
>  > implementation use some sort of heuristic to decide whether it's cd
>  > drive, but it's not guaranteed to work. Moreover, if we use ata
>  > instead of biosdisk, then the boot device is (atax,y,z), which can't
>  > be represented properly. Also , it couldn't handle the situation where
>  > root device is not the same as boot device.
>
>  There are worse situations in fact (in that they're more common), like RAID
>  and LVM drives (which can be the boot device too).
>
>  But I don't think we need parser code for that.  The path part of the prefix
>  (/boot/grub, but sometimes /grub) is already hardcoded in by grub-mkimage, so
>  why not extend that to storing the whole path?  It's just a few bytes more
>  (typically 4), which is much less than code to parse cmdline params.

I think this could work, it actually avoid a lot of trouble by storing
the device name as well. A little setback is that we need to create
different core.img for different boot device, perhaps we can allow
both absolute and relative boot device. if the boot device starts with
(, then it's absolute, otherwise it's relative, we can get the full
boot device using current method.

-- 
Bean


