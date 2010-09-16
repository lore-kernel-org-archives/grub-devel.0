Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ow3o2-00017M-Ot
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 22:02:34 -0400
Received: from [140.186.70.92] (port=48338 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ow3nz-00016u-PG
	for grub-devel@gnu.org; Wed, 15 Sep 2010 22:02:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ow3ny-0002F1-Dh
	for grub-devel@gnu.org; Wed, 15 Sep 2010 22:02:31 -0400
Received: from fed1rmmtao103.cox.net ([68.230.241.43]:48361)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ow3ny-0002Ev-4e
	for grub-devel@gnu.org; Wed, 15 Sep 2010 22:02:30 -0400
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao103.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP id
	<20100916020230.UWVT23084.fed1rmmtao103.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Wed, 15 Sep 2010 22:02:30 -0400
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id 7E2U1f00B3gixDg04E2U4l; Wed, 15 Sep 2010 22:02:28 -0400
X-VR-Score: -200.00
X-Authority-Analysis: v=1.1 cv=e4n1ZjYY/MidH6WTRS5qGD+cSaIt2UqZNViAts1RHs8=
	c=1 sm=1 a=8nJEP1OIZ-IA:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=TXEnR3W8aACpUX8Z7U0A:9 a=TVVoAimMGBUEnipiieuL1ovcuSoA:4
	a=wPNLvfGTeEIA:10 a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Authentication-Results: cox.net; none
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 9215D8094D60
	for <grub-devel@gnu.org>; Thu, 16 Sep 2010 02:02:58 +0000 (UTC)
References: <20100910173329.GX21862@riva.ucam.org>
	<cone.1284576904.92667.30634.1000@toolshiner.phx1.kidfixit.com>
	<4C914FF4.1050500@gmail.com>
Message-ID: <cone.1284602578.62062.30634.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 15 Sep 2010 19:02:58 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="ISO-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: grub-setup inflexibility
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
X-List-Received-Date: Thu, 16 Sep 2010 02:02:32 -0000

 [UTF-8]Vladimir 'Æ-coder/phcoder' Serbinenko writes:

> On 09/15/2010 08:55 PM, Joey Korkames wrote:
>> Colin Watson writes:
>>
>>> On Xen (I'm told), it's possible to assign disk images in the host to
>>> things that are named rather like partitions in the guest (e.g.
>>> /dev/sda1), but that don't have an associated disk (e.g. /dev/sda);
>>> indeed, the latter device is nonexistent.  This confuses
>>> grub_util_biosdisk_get_grub_dev.
>>>
>>> There's really no other situation in which I think it's terribly
>>> plausible that you might have /dev/sda1 but not /dev/sda, so it seems to
>>> me that in this case we can reasonably treat the apparent "partition" as
>>> a disk in its own right.
>>>
>>
>> Can we make some of these 'decisions' switchable on the command line?
>> I perform a lot of block device redirections (Xen, iSCSI, nbd, etc) or
>> work from live cd's (where / is merely rootfs+unionfs with no disk,
>> but /boot is a mounted disk), and grub-setup raises fatal objections
>> that I would like to override when _I_ know what devnodes the
>> bootblocks and the filesystems belong on.
>>
> It looks like you confused grub-setup (called from grub-install) with
> grub-mkconfig (called from update-grub). Former accesses only to
> /boot/grub and it needs to know about /boot/grub in order to configure
> image correctly.

Nope, I really do mean grub-setup. The situations I described also confuses
grub-install and grub-mkconfig's sh functions, but I generate my own configs 
so I don't use those. 

I was looking at the grub-setup code and just saw a new option, 
--skip-fs-probe . I'll try that for the livecd edge case and if that 
doesn't fix my problems, then I'll try to get a detailed breakpoint where 
grub-setup gets confused.




