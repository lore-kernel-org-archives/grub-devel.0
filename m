Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtEhC-0006JI-EY
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 01:27:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtEh9-0006Gk-2H
	for grub-devel@gnu.org; Mon, 13 Apr 2009 01:26:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtEh4-0006DP-JS
	for grub-devel@gnu.org; Mon, 13 Apr 2009 01:26:58 -0400
Received: from [199.232.76.173] (port=49316 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtEh4-0006DK-1L
	for grub-devel@gnu.org; Mon, 13 Apr 2009 01:26:54 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:49921)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtEh3-000089-NU
	for grub-devel@gnu.org; Mon, 13 Apr 2009 01:26:53 -0400
Received: by rv-out-0708.google.com with SMTP id f25so2240067rvb.6
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 22:26:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fuO26dJpv6WLu7KQlmtR+gOAqsl8vsyTNPpZeHejrjk=;
	b=XRyTzfIItpW9KO+C7suzQZb6XfSIB47Sp6/v16+41WhBUrt/xWnhEXRCVqE5fgRK9z
	LjphDgVR0vR/EYgKAmQsAUYNz9Jg/kKUgoRxYi5bHyasvBufIrVuT9OJ97Ar4NDq7f+W
	R4oRhskfJaZ/1O3PJHnh1Z5mdWyLXCWb2Dhtg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Mu8voEzcpwJ60zjIkJS7asxK3kqyqYLplTg/4UTK0Buf4/9KLYDanqLvDj/vvc9rlD
	ZQNvvWyJjlKTX/ls7TwtueE8uE2MUoHOuWciTdXjR+yHms5yedUk6Qsyd1soc87t74Xu
	VPYnkXOth4hNnn/noPvs5OdFSKxdtIWaMXYNI=
MIME-Version: 1.0
Received: by 10.142.154.9 with SMTP id b9mr2462051wfe.327.1239600412965; Sun, 
	12 Apr 2009 22:26:52 -0700 (PDT)
In-Reply-To: <ca0f59980904122053o70e0d9e2h53921629120fc134@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<7abf96460904121926w20636510i4541c27b6630d075@mail.gmail.com>
	<7abf96460904121958g4096dde2m5e396eb8e0a64a86@mail.gmail.com>
	<ca0f59980904122053o70e0d9e2h53921629120fc134@mail.gmail.com>
Date: Mon, 13 Apr 2009 15:26:52 +1000
Message-ID: <7abf96460904122226t636e688o1220594242dd810f@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Mon, 13 Apr 2009 05:26:59 -0000

Hello

Thanks once again for replying.

I wouldn't mind maintaining the port, though probably only
temporarily, seeing as I have a job starting tomorrow.

However, first I need to get GRUB2 working properly, with the 64-bit
FreeBSD entry.

I have Fedora 64-bit installed onto an ext3 partition. How do I
install this patch to the GRUB contained on this partition?;

####################
# title Fedora (2.6.27.5-117.fc10.x86_64)
#	
# root (hd0,6)
#	
# kernel /boot/vmlinuz-2.6.27.5-117.fc10.x86_64 ro
root=UUID=385fefd2-c92b-40c6-a9b0-ada4fd408dba rhgb quiet
# initrd /boot/initrd-2.6.27.5-117.fc10.x86_64.img
####################

I would also like to add this capability to Ubuntu 64-bit's GRUB,
which is contained in its bootsector (hd0,8)

Please tell me how to add 64-bit FreeBSD capability to my GRUB2 and
(if possible) my GRUB.

Thanks in advance,

Panarchy

On Mon, Apr 13, 2009 at 1:53 PM, Bean <bean123ch@gmail.com> wrote:
> On Mon, Apr 13, 2009 at 10:58 AM, Chip Panarchy <forumanarchy@gmail.com> wrote:
>> Hello
>>
>> Sorry, I forgot to thank PHcoder.
>>
>> Thank you also PHcoder, with Bean's patch, and your
>> enchancements/patch-of-patch, I should be able to successfully install
>> FreeBSD 64-bit onto a Logical Partition
>> (http://forums.freebsd.org/showthread.php?t=3248), by using the GRUB2
>> bootloader, instead of the FreeBSD BootLoader.
>>
>> So much thanks to both PHcoder and Bean!
>>
>> You have greatly helped me (and others), this will help me so much!!!
>>
>> Thanks once again,
>
> Hi,
>
> You're welcome. I only test primary partition, but logical partition
> should be working as well.
>
> BTW, there is currently no port for grub2 in freebsd, but I think it
> should build properly, anyone wants to maintain a port ?
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


