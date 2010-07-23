Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcGuK-0004kO-Nr
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 07:59:16 -0400
Received: from [140.186.70.92] (port=41111 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcGuI-0003yD-3t
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:59:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGob-0000rM-EU
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:53:22 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:33055)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGob-0000rI-9A
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:53:21 -0400
Received: by wyg36 with SMTP id 36so125848wyg.0
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 04:53:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=DfNXhAdp7TB7c5JnJVnUtrNTFnswyesTfymWqfqp2aw=;
	b=kILMFXsN1KqdeZxwn2al82JzSGo/sIxzqDNsv9Oj1Tnn/6/2p9VrXaEyRIvKmsVTF3
	zCX5GjP+cfMlonGm3n45R/ETQDOCXf4G6EsQ1MvXRNbQbNu8tyO3Y3K6fgrpy7bdmyp2
	3/LuhroQluDXjDou/G0+dPd/GHg64yQ0HcZzo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=u0y1ohT3S61ARkvGJr3I6ELiJDk6wukYyCSYh3LQKJGQQYRCjqnkKfIRiiIp89ITqC
	kln+RiCcmJVAM+h1yciYlOPCvNSvKqlZ8EVoIy7x9vLdFL9U8jCFRo5JV9bYEGZUrb87
	eKJvAuLwiyw5rQ3x+WQReOFygo7btFue2UyWI=
MIME-Version: 1.0
Received: by 10.227.7.94 with SMTP id c30mr3428469wbc.45.1279886000136; Fri, 
	23 Jul 2010 04:53:20 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 23 Jul 2010 04:53:20 -0700 (PDT)
In-Reply-To: <AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
Date: Fri, 23 Jul 2010 13:53:20 +0200
X-Google-Sender-Auth: bJvC28fogPQeKKpyas_Xat1UJjY
Message-ID: <AANLkTik6RrDUPXuGbQeOusge_AJntOBzNuuisNDHoGM5@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Fri, 23 Jul 2010 11:59:15 -0000

The problem I see with current zfs.mod is that it integrates with GRUB using
the "filesystem model", i.e. each pool has one
backend (the storage device) and one frontend (the filesystem).

But ZFS is different in both ends: each pool can use N storage devices
and provide M filesystems. In the current representation this yields
two problems
for GRUB:

 - zpools where more than one device is essential (i.e. not just
mirror like RAID1)
   aren't accessible.

 - To allow more more than one filesystem in a zpool, filesystems are
selected in
   a special manner, e.g.:
   (hd0)/@/
   (hd0)/foo@/
   This collides with an assumption consistently made by GRUB utilities
   and scripts: that you can construct a GRUB path by combining the result
   of make_path_relative_to_its_root() (known at install time) with the device
   that contains this filesystem (usually known at run time).

My impression is representing ZFS as a filesystem is doable, but not
the best fit.
ZFS is much more like what GRUB calls an "abstraction" (RAID or LVM). In fact
if you take LVM interface:

grub> ls
(hd0) (hd1)
grub> insmod lvm
grub> ls
(hd0) (hd1) (foo) (bar)

the only difference for ZFS is that (foo) and (bar) are provided directly as
filesystems (like pxe.mod does) instead of block devices for GRUB to probe.

So my intention is to readjust zfs.mod to follow this interface. Aside
from enabling
multi-device pools, this will also make it much easier to support ZFS
in the install
utilities and scripts later.

Comments / objections / suggestions?

