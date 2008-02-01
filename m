Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKmKn-0004F2-F5
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 22:12:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKmKl-0004E9-HG
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:12:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKmKk-0004D4-3L
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:12:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKmKk-0004Cx-0a
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:12:54 -0500
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JKmKk-00051A-0h
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:12:54 -0500
Received: by py-out-1112.google.com with SMTP id u52so1022246pyb.1
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 19:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=9G482uMQEXurur051Ylt3nK+7deDe01fcEHrFqxhqzk=;
	b=FCQd3bMEkpvs/SDfBdz07s5YKFnR3ocZ+45QTcxUNMPhKXbWGLlk5sWjNcKLbPs2qwFHu794LWn7VQaZZ8X6sC5VTRbtWV4kC9us3XK6Zi8HTWXdvYCqErsQPWQe/98b1GO4qjlGAakYD0fNnvQD5BA9M4jUsb7dbtdV2Fjjvog=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=aXH4j1mI9ZrI0Nhy4IgJdGNTreudqeK9Lksae41eASJSIfV4UIs79QSjby4akIRtsmly010yL7Xw15oMeo2fAAwPkUCOVnNKDtmoQIBS+pr8SPD5PnQW80ykLX2gNVzpJ+mmU3Ky+VcVwsLquuJ+PaS72rpeYtCN7szMEMaXCTc=
Received: by 10.110.2.2 with SMTP id 2mr1782538tib.14.1201835571437;
	Thu, 31 Jan 2008 19:12:51 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Thu, 31 Jan 2008 19:12:51 -0800 (PST)
Message-ID: <ca0f59980801311912k37adb4ft62504202bbbd549f@mail.gmail.com>
Date: Fri, 1 Feb 2008 11:12:51 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fnttki$9hf$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
	<ca0f59980801280642x2d08ae7ax26b77711ec8c9cba@mail.gmail.com>
	<fnljhg$hjj$1@ger.gmane.org>
	<ca0f59980801282253l6a6b2e61j96360f2b197d85b1@mail.gmail.com>
	<1201695867.5117.6.camel@k9.localnet>
	<ca0f59980801300442r363bfabdm56c53a12b1057cab@mail.gmail.com>
	<fnttki$9hf$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Fri, 01 Feb 2008 03:12:55 -0000

On Feb 1, 2008 9:46 AM, walt <wa1ter@myrealbox.com> wrote:
>
> Bean wrote:
> > On Jan 30, 2008 8:24 PM, walt<wa1ter@myrealbox.com>  wrote:
> >> Sorry, I gave you incomplete information.  I can use 'multiboot' to load
> >> the netbsd from any kind of fs, but it makes no difference:  'boot' then
> >> causes the machine to reboot instantly.  The same applies to aout:  I
> >> can aout load from any fs, but then 'boot' make the machine hang.  The
> >> type of fs makes no difference.
> >>
> >> I can still 'chainload +1' or 'linux' successfully.
> >>
> >> All of the above applies to the latest grub2 from cvs with your most
> >> recent ufs and aout patches applied.
> >
> > in this case, the ufs driver should be ok.
> >
> > btw, do you remember to apply the multiboot patch ? you can also make
> > a qemu image for me to test.
>
> Aha!  I forgot the multiboot patch :o(  Now I can multiboot netbsd from
> any filesystem and it 'just works'.  Most excellent, thank you!
>
> Sadly, 'aout /boot/loader' still hangs when I type 'boot'.  The loader
> is obviously probing the floppy drive because I can hear it seeking just
> like it does when the machine reboots.  This is not what happens when
> /boot/loader is working normally -- it should immediately load the kernel
> from the hard disk with no additional hardware probing.
>
> Let me know if I can give you any more info.

i see, perhaps i need to set %dl properly before jumping to the code.

-- 
Bean


