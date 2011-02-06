Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PlwhI-0008Uj-DZ
	for mharc-grub-devel@gnu.org; Sat, 05 Feb 2011 23:58:04 -0500
Received: from [140.186.70.92] (port=52608 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PlwhC-0008FG-33
	for grub-devel@gnu.org; Sat, 05 Feb 2011 23:58:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1PlwgI-0005DV-TG
	for grub-devel@gnu.org; Sat, 05 Feb 2011 23:57:04 -0500
Received: from mail-yx0-f169.google.com ([209.85.213.169]:51970)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1PlwgI-0005DF-Lv
	for grub-devel@gnu.org; Sat, 05 Feb 2011 23:57:02 -0500
Received: by yxl31 with SMTP id 31so1683688yxl.0
	for <grub-devel@gnu.org>; Sat, 05 Feb 2011 20:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=+pWq2cBXuTpIZ7epa9RTYOW13z6FovExlPkP09k85Wc=;
	b=KmErKhDdwcPW4lrpJLyNdND+nW2BcJ3rLBThVJ2FoaiFP3o+qwvIWGOXZnyG612tIM
	ZfPomPQgQ1IctIt+Aph+H3fY1mmKUqwFTCt4kvsSkHleaujEEsHb8uZF8szlBw3ASqEW
	mx+2KBfmq1RzGaEMAwDmzdAZIwqceHseA9ON0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=faUQKqc/wbVp0Yuus5sGtYpzhzZSis3gOKE1Itrt5tBugPqxRK7xllrHWlkmixw1T2
	ca5LAyqLm4yNeX4V8A2irjsH2JyTrjH7HnPYx4FsZq7VfHOPvzQpMomCtogFv/TMjAfJ
	T0Xddkq9Ytadodj9MTvEESeEhYjnTyUPagpP8=
Received: by 10.236.103.145 with SMTP id f17mr27431170yhg.47.1296968221274;
	Sat, 05 Feb 2011 20:57:01 -0800 (PST)
Received: from [192.168.0.75] (cpe-72-181-111-242.satx.res.rr.com
	[72.181.111.242])
	by mx.google.com with ESMTPS id g63sm1817796yhd.15.2011.02.05.20.56.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 05 Feb 2011 20:56:59 -0800 (PST)
Message-ID: <4D4E2A1A.5090700@gmail.com>
Date: Sat, 05 Feb 2011 22:56:58 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTinGZAy-fucAUeoVA++SXFqDv5zBg3nwC4XeCRbR@mail.gmail.com>
In-Reply-To: <AANLkTinGZAy-fucAUeoVA++SXFqDv5zBg3nwC4XeCRbR@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
Subject: Re: AMI Aptio EFI booting problems on ASUS G73SW-A1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Feb 2011 04:58:02 -0000

Nate Weibley wrote:

> Per your suggestion I tried other linux distros with various kernels. So far
> none of the EFI enabled distros are working. They do work if booted via BIOS
> though, of course. Windows 7 64bit *does * boot appropriately via EFI, so
> it's hard to say where the fault is. If Windows is booting though, it seems
> more likely something is going wrong in the Linux kernel EFI handling, or
> perhaps as you say GRUB is passing incorrect pointers. Either way, they all
> exhibit the exact same behavior... the kernel is loaded, and at the point
> init should be called, the system stalls with no debug or error message.
> 
> I will continue testing as kernel revisions are released, but I'm not sure
> how else I can bang away at trying to get EFI to boot without any sort of
> error message or debugging info.

I am not an expert in GRUB or EFI, but what it sounds like to me is that 
the initrd for the systems you are using does not have EFI support.

Personally, I never use initrd but build my own kernels with all 
capabilities needed built in (not modules).  You can test this by 
building your own kernel and ensure EFI_PARTITION is built in during the 
configure phase.

   -> File systems 

      -> Partition Types 

          -> Advanced partition selection (PARTITION_ADVANCED [=y])

Then if the kernel image is, say, /boot/linux-2.6.37, an entry in 
boot.cfg like:

menuentry "My test kernel" {
         set root=(hd0,<your partition>)
         linux   /boot/linux-2.6.37 root=/dev/<your partition> ro
}

would be all that's needed.

That may not be your final answer, but if it does boot, then GRUB is 
doing it's job and the problem is in the distro you are using.

   -- Bruce

