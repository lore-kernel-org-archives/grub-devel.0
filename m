Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKSNO-0003Iq-O4
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 01:58:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKSNM-0003IF-Vl
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:58:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKSNL-0003HW-74
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:58:48 -0500
Received: from [199.232.76.173] (port=33430 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKSNK-0003HG-Sk
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:58:47 -0500
Received: from wa-out-1112.google.com ([209.85.146.177]:21181)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LKSNK-0005Xb-9v
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:58:46 -0500
Received: by wa-out-1112.google.com with SMTP id j32so4757127waf.26
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 22:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=jx2k/SKeFqHyV6mIIuCpCjxB97pXeBDHtrKfVEJuG5I=;
	b=TITA9LoiXB6CRZbfCy3s776Je+6pADb5OuxBC39l3eWUs7JhvkKUmmqnumtDsrzQrd
	g4RhTWTshJMVZ3tePjKSHYMIO1sloQJHI8T5yZGWjGlZ0rkP4iEo0+wXx+kcWrupLY8Z
	1REl4Qg0ICVztYLM3md70LChpzQIp5y3EMM9M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=DnGrL5pr3XF5wyGoyg5d7fffzgR+bFrPxYo7xpNI0lsF224MkyUyFn96BLpcKK81Qz
	cBj9/lJrDBHcaKDxveiKscAoDXSXZ2Gy165kOuVFiaCNMRvMuEYcoDcUCd+cvcjas+vj
	M7VUKGZjKteej7OMxeLGtRmWO3WAo1CDBzRes=
Received: by 10.114.57.1 with SMTP id f1mr15024813waa.145.1231311524712;
	Tue, 06 Jan 2009 22:58:44 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Tue, 6 Jan 2009 22:58:44 -0800 (PST)
Message-ID: <ca0f59980901062258w47e0e697l424314de3f7165@mail.gmail.com>
Date: Wed, 7 Jan 2009 14:58:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901062243.07171.zilingzhao@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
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
X-List-Received-Date: Wed, 07 Jan 2009 06:58:49 -0000

On Wed, Jan 7, 2009 at 2:43 PM, Ziling Zhao <zilingzhao@gmail.com> wrote:
> On Tuesday 06 January 2009 21:14:48 Bean wrote:
>> On Wed, Jan 7, 2009 at 12:54 PM, peter cros <pxwpxw8@gmail.com> wrote:
>> > Hi,
>> >
>> > The kernel vesion may be the bug there, I have found grub.efi needs
>> > 2.6.26 or later, configured with EFI enabled, else the result is similar
>> > to yours.
>> >
>> > I have had a grub.efi test package built from vesion 1913, running  in
>> > ubuntuforums.com (apple intel) for a while, a number of people tried it.
>> >
>> > grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
>> > MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but
>> > no reports   for Apple xserver, Imac or Mac Pro.
>>
>> Later models have switched to 64-bit firmware, you need to use
>> x86_64-efi version of grub2.
>
> Which models switched to 64bit firmware? Form the looks of it, all of them are
> still using EFI 1.x, does Grub2 support EFI 1.x with x86_64?
>
> I believe the kernel version that I am running is 2.6.27.
>
> I'll try again with the x86_64 version of Grub2 tomorrow.

Hi,

The new ""Santa Rosa" generation of macbook is 64-bit. Although I
double that it's the problem. If the firmware doesn't match, you can't
load grub2 at all.

Oh btw, you shouldn't load 64-bit linux kernel in 32-bit firmware, and
vice verse.

Your problem could be caused by 2.6.27. I only test 2.6.26, perhaps
you can try that and see how it goes.

-- 
Bean


