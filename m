Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtMZW-0001Ip-Rt
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 11:28:26 -0400
Received: from [140.186.70.92] (port=51527 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtMZQ-0001H2-Od
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:28:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <futur.andy@googlemail.com>) id 1OtMZM-00029m-Hf
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:28:20 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:64684)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <futur.andy@googlemail.com>) id 1OtMZM-00029e-D5
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:28:16 -0400
Received: by bwz6 with SMTP id 6so248274bwz.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 08:28:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=Gfl/3TTqFWA/FUebuKSuXY6U2G+SYTz4tWWaV9edrEY=;
	b=B1PrQHrh95DN/WWVMhP6RU2TtSxvKtjl+Lj3chQFp4fdglk8EXoz0oz6TW0+DhWHad
	Xoz7Scj8T7KWv7WSi5kVbQP3UHCQeLuWU6Zu0AZXvjynJxcUVxLR/hOkiw8pPaS2yL4c
	EBsxz06Keqs8PnseklI6glRdimoLgn/3Ip/+A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=ZyWTNzrd6tnK2+WVt8s6sFdZynG9JLeD6nQbz17fo/S7NO4UwjFPv9wJ3K10d+bap9
	0a/yYm67/1zNDpQsGlZI0caejsnAElZFKAtryUdqGC1olVH9wh22NBxEOZY9GPYs/vg8
	e8+J2K5iXwMRdLEAYLmwMXmDpVZztvRDDl1iU=
Received: by 10.204.161.212 with SMTP id s20mr111110bkx.184.1283959694935;
	Wed, 08 Sep 2010 08:28:14 -0700 (PDT)
Received: from [192.168.178.55] (p5B0CBC61.dip.t-dialin.net [91.12.188.97])
	by mx.google.com with ESMTPS id x19sm122676bkv.21.2010.09.08.08.28.08
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 08 Sep 2010 08:28:14 -0700 (PDT)
Message-ID: <4C87AB87.2070508@googlemail.com>
Date: Wed, 08 Sep 2010 17:28:07 +0200
From: Andreas Born <futur.andy@googlemail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100721 Lightning/1.0b1 Thunderbird/3.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100907234220.54cf8040@gmail.com>
In-Reply-To: <20100907234220.54cf8040@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 15:28:25 -0000

Hi,

we're building our LiveCD with Grub2. You can have a look at the config 
files we use/generate here: 
http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/livegrub2/
The other live stuff in general is here: 
http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/
For the buildscript look here (scroll towards the end for the grub2 
related stuff): 
http://salix.svn.sourceforge.net/viewvc/salix/salix-live/trunk/build-salixlive.sh?revision=1638

There are some issues though:
  - Black border displayed around the initial splash screen (maybe fixed 
in trunk, haven't read so on the maillist)
  - Starting Grub2 fails on my pretty new desktop (the only such report 
as far as I'm concerned)
  - Graphics are pretty slow

Andreas

Am 08.09.2010 04:42, schrieb Teresa e Junior:
> Hello, GRUB developers!
>
> I'm fighting to replace isolinux with GRUB2 in the Live System I'm
> about to release. I already got the CD to boot with GRUB2, generating
> the ISO with grub-mkrescue. I think there must be some smarter way to
> do this, but I can't find out.
>
> But due to some features I need (not the eyecandy), I noticed the CD
> only boots without gfx support (which is the most important for me).
>
> I already tried using --modules="linux ext2 fshelp ls boot pc coreui vbe
> png jpeg gettext gfxmode" without any success. Tried some burg-mkisofs
> and xorriso commands, but I believe I miss something. Typing
> `configfile /grub.cfg' won't help either.
>
> Your help will be very appreciated, for we've been struggling for not
> a few hours!
>
> Teresa e Junior
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>    


