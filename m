Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrkqg-0007t6-Gp
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 06:22:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yrkqe-0007sx-0j
	for grub-devel@gnu.org; Mon, 11 May 2015 06:22:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrkqZ-0003kG-Sa
	for grub-devel@gnu.org; Mon, 11 May 2015 06:22:07 -0400
Received: from mail-qc0-x231.google.com ([2607:f8b0:400d:c01::231]:36805)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrkqZ-0003k7-O0
	for grub-devel@gnu.org; Mon, 11 May 2015 06:22:03 -0400
Received: by qcbgy10 with SMTP id gy10so66227412qcb.3
	for <grub-devel@gnu.org>; Mon, 11 May 2015 03:22:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=OS9rgc2taAvTPgLBdY2x/J9TOzqO+WKPGewyTw8bq38=;
	b=lgDrmuARIXH9L+wbaFwvpjj4ORUnH/rz1uGJ9M9F3j2iJc3AaQDCKrtnGeZBpJ01Xx
	B7R3IfO6Ar9hvPCmboZisw5ffV8w8kO+RKsyPORhI99ARsNDom6dtWPnMGno57iGDdA7
	i3HEIhYHvE6Ykqd64A4fod0miEsF7CZ3n5UYg2f+yiYpIn2QeSMPsi+gXktZIkuC7+wN
	p1/Q3q1JAMxwZhi2XlXZvrpgEs4GYp5DJNo/P17s2fsbCpaxQQg7schzaYxQ3/jTUFKS
	5lLPKbbSSBlMkD/RqnIb1SmHcaVPhnrDjeLajlH6GVaiG/1mrKIgdJIxSNqjXMF4+jEV
	UAgg==
MIME-Version: 1.0
X-Received: by 10.140.236.147 with SMTP id h141mr12909865qhc.77.1431339723121; 
	Mon, 11 May 2015 03:22:03 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Mon, 11 May 2015 03:22:02 -0700 (PDT)
In-Reply-To: <20150511093646.GA17438@aepfle.de>
References: <20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
	<CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
	<20150511093646.GA17438@aepfle.de>
Date: Mon, 11 May 2015 13:22:02 +0300
Message-ID: <CAA91j0WN_+nW5dZWhzJhe-nDi=yViBZODrmiusBZSUvYS5X9fw@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::231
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
X-List-Received-Date: Mon, 11 May 2015 10:22:09 -0000

On Mon, May 11, 2015 at 12:36 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Fri, May 08, Andrei Borzenkov wrote:
>
>> On Fri, May 8, 2015 at 2:15 PM, Olaf Hering <olaf@aepfle.de> wrote:
>> > On Fri, May 08, Vladimir 'phcoder' Serbinenko wrote:
>> >
>> >> That's not the plan which is pushed by xen guys. They propose to make grub
>> >> stored on dom0 to just load grub from a predefined place in domU. This I.a.
>> >> allows easier upgrade of bootloader for distros as they don't have to worry
>> >> about dom0 having very old grub.
>> > Thats news, where was that proposed and discussed?
>> http://xenbits.xen.org/docs/unstable/misc/x86-xenpv-bootloader.html
>
> Where is that implemented anyway?

I do not think it is right now. I also do not really know what is the
status of this proposal. Still this two stage approach look more
interesting as it gives domU admin full control over boot loader to
use.

SUSE could be the first :)

>                                                            I fail to find code for that in grub2
> sources. But as noted elsewhere, this is within the guest. Nothing would
> load binaries from the suggested location. And there can be several
> disks, each containing the suggested layout. Its still up to the host
> admin to start a guest with a given kernel= and extra= from domU.cfg.
>
> But without changes such as
> <1431336508-17290-1-git-send-email-olaf@aepfle.de> it will be impossible
> for the host admin to load files from a specific disk (be it a disk or a
> cdrom). Imagine your PC without the BIOS provided boot menu behind F12
> (or whereever), everything would need to go to the first disk.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

