Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OgeSu-0007ur-G2
	for mharc-grub-devel@gnu.org; Wed, 04 Aug 2010 09:57:04 -0400
Received: from [140.186.70.92] (port=54711 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OgeSr-0007ta-Gt
	for grub-devel@gnu.org; Wed, 04 Aug 2010 09:57:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OgeSq-0002xK-5s
	for grub-devel@gnu.org; Wed, 04 Aug 2010 09:57:01 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:51045)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OgeSq-0002x6-0Z
	for grub-devel@gnu.org; Wed, 04 Aug 2010 09:57:00 -0400
Received: by pvc30 with SMTP id 30so4457161pvc.0
	for <grub-devel@gnu.org>; Wed, 04 Aug 2010 06:56:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=clIgaegH8TLNtVK+oH3ap3rY2VH5eEhzsu+mGGJ3cgs=;
	b=voxLwqgVkqy6K7M1ne+zvP2NMfsbPPfp5SkZq77DQIyq4ehSut84BEuJX//Smhh+I8
	nt9vY7tvBj1r2mfnHmEMJBcQyOKouczEghYLRkt1Lxg/GHsTkRZHQc9nPWZKqsTB2Sd2
	Zx9Yn2gIHrMhl6lx4pkqAjr0tBG+G5OCCP35I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=prVsBClKW8VoD9rQjfhQfpbEP7egLieVCDR44EFIyihezg9zzlX4BPbz++M/KhopV2
	1bgXBDNfuJ4UrJiqkuAKQmFYFm4benAKV+v2VtWCIqdy9hxjqEKxrxeHyiEwe7/Y3ruK
	F5dHMhOp5sFAZZwkUhiBhH3XTXC1JTbK0Medk=
MIME-Version: 1.0
Received: by 10.114.60.6 with SMTP id i6mr10184301waa.214.1280930215780; Wed, 
	04 Aug 2010 06:56:55 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.158.146 with HTTP; Wed, 4 Aug 2010 06:56:55 -0700 (PDT)
Date: Wed, 4 Aug 2010 15:56:55 +0200
X-Google-Sender-Auth: IQkipmy8cLHtPokmFogZtPjeFpA
Message-ID: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-setup on ZFS (Re: [PATCH] Enable `grub-probe -t device' 
	resolution on ZFS)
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
X-List-Received-Date: Wed, 04 Aug 2010 13:57:02 -0000

2010/8/4, Seth Goldberg <seth.goldberg@oracle.com>:
>> I don't think this is the appropiate place for this kind of sanity check.
>> Keep in mind "grub-probe -t device" has many purposes, and for some of
>> them
>> (e.g. determining the partmap) the ZFS status is irrelevant.
>
>    Hmm.  I do see your point here, but then I'd ask how you plan to handle
> ensuring that all disks in a mirror are properly updated with boot/core.
> I think the proper thing would be either to have grub-probe output a set of
> devices, onto which grub-setup would iterate and install boot/core, or
> implement an abstraction that allows that to happen behind the scenes.  How
> does this work for lvm or other raids?

There are two approaches, one of them is simply to run grub-install for each
of the intended devices.  This is what Debian scripts do, and is independant
on the content in the partitions of those devices (lvm, raid, zfs, whatever).

The other is giving grub-setup special knowledge of the abstraction. We do
this for RAID1, see the code around:

util/i386/pc/grub-setup.c:      devicelist = grub_util_raid_getmembers
(dest_dev);

which allows user to e.g. "grub-install /dev/md0". Then the scripts
embed raid.mod
into core.img, and (in principle) after core.img has been loaded GRUB has RAID
mirroring protection to access /boot/grub/.

I suppose it's possible to do something similar for ZFS mirror layouts.

>    The question is: should GRUB2's installation be implicit or explicit for
> all members of a mirrored root pool when grub-setup is invoked.

Implicit approach only works for mirrored setup.  If you want to install to all
members in a non-mirrored pool, you still need explicit approach, so I'd only
implement implicit one if there's a clear benefit, such as the protection
offered by mirroring.  I would check if zfs.mod from grub-extras provides this
protection before trying to answer this question.

