Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcGKB-00082O-FK
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 07:21:55 -0400
Received: from [140.186.70.92] (port=47199 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcGK8-00080S-2u
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:21:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGK6-0002dG-Pd
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:21:51 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:43169)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGK6-0002d6-KS
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:21:50 -0400
Received: by wwb31 with SMTP id 31so2543557wwb.30
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 04:21:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=2ofAdIrzFtbixGQ0rRyKbW2ec7HAAjgUHHDrUt/zPH8=;
	b=Cj/jFt0AITYDeHeHHRYDA3q+YDvPUv8zdzNG8/nhVsYyAaHXGKotlddRCzrHQaVlDl
	eVzY/ZBbk1V+0Jkn45XKM4J3K6ZjjkjOI9z4GEGz4MMN9vUSQHJJs03AtNTedYnc6Fyw
	fDCe9LX4sTiYJMDR/OUNTsZIcyqbXF/0AvRQQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=vUpYsyQ0q3gwTZxtSSShDfilAVSsgUG/kTm2tAfoo4IVB8AFrOp4G6xyMWOnCHzGXW
	rHDm2F5JtHW31v039fL0ol3ZC2GGo9zigijXFagrYihPrE0tAoNIeKb40tdiTNtvU5Uh
	jnoaS+fRX9IB11QXOUY7VVZzjq++Sfu28bj7E=
MIME-Version: 1.0
Received: by 10.227.22.33 with SMTP id l33mr3310160wbb.101.1279884109662; Fri, 
	23 Jul 2010 04:21:49 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 23 Jul 2010 04:21:49 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007221116000.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
	<alpine.GSO.2.00.1007221116000.101472@oretfbsg.ybpny>
Date: Fri, 23 Jul 2010 13:21:49 +0200
X-Google-Sender-Auth: 6Cy1YUMDTL9hAoTweYtw2qVR3j0
Message-ID: <AANLkTin5Gf3sD8YDT9FjuarW-+1KFV6aRmH10EuaR1oV@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Fri, 23 Jul 2010 11:21:53 -0000

2010/7/22 Seth Goldberg <seth.goldberg@oracle.com>
>> I guess the API exported by libzfs can serve for this? =A0But first, I
>> have some concern about zfs.mod, I'll write a detailed mail about that
>> later.
>
> =A0That's how I'm implementing it, though libzfs is technically an uncomm=
itted interface.

What are you currently implementing? I just want to make sure I don't
duplicate existing work.

>> Uhm this sounds wrong, grub-setup isn't meant to handle filesystems
>> (it does something like you describe for RAID1, but only because it
>> can rely on the storage backend being 1:1).
>
> =A0[...] To be truly fault-tolerant, if we're booting from a zfs pool, th=
ere must be an embedded config file that searches for a (non-faulted) root =
device from the pool's mirrors as well. =A0Separate invocations for each de=
vice in the root pool mirror are fine, though.

Ah, I understand you now. You want to take advantage of ZFS' fault-tolleran=
cy
for boot blocks. I'm not sure this would make sense, because we have to giv=
e
up at some point (e.g. boot.img can't benefit from this), so we're just mov=
ing
the line. In any case, I just want the basic functionality to work and it's=
 not
currently in my plan to implement this (sorry ;-)).

> =A0BTW, I've run into a similar issue (comparing major/minors) in updatin=
g grub-probe to deal with zfs -- grub_make_system_path_relative_to_its_root=
() compares st_dev with the st_dev's of each path component. =A0This won't =
work on ZFS either because GRUB files are stored in the top-level filesyste=
m and because the root filesystem (for the purposes of GRUB2's $root) is a =
different filesystem than the top-level filesystem. =A0GRUB2 was never desi=
gned to deal with this kind of disparity (even at the RAID level).

Can you map st_dev to zpool name (and later to zpool devices) using libzfs?

