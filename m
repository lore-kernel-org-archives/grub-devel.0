Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVnaq-0007Eo-6U
	for mharc-grub-devel@gnu.org; Wed, 20 Aug 2008 09:19:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVnao-0007Cc-8n
	for grub-devel@gnu.org; Wed, 20 Aug 2008 09:19:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVnan-0007BB-Ei
	for grub-devel@gnu.org; Wed, 20 Aug 2008 09:19:17 -0400
Received: from [199.232.76.173] (port=43951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVnan-0007AJ-6i
	for grub-devel@gnu.org; Wed, 20 Aug 2008 09:19:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:31222)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KVnam-0002Gv-7x
	for grub-devel@gnu.org; Wed, 20 Aug 2008 09:19:16 -0400
Received: by ti-out-0910.google.com with SMTP id u5so271548tia.10
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 06:19:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=WEwewqQBnsbNFR8Fxk0TzKmVDC646XUm4QrTNeRsIcg=;
	b=qt4zvcGPpo9RrwheVvkpCuygRPejhVYkIPixXm2HK9+f+CQk4hfPi5NTEI6KhGUIu8
	NFn7CdMHWXf7skDWTKiJ+SGBdpwAnW49PRpaJLi/g3MZE6K2vEfiPtRg+5krGC2XU8wT
	NbNY+7jkDQ2MoH1Jb9fU38ANuyLkKqE6JpMWM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=qmM7An9F0nVTmMWqo/w3x20kTzAsdfujwEpVPuztqVRnTnAOIRX30MGpN6zCISl60y
	3bpbLVHLy8jk2EztMR4xS/Aw1pc9yCkrltWZvUa507c+DLqj54e1eGyyUi6K98SZ9i4O
	+eKS9cMOEV1vw3zB8sbDVuyauhdzo84i6n+o8=
Received: by 10.110.21.4 with SMTP id 4mr60484tiu.28.1219238351637;
	Wed, 20 Aug 2008 06:19:11 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 20 Aug 2008 06:19:11 -0700 (PDT)
Message-ID: <ca0f59980808200619v237d3e53m800a1534c301f0a5@mail.gmail.com>
Date: Wed, 20 Aug 2008 21:19:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48AC105D.20604@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48AC105D.20604@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: EFI report w/ linux 2.6.26.2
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
X-List-Received-Date: Wed, 20 Aug 2008 13:19:18 -0000

On Wed, Aug 20, 2008 at 8:38 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> I tested with both video=vesafb and video=efifb on a self-compiled
> Linux-2.6.26.2 with a config based on Ubuntu's, both with my own compile of
> GRUB SVN head and with Bean's grub2-efi compile that had mysteriously worked
> better for me in some ways.
>
> linux /... video=...fb agp=off root=/dev/sda4 gpt
> initrd /...
> boot
>
> + loading the 50MB initrd worked fine (I have no idea why my self-compiled
> Linux .ko modules are 5x the size of Ubuntu's :-)
> + it booted fine, except the graphics and sound (I could tell because of
> listening to disk noises and pressing the power button on the login screen
> did a clean shutdown as normal for Ubuntu; maybe I should've checked
> ssh-ing)
> - Linux failed at graphics both in console and X: Linux made a funny pattern
> on the screen that didn't change (though it was different the two times I
> tried booting through EFI).
> - No sound when there probably should've been
>
> maybe I'm still doing something wrong, I dunno :-) ... BIOS boot is still
> working great.  Although, I tried putting grub2-bios on a USB Flash drive's
> MBR[is that the right terminology? it is partitioned, not superfloppy], and
> when I tried booting from it on my MacBook, rEFIt told me that booting it
> failed and that it's probably because Apple's support for USB-boot is not
> very good.  So I don't think I got even as far as the point of discovering
> whether grub worked (it had mentioned an odd device.map(IIRC) to me when
> installing).

Hi,

Please take a look at the wiki page and see if you can make graphic
work by following the instructions:

http://grub.enbug.org/TestingOnMacbook

-- 
Bean


