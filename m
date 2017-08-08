Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dfDwC-0007lU-7O
	for mharc-grub-devel@gnu.org; Tue, 08 Aug 2017 19:29:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50821)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1dfDwA-0007lF-BZ
	for grub-devel@gnu.org; Tue, 08 Aug 2017 19:29:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1dfDw7-0006S4-6U
	for grub-devel@gnu.org; Tue, 08 Aug 2017 19:29:22 -0400
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:36069)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1dfDw6-0006Qr-ST
	for grub-devel@gnu.org; Tue, 08 Aug 2017 19:29:19 -0400
Received: by mail-wm0-x230.google.com with SMTP id t201so18934610wmt.1
	for <grub-devel@gnu.org>; Tue, 08 Aug 2017 16:29:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=3o7QtXY/fgscqaUL5vKqbdJ4QKeFNA29Q1Mz4KIQMnU=;
	b=wlEB4XKnXasE9EC/X9g636KL53fii2o5b/VNJBdXkpig9vyZi5QRAvawTm62ulVVaS
	9eWj76AHK9hgf8mcL12pj6uQ1O9Uwk5ji/+w2K1p6gCmWkB9JbKB6oh0pXgTY5vJX0ah
	A+zvFZJbZLtF3uNtTGnw1ko2RlsI5kbsb6KN1D/K98wZ7EPVk0fm09dsvUwJMHYCACfa
	CQKxxrlPD5NHN0n3+QoOqjbdBs3YccMMhsIUp3dSOUdCd5Dr4tsQDy2oiZYIyaSP+LPd
	DdA01qshFDuLoDL0rRUu8J+p5eBgME/fVHt1dAiRtZuKIDRQAyXnlrIUw2cO5v0rTr2G
	E6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=3o7QtXY/fgscqaUL5vKqbdJ4QKeFNA29Q1Mz4KIQMnU=;
	b=rur3bic//KXj99sD5Rt7YR872qCZZRPhtG0jrWr7rJ60GwT04HxFBBWdaopt2MRi5/
	6MfYM4c2DqaLhry0+aHFlHm8HSXzGnGIT/nWdMBu0Evh3y2iK/gEPB/oxEtlb4XeBhdz
	yerVtyrSE0IYKUfp4bW9kJuM2PhdQ7WhMKFQTUcq+BcTGNby+ffu2EB/QMOXYs+bBWIx
	WXfZ1dJaS0PHecRcdbNIzPLZj6z54yk+xtCk1sNPtVoNLs1Lgodo8tXtR9W+42VxNdkT
	fIL+OHtY/k+9fLAAk8STVd0h5KTCYfYcvxoL3nmimtRZpPqULrEz9eWaRVit+ztK1pgE
	FImg==
X-Gm-Message-State: AHYfb5jZrHwwNNaCez03X2X+O4CYE70BZWnu7bOCl1cWMyzMXw8T2QXG
	N/izMCjrI0S44CbjXB2GzzCn0N5vZMTF
X-Received: by 10.80.171.227 with SMTP id u90mr6119826edc.80.1502234957488;
	Tue, 08 Aug 2017 16:29:17 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 10.80.168.196 with HTTP; Tue, 8 Aug 2017 16:29:16 -0700 (PDT)
X-Originating-IP: [69.7.113.30]
In-Reply-To: <CAEaD8JOvG0=8UT0botAEYureHMOJQWgZVkgEYZnzDNN4ohVH8Q@mail.gmail.com>
References: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
	<CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
	<CAEaD8JPebA6dVe1AbRmzc=3ciPoZN+TGxf=H56M-nnLqx4NH8w@mail.gmail.com>
	<CAJCQCtTP-4=Qy1QSjW7Fo9pEEaLi5004HUShM8LExh9bHJVVYg@mail.gmail.com>
	<CAEaD8JOvG0=8UT0botAEYureHMOJQWgZVkgEYZnzDNN4ohVH8Q@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Tue, 8 Aug 2017 17:29:16 -0600
X-Google-Sender-Auth: RdqGksaxLDqWHrGUkbISlkgPG_8
Message-ID: <CAJCQCtSdFKOFd6QKF+z0A-sj2jktG4_QBd=xi5snF+KsKXOT8Q@mail.gmail.com>
Subject: Re: grub2-probe confused by double bind mount?
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Chris Murphy <lists@colorremedies.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Aug 2017 23:29:23 -0000

On Tue, Aug 8, 2017 at 2:04 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Did you mount /proc ? What is the contents of /proc/self/mountinfo ?

/proc is mounted. The way these ostree environments get assembled is
super messy, and I can't be sure I'm truly assembling it exactly as
the OS installer does, because the installer isn't logging the chroot
commands. However, doing my own chroot to get a cat
/proc/self/mountinfo from inside the chroot, I get a grub-probe fail
only with Btrfs not ext4.


This is mountinfo inside the chroot, with Btrfs installation.
https://pastebin.com/d2twu4qi

This is mountinfo inside the chroot, with ext4 installation.
https://pastebin.com/vqyJiNz4

This is interleaving the two mountinfo outputs, Btrfs (top line) and
ext4 (bottom line), deleting the duplicates where the two match.
https://pastebin.com/nYX71ckR

OK so there are a few discrepancies I'm seeing in this 3rd paste
showing comparisons:

1. Neither one has / in the fifth column, for mountpoint. And yet this
doesn't cause a grub-probe problem in the ext4 case. Lines 7 and 8.

2. Each Btrfs case has /root/ as a prefix for column 4, that's the
name of the subvolume the installation is put into, so it should be
OK. grub2-probe doesn't have a problem with this when it's a
conventional non-ostree installation.

3. The one thing that is kinda screwy is the mountinfo for btrfs mount
options, shows a bogus subvol= path. The kernel code shows the correct
subvolid= in each case, but the multiple bind mounts ostree is doing
is causing the kernel code to *assume* those are subvolumes when in
fact they are not. There is only one legit subvolume on this
installation and that's a subvolume named "root". So all the other
subvol= paths are not really subvolumes. I hope that makes sense...

If grub-probe does not parse for subvol= then that's not likely the
problem here.



-- 
Chris Murphy

