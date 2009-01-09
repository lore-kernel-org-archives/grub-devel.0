Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLKIJ-00064I-62
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 11:33:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLKIH-00064D-9J
	for grub-devel@gnu.org; Fri, 09 Jan 2009 11:33:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLKIF-000641-Aq
	for grub-devel@gnu.org; Fri, 09 Jan 2009 11:33:08 -0500
Received: from [199.232.76.173] (port=59491 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLKIF-00063y-6t
	for grub-devel@gnu.org; Fri, 09 Jan 2009 11:33:07 -0500
Received: from wa-out-1112.google.com ([209.85.146.182]:17901)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LLKIE-00078k-OD
	for grub-devel@gnu.org; Fri, 09 Jan 2009 11:33:07 -0500
Received: by wa-out-1112.google.com with SMTP id j32so5441555waf.26
	for <grub-devel@gnu.org>; Fri, 09 Jan 2009 08:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=T0NZJn7C86I8NAkA+85hFTEIk6gb5Oxl5I859AaXxLQ=;
	b=QeuFj7RGg5gpISMG6mtF6z+bL4qWdHjoVvN8QT7nDgA4Yirsx9SaGgkjoBxIjNi2Di
	uruXsP333WKGOGT6I3umXpVbfb+cuENvk/BfwVzjSkf3yTTagXwmnHEEGU7l9UI7IcYE
	iqSF+uQitwpry0DV9ft2fJhCNfhyfIvlP1bRg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ladHFgR13BgAsjo+EFcGcLKciSnZyv0jaO/XMlyTl6BzsjKM2fL6iuG2ZXIRGi1uwU
	zz6cMCsbr1+o8DBYVy80tlKhbPIS1IYPpOuseqBLGER2XYWhZtosP8MV+Hma+MrotMvh
	b+QmjotKgtXqCRcJMh59t8Nb0AH42VPlIMEek=
Received: by 10.115.18.1 with SMTP id v1mr16983555wai.175.1231518785475;
	Fri, 09 Jan 2009 08:33:05 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Fri, 9 Jan 2009 08:33:05 -0800 (PST)
Message-ID: <ca0f59980901090833n4a84fe90of1935f336e63dc9f@mail.gmail.com>
Date: Sat, 10 Jan 2009 00:33:05 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901091746.20130.turkersezer@tsdesign.info>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<200901081659.34166.turkersezer@tsdesign.info>
	<ca0f59980901082239oa137e79ibc79f1a42c69de5c@mail.gmail.com>
	<200901091746.20130.turkersezer@tsdesign.info>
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
X-List-Received-Date: Fri, 09 Jan 2009 16:33:09 -0000

On Fri, Jan 9, 2009 at 11:46 PM, T=FCrker SEZER <turkersezer@tsdesign.info>=
 wrote:
> On Friday 09 January 2009 08:39:49 Bean wrote:
>> If the grub menu doesn't show at all, it's probably because efi
>> firmware is 64-bit, perhaps you can try the x86_64-efi version.
>
> I couldnt compile grub2 with x86_64-efi parameter. It gives error
> like 'configure: error: platform "x86_64-efi" is not supported for target
> CPU "i386"' or 'CPU "x86_64"' etc.
>
> I tried to use
>
> ./configure --with-platform=3Dx86_64-efi  and
> ./configure --with-platform=3Dx86_64-efi --target=3Dx86_64-apple
>
>
> I have
> 32 bit Pardus Linux installed on Intel Core 2 Duo T 5750,
> 32 bit Pardus Linux installed on Intel Pentium Dual CPU E2180,
> 64 bit Fedora Linux installed on AMD Athlon 64 Proccessor 3000+ and
> 64 bit MacOS X Server Leopard installed on 8-core Intel Xserve.
>
>
> Could you tell me how can i compile grub2 as usable and which machine is
> suitable to compile grub2 with these parameters.
>
>
> I wanna test grub2 on 64bit efi firmware and give you feedback about it. =
May
> be i can also help developing of grub with this work.

Hi,

You can find more information in the following wiki page:

http://grub.enbug.org/TestingOnMacbook

--=20
Bean


