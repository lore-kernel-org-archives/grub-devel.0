Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLAyw-0002CD-Gm
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 01:36:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLAyu-0002At-1v
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:36:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLAys-00029T-BB
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:36:31 -0500
Received: from [199.232.76.173] (port=41210 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLAys-00029E-2U
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:36:30 -0500
Received: from wa-out-1112.google.com ([209.85.146.179]:26828)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LLAyr-0002SU-Fq
	for grub-devel@gnu.org; Fri, 09 Jan 2009 01:36:29 -0500
Received: by wa-out-1112.google.com with SMTP id j32so5335455waf.26
	for <grub-devel@gnu.org>; Thu, 08 Jan 2009 22:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=8qb5/ST4bDCGn/Vya3o00YlUNw/akqf0tlLkUyDm0+0=;
	b=Y+ZtjZj85uUamQ6aRBnyR5hIAQ7+DWOG+lPDf9W47b+tC8kJKYP5am3dPjfGyGInKd
	Sh3l0TDACUO0PKafR8y1TA3KaUNJe5qgo4fTH48CSJOZrX+e1yC0ax5HJ0CfWJvEEtAA
	uOeNAHQqEMHWcRvz89tmUR4a+/6aSgkL2Scig=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Z9/IELCmLoBQnAR57Gdcm5CN6vMAwENqR8ZzPZF2dFsu3UtDRc1YvZS3RDdWe3USPu
	X9vMtBAysk0zw8HRr96RZl+XyvBnsP7d4xQlP6u4uhQlTySzHf5vChP8sKcPRxeSbMUd
	1R7VEqkSrSOuaT3/3Xb+GRHWuYClcpNt5l3H0=
Received: by 10.114.147.7 with SMTP id u7mr16629720wad.138.1231482987661;
	Thu, 08 Jan 2009 22:36:27 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Thu, 8 Jan 2009 22:36:27 -0800 (PST)
Message-ID: <ca0f59980901082236s185c5aaeyc239d8e7dd8f3f01@mail.gmail.com>
Date: Fri, 9 Jan 2009 14:36:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <90cb5db20901081332x16ef7321va2a68e3f3f37cdbd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
	<200901081659.34166.turkersezer@tsdesign.info>
	<90cb5db20901081332x16ef7321va2a68e3f3f37cdbd@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Jan 2009 06:36:32 -0000

On Fri, Jan 9, 2009 at 5:32 AM, Ziling Zhao <zilingzhao@gmail.com> wrote:
> I haven't had much success with testing directly on the XServe that I have
> here, but I was able to get as far as getting grub to show up. However, it
> stalls after:
>
>      [Linux-bzImage, setup=0x2c00, size=0x2ff4701]
> Video mode: 180x1050-32@0
> Video frame buffer: f0000000
>
> Just as far as I can get the Mac Pro. I don't exactly have a macbook to test
> on, so I don't know if I'm just doing something wrong, or the Mac
> Pro/XServes are just different. Of course, using refit works on the mac
> pros, but applying the same process to the XServes didn't work.
>
> I've attached my .config just in case someone wants to look it over, I
> believe I have all the EFI stuff in there.

Hi,

The video mode line doesn't seem to be valid, so I guess xserver is
indeed different.

Fedora also have efi loader, which is basically some hacking with grub
legacy. Perhaps you can try that and see if it works.

-- 
Bean


