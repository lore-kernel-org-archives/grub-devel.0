Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H9RSs-0002mw-4N
	for mharc-grub-devel@gnu.org; Tue, 23 Jan 2007 14:37:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H9RSq-0002kC-V6
	for grub-devel@gnu.org; Tue, 23 Jan 2007 14:37:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H9RSo-0002ZM-Br
	for grub-devel@gnu.org; Tue, 23 Jan 2007 14:37:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H9RSo-0002Yg-48
	for grub-devel@gnu.org; Tue, 23 Jan 2007 14:37:50 -0500
Received: from [203.216.226.175] (helo=web3605.mail.tnz.yahoo.co.jp)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1H9RSn-0007mw-BF
	for grub-devel@gnu.org; Tue, 23 Jan 2007 14:37:49 -0500
Received: (qmail 65936 invoked by uid 60001); 23 Jan 2007 19:37:46 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=yj20050223; d=yahoo.co.jp;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=am/naK9wQlGIF7Wi6+9agFxjPRa9y+wxW+b/c39/9hvEJzBziQ30adJ3tOkZEydw/GW778XGwSiswY02T+DjAq/6WVrigHw5nuU0odMECFH8fb3gAZeVU+WNMXpoNaF3
	; 
Message-ID: <20070123193746.65934.qmail@web3605.mail.tnz.yahoo.co.jp>
Received: from [133.40.147.171] by web3605.mail.tnz.yahoo.co.jp via HTTP;
	Wed, 24 Jan 2007 04:37:46 JST
Date: Wed, 24 Jan 2007 04:37:46 +0900 (JST)
From: zunda <zunda616e@yahoo.co.jp>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <45B64583.7040402@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-2022-jp
X-detected-OS: FreeBSD 4.7-5.2 (or MacOS X 10.2-10.4) (2)
Subject: Re: grub2 sci-fi, the usb problem and the solution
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
X-List-Received-Date: Tue, 23 Jan 2007 19:37:53 -0000

Hi adrian15,

Thanks for the nice Sci-fi :-)

This is regarding the shift of BIOS drive numbers
when we have a USB pendrive on the PC.

--- adrian15 <adrian15@raulete.net> wrote:

> My solution for grub legacy is more or less (I need some advice if you
> do not mind) this one:
> 
> 1) Add a "preprocessor if" somewhere to see if we're going to build a
> normal grub or a usb rescue grub.
> 
> # if defined(USB_RESCUE)
> static const char *preset_menu = "usbshift\n";
> # endif
> 
> I think that activates the preset menu or kind of.

I actually have the following option in grub.conf (for
grub-legacy) on my USB pendrive so I can revert to the
boot loader installed to the regular location:

title Normal Harddisk
  map (hd0) (hd1)
  map (hd1) (hd0)
  root (hd0)
  chainloader +1

No, as you imagine, this only works when the boot loader on 
hd0 only depends upon the primary drive (hd0). Once it
tries to see hd1, there the pen drive is.

> Then usbshift command checks if grub is running from hd0,
> if it is true it should do the following thing with map commands.
> 
> Before:
> usb1 disk1 disk2 disk3 disk4 disk5
> hd0  hd1   hd2   hd3   hd4   hd5
> After:
> disk1 disk2 disk3 disk4 disk5 usb1
> hd0   hd1   hd2   hd3   hd4   hd5

Yes, this is good idea. It would be nice if we have a command like
  shiftdrives
to do the above so that I can rewrite the grub.conf like:

title Normal Harddisk
  shiftdrives
  root (hd0)
  chainloader +1

and we no longer have to worry about hd1 seen from the boot loader
on hd0.

What do you think?

my two cents,
zunda

--------------------------------------
Start Yahoo! Auction now! Check out the cool campaign
http://pr.mail.yahoo.co.jp/auction/



