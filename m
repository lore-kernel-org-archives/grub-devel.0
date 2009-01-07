Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKYov-0004wE-O8
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 08:51:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKYou-0004vq-ST
	for grub-devel@gnu.org; Wed, 07 Jan 2009 08:51:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKYos-0004vJ-K5
	for grub-devel@gnu.org; Wed, 07 Jan 2009 08:51:39 -0500
Received: from [199.232.76.173] (port=60384 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKYos-0004vG-Cg
	for grub-devel@gnu.org; Wed, 07 Jan 2009 08:51:38 -0500
Received: from wa-out-1112.google.com ([209.85.146.183]:12829)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LKYor-0007CQ-UK
	for grub-devel@gnu.org; Wed, 07 Jan 2009 08:51:38 -0500
Received: by wa-out-1112.google.com with SMTP id j32so4827379waf.26
	for <grub-devel@gnu.org>; Wed, 07 Jan 2009 05:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=vtbCMdAxCKjoFBI07Caa8/dJA1uOwf2YL6/gX1ID04M=;
	b=Yl1JG0pr9HIUjV/lvNdapRmo/XfC6rBFgIZG4sM1t9L+wVn53JSHQmDgOwDLidBQhZ
	0QHSC/2DRCw0gMUl+UMxemKTOoaYPyH98rOVusp/MVP4UnUVnlnjGbJkiIjbU56rZbwC
	0mlGxXaQRbIvd7JcEdbjmKHxgDL1VdVVzqTQk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=AHFZ80J/3VpshHkw8CxeC9NsfrozKWzYRmmCzh8OnvjyMA/jXMIVWcTxk4xaRBqv/T
	6rnCnDUgIyZR4IL/4oSQkAYLREbQHe49+978hWo/vmWhqjFjO2FN3Mu3BjP0SclXmBWj
	1S731pOwovTKRq3Jr37KpY2H1MF+oToE491mY=
Received: by 10.114.182.15 with SMTP id e15mr15251915waf.148.1231336296526;
	Wed, 07 Jan 2009 05:51:36 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Wed, 7 Jan 2009 05:51:36 -0800 (PST)
Message-ID: <ca0f59980901070551t116a7ca8j8b6b901274898112@mail.gmail.com>
Date: Wed, 7 Jan 2009 21:51:36 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901071534.04049.turkersezer@tsdesign.info>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
	<200901071534.04049.turkersezer@tsdesign.info>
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
X-List-Received-Date: Wed, 07 Jan 2009 13:51:41 -0000

On Wed, Jan 7, 2009 at 9:34 PM, T=FCrker SEZER <turkersezer@tsdesign.info> =
wrote:
> On Wednesday 07 January 2009 06:54:47 peter cros wrote:
>> grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
>> MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, bu=
t
>> no reports   for Apple xserver, Imac or Mac Pro.
>
> I have a clean xserve 8-core. I havent installed any service on it, yet. =
So i
> can test grub2, x86_64-efi etc.
>
> I tried to use steps at http://grub.enbug.org/TestingOnEFI address. But x=
serve
> doesnt accept my usb stick as a bootable media. (at startup, i hold optio=
n
> key, there is only my harddisks)
>
> If you tell me more way about testing grub2 on efi, i can do these tests.

Hi,

You can use rEFIt as the primary boot loader, and place grub.efi at
directory like /EFI/grub/grub.efi. rEFIt will find it and show a menu
item to load grub2.

--=20
Bean


