Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W7J52-0003kj-3Q
	for mharc-grub-devel@gnu.org; Sun, 26 Jan 2014 01:20:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35171)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1W7J4t-0003jL-EK
	for grub-devel@gnu.org; Sun, 26 Jan 2014 01:20:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1W7J4m-0000HA-1G
	for grub-devel@gnu.org; Sun, 26 Jan 2014 01:20:19 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:32880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1W7J4l-0000H0-RW
	for grub-devel@gnu.org; Sun, 26 Jan 2014 01:20:11 -0500
Received: from mail-ig0-f174.google.com (mail-ig0-f174.google.com
	[209.85.213.174])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id A582233F6EF
	for <grub-devel@gnu.org>; Sun, 26 Jan 2014 06:20:10 +0000 (UTC)
Received: by mail-ig0-f174.google.com with SMTP id hl1so6245886igb.1
	for <grub-devel@gnu.org>; Sat, 25 Jan 2014 22:20:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=xpu2+AQx7hdBoJPPlAj64XE+wDeCx7DhsWykQ0LDXtY=;
	b=VYUx03BmTBSit6vG/ogESgH6Uzw/vy4PK7UVYLY4E6oaMNfmZritJPiVltNiYO4zRp
	9grvq/8aTSfzFiCtwuFzMWlhV+0g9A/+FnLbzG/r7png6KvSiYywvpLLznwRe/faRDSn
	o7jztH5Jb/Z1CWjSfrPiIzL1anmSHbZHuZKlzYTWBPDki5AY2EvPQnGJc+GXaDtMPjkM
	PIHgVo807BPH/4TxV4v5+xaHomkoGQ2FaYk7oHauenDCP5vpSC4wsGW025wN0MlbnybE
	Oa8kdxnhoyQ7f9UGXYsF+/kUbkOwrBzbwjgWLVaNGT9cmOQ/8K7Q1HuNZ/VGGK12EPJf
	yn0Q==
MIME-Version: 1.0
X-Received: by 10.50.78.200 with SMTP id d8mr11910500igx.38.1390717209243;
	Sat, 25 Jan 2014 22:20:09 -0800 (PST)
Received: by 10.64.86.234 with HTTP; Sat, 25 Jan 2014 22:20:09 -0800 (PST)
In-Reply-To: <20140126091653.727f82e4@opensuse.site>
References: <1390700460-30725-1-git-send-email-floppym@gentoo.org>
	<20140126091653.727f82e4@opensuse.site>
Date: Sun, 26 Jan 2014 01:20:09 -0500
Message-ID: <CAJ0EP42eRDfUyV=91w3y6uZ8Xad=Aut4RgQm-s4pm4Zntk5k8Q@mail.gmail.com>
Subject: Re: [PATCH] grub-install: Improve support for partitioned loop
	devices.
From: Mike Gilbert <floppym@gentoo.org>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sun, 26 Jan 2014 06:20:27 -0000

On Sun, Jan 26, 2014 at 12:16 AM, Andrey Borzenkov <arvidjaar@gmail.com> wr=
ote:
> =D0=92 Sat, 25 Jan 2014 20:41:00 -0500
> Mike Gilbert <floppym@gentoo.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> * grub-core/osdep/linux/getroot.c (grub_util_part_to_disk): Detect
>> /dev/loopX as being the parent of /dev/loopXpY.
>
> Those devices are normally device-mapper ones (created by kpartx) and
> grub already detects parent by following device-mapper tree. What
> exact problem are you trying to solve?

The kernel supports partitioned loop devices without device mapper.
These can be set up using losetup -P, or by calling partx from
util-linux.

