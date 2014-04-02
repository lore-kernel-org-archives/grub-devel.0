Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVIQg-0005dG-1i
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 06:29:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVIQd-0005b9-EL
	for grub-devel@gnu.org; Wed, 02 Apr 2014 06:29:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVIQc-0007DV-AI
	for grub-devel@gnu.org; Wed, 02 Apr 2014 06:29:55 -0400
Received: from mail-wg0-x22c.google.com ([2a00:1450:400c:c00::22c]:57515)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVIQc-0007DE-40
	for grub-devel@gnu.org; Wed, 02 Apr 2014 06:29:54 -0400
Received: by mail-wg0-f44.google.com with SMTP id m15so8858785wgh.27
	for <grub-devel@gnu.org>; Wed, 02 Apr 2014 03:29:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=RopiqtqfvSfAwHcXJcSCc1khtawRGzdacG6bHZREj6g=;
	b=ay0/uCBV1Zsfup07UigQNQ6dAysFkJjP0BzdTNjgn7LqlzfEiNvcvVX/Xx5Oy/Ff+S
	Z+GYPaM46BkVKeuzgaG0ZsAS6LQygdwBVn6uo1hmHp/GDUhAuQIM4E238rUgZoZONWUh
	n+FnwBvt3uKrCr4vtmpZeYwgb27gBhYs7Wx2Auzrv0YUkaojRYbdEdbwK0uz3AuBacev
	2/zSbKxjUKrt6SbI0LuiriUwgzO8qMmbhwNr4Z7axdjjfW53i7h4RZFxv8Vlynoh9p4D
	4zHQBjivX9OwDKVQbcPLMujHO4hu2hdeYsS5ddnMiXWCzvLK7oKv5ybm5mcOY8yPV8IP
	mn8Q==
MIME-Version: 1.0
X-Received: by 10.194.59.226 with SMTP id c2mr30416814wjr.6.1396434590840;
	Wed, 02 Apr 2014 03:29:50 -0700 (PDT)
Received: by 10.216.253.135 with HTTP; Wed, 2 Apr 2014 03:29:50 -0700 (PDT)
In-Reply-To: <20140402084330.GA6303@linux-dsax.tai.apac.novell.com>
References: <20140401074548.GB28903@linux-dsax.tai.apac.novell.com>
	<20140401200644.0fecf331@opensuse.site>
	<20140402084330.GA6303@linux-dsax.tai.apac.novell.com>
Date: Wed, 2 Apr 2014 14:29:50 +0400
Message-ID: <CAA91j0U3P+EO0ihHTWdMyO9=rG3AEgCBWDLs74V7-u0eFFsHag@mail.gmail.com>
Subject: Re: pvgrub2 and old grub menu.lst
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22c
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Apr 2014 10:29:56 -0000

On Wed, Apr 2, 2014 at 12:43 PM, Michael Chang <mchang@suse.com> wrote:
> On Tue, Apr 01, 2014 at 08:06:44PM +0400, Andrey Borzenkov wrote:
>> =D0=92 Tue, 1 Apr 2014 15:46:22 +0800
>> Michael Chang <mchang@suse.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>> > While trying to boot xen pv guest with old grub config (menu.lst),
>> > the pvgrub2 loads it's menu successfully, but when you attemp to boot
>> > the kernel it failed with the following message.
>> >
>> >   error: couldn't load file /boot/vmlinuz-3.0.76-0.11-xen.
>> >   error: you need to load the kernel first.
>> >
>> >   Press any key to continue..."
>> >
>> > The kernel is there and boots fine with pygrub.
>> >
>> > After some investigation, it boils down to the menu.lst has explicitly
>> > set it's root device to (hd0,1) and therefore the root device is not
>> > recognized by pvgrub2.
>> >
>> > title Xen -- SUSE Linux Enterprise Server 11 SP3 - 3.0.76-0.11
>> >   root (hd0,1)
>> >   kernel /boot/vmlinuz-3.0.76-0.11-xen root=3D/dev/xvda2 resume=3D/dev=
/xvda1
>> > splash=3Dsilent showopts initrd /boot/initrd-3.0.76-0.11.xen
>> >
>> > I'd like to know whether old grub configuration is considered or plann=
ed
>> > to work with pvgrub2 ? And is it a viable suggestion to have (hdX,Y) a
>> > valid xen disk name because it's quite common in some existing configs=
 ?
>> >
>>
>> I believe this technically should work; but this needs someone who
>> knows how Xen disks is mapped to hd number in legacy grub.
>>
>> It would be something like (completely untested)
>
> Thank you for the patch. I applied it and tried to test it. The
> virtdisks[i].handle never matched with num as it's id of the disk (on
> my system it is 51712).
>

As I said, completely untested :)

> Please pardon my ignorant, can num be the index to the virtdisks array
> to get the mapped xen disk ?
>

pv-grub additionally sorts by handle:
http://xenbits.xen.org/gitweb/?p=3Dxen.git;a=3Dblob;f=3Dstubdom/grub/mini-o=
s.c;h=3D9d4bcc76d5f3e9907889948ee0dcea32e19c185b;hb=3DHEAD#l73

So to actually map pv-grub hdX we need to do the same.

