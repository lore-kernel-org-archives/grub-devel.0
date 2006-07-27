Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G6EDm-0000eK-R6
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2006 18:20:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G6EDl-0000cb-RU
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:20:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G6EDk-0000av-Mi
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:20:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G6EDk-0000as-H8
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:20:44 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G6EFb-0007nY-De
	for grub-devel@gnu.org; Thu, 27 Jul 2006 18:22:39 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id EE7413CA506B3
	for <grub-devel@gnu.org>; Fri, 28 Jul 2006 02:20:13 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B0AD83CA506B2
	for <grub-devel@gnu.org>; Fri, 28 Jul 2006 02:20:13 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Jul 2006 00:20:42 +0200
User-Agent: KMail/1.8.2
References: <87slkr2kgs.wl%jeroen@vrijschrift.org>
In-Reply-To: <87slkr2kgs.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200607280020.42679.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.260949, version=0.17.2
Subject: Re: Support for RAID in grub-setup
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
X-List-Received-Date: Thu, 27 Jul 2006 22:20:46 -0000

On Monday 24 July 2006 15:36, Jeroen Dekkers wrote:
> I'm a bit behind the schedule I created for SoC (I had some unplanned
> things happening the last 2 weeks), but I've just committed the RAID
> support for grub-setup and I'm going to work on LVM support very soon.

Great.

> Grub-setup will ask Linux for the members of the RAID array that is
> given as destination device. It will then install on the MBRs of those
> devices and embed core.img after MBR. If it can't embed the core image
> it will fail, I'm not sure whether we should support reading core.img
> from a RAID array...

Personally, I like to see that every part can be read from a RAID device, but 
maybe not so important in reality....

> I let grub-setup put the RAID device directly into the prefix and put
> -2 in grub_install_dos_part. I've modified make_install_device() in
> init.c to leave the prefix alone when grub_install_dos_part is -2.

So, if my understanding is correct, core.img is read from a single disk, but 
the rest is handled in a RAID device, right?

Okuji


