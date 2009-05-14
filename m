Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4ah2-00006K-CW
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 09:09:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4ah1-00006D-73
	for grub-devel@gnu.org; Thu, 14 May 2009 09:09:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4ah0-00005Y-Ip
	for grub-devel@gnu.org; Thu, 14 May 2009 09:09:46 -0400
Received: from [199.232.76.173] (port=35227 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4ah0-00005H-3W
	for grub-devel@gnu.org; Thu, 14 May 2009 09:09:46 -0400
Received: from qw-out-1920.google.com ([74.125.92.145]:45855)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M4agz-0005aR-3q
	for grub-devel@gnu.org; Thu, 14 May 2009 09:09:45 -0400
Received: by qw-out-1920.google.com with SMTP id 4so879414qwk.24
	for <grub-devel@gnu.org>; Thu, 14 May 2009 06:09:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Fa3sS4ACXBjtbCvC4RVpcBohCVvlV/MS1YbYyiVRRaY=;
	b=gLk9PWemRWIVJ9ex689LFxu+6NdKxSRNWP1s0BFVFaA+x9mLTh0la+wOlFqAv07MSH
	56PFYvFJxDW+y7Ch1OENmUQRgN3iZJ+k/XayuKVf+x3agwjN0RNBqMNKjLEh+pQGPyS2
	MWy5h9WrElmbxeNcNDH/xjlx64VtPN0psuUJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=q85XjD/FW9KUhBpkTyZORPkOo4FBziSE7Sp1fxpckAq7kvaHThW0ETO9h9DBDoh/rB
	MvCOh9AY/YxCKX4q/ZDN3VNWNAIHwmRcxtkWfz5Gv/K9oE4dH7w5EGn2pmhmKXxXTY7O
	BBQ7q3JzT844RhWRAb9JLJyFzS4Me28ydz6+U=
MIME-Version: 1.0
Received: by 10.220.73.9 with SMTP id o9mr3417873vcj.41.1242306584067; Thu, 14 
	May 2009 06:09:44 -0700 (PDT)
In-Reply-To: <4A0C1058.3090009@bull.net>
References: <4A0C1058.3090009@bull.net>
Date: Thu, 14 May 2009 23:09:43 +1000
Message-ID: <7abf96460905140609gc1c6c9cp210f6d53c0d23c90@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to boot a USB drive from a CD ?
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
X-List-Received-Date: Thu, 14 May 2009 13:09:47 -0000

Seems to be what you want;
http://forums.whirlpool.net.au/forum-replies-archive.cfm/843532.html

On Thu, May 14, 2009 at 10:36 PM, Serge Noiraud <serge.noiraud@bull.net> wr=
ote:
> Hi,
>
> My problem is exactly like below :
>
> I plug a usb device on a bootable usb machine.
> The BIOS see 4 disks on the usb drive ( LUNs )
> The first one is a linux distribution.
> The second one is another linux distribution.
> The third is a XP and the fourth is Vista.
>
> When I select one of them with the F8 key at boot, it works.
>
> When I am on a machine without usb boot possibility, I would like to boot
> from a CD.
>
> I tried many things, but impossible to do that.
>
> For example, if I have :
>
> LUN 1 : 2008
> rootnoverify (hd1,1)
> configfile (hd1,1)/grub/menu.lst
>
> This doesn't work.
> I load menu.lst but all references in menu.lst are from hd0.
> I am on hd1, so I can't boot.
>
> If I use ( I would like to use this ) :
>
> LUN 1 : 2008 with mapping
> rootnoverify (hd1,1)
> map (hd0) (hd1)
> map (hd1) (hd0)
> chainloader +1
>
> In this case, I get : GRUB Loading stage2...
> I'm always waiting for my menu.lst
>
> So I'm looking for one solution which could be :
> really map hdx to hd0 for grub to works correctly.
> or a method to really hide hd0.
>
> Is this possible ? with grub ? with grub2 ?
> Do you have one solution ?
>
> I never saw one solution for this on google.
>
> --
> Serge Noiraud
>
> Linux, c'est mieux. Firefox, c'est mieux. OpenOffice, c'est mieux.
>
> D=E9veloppeur projet : http://www.gramps-project.org/
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


