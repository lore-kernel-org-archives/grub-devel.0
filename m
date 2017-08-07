Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1debyL-00079v-OF
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 02:57:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1debyJ-00079l-EX
	for grub-devel@gnu.org; Mon, 07 Aug 2017 02:57:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1debyG-0005n2-CC
	for grub-devel@gnu.org; Mon, 07 Aug 2017 02:57:03 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:37876)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1debyG-0005mV-52
	for grub-devel@gnu.org; Mon, 07 Aug 2017 02:57:00 -0400
Received: by mail-wm0-x232.google.com with SMTP id t201so60468323wmt.0
	for <grub-devel@gnu.org>; Sun, 06 Aug 2017 23:56:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=xOdkKcZZ4XkQtA6u8vsUPKSgpRd0x1NLgwTKciFaGhA=;
	b=iJ4jultLvMSbMiokT9o1G7FFd2VN/Yx33Qykq1amks5NZgPPx+KM6SAUtfpHFbzH8S
	y/0L0npeT639buIcPFAJVjxluEKzsFAl2m/SNTuiqj8N1nhNueRuWYagOx6Jjt/dmDe/
	M+K17hy8rJdUkE7qCkYu6eggwSRP7X869geTvfdWHDwUmvpWRlUOuCixCHuwjIfWG+Pm
	3guump8Zm9EP8mV9wzbXwlETGlJGFaCViH5cZ6M3i9amE/5eIX0UsPZT/vMhkI3vAz8r
	GjqC6Yom4/R9kgRf7vy1VR/l91yIMYBZeIdekrroTohfUybj/jV/6SMkli3OeA0louxe
	Qoqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=xOdkKcZZ4XkQtA6u8vsUPKSgpRd0x1NLgwTKciFaGhA=;
	b=Wp3SmauaA4hyhE0qrNO8cOEDXdKtlxTiQmcJqS0Q2OszILg7Bna9AiMU7kcJfMaxYp
	GbCBZBI0+NfF/zJ23UVrQsDdxDyCbUuyqJrZj7V6mLzHETBMFn/bWnEh+nvW6Uoc6jaw
	kzc1pMtHttQgGz97KHZXhWaBlzNGE0zc8I9g52mmTUzjKpWKkOAa5RrILUBBCWBwMwYb
	uFjb6ZsfuTf+VgOhbPBwqZYajVThsHYO/DoWTyNdvX+mqdkKtMtc23mUNP5GpHux/4+z
	zX/uDKbw1wRSR6gPNaqItsDKSsOZpWAd/eL10qPm9S3fNV2y0UUSBVL7qTcalrbe9ymK
	G4NA==
X-Gm-Message-State: AHYfb5hU9Dti9ZzRy8UYGR27qPpG4sF5yrt+UT/4x8xbMBgmDH9GwRRu
	x+Qs2bj5VkIasWgPN73AmO08N5s6/1r9U4UrdA==
X-Received: by 10.80.176.198 with SMTP id j64mr2961893edd.37.1502089017211;
	Sun, 06 Aug 2017 23:56:57 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 10.80.168.196 with HTTP; Sun, 6 Aug 2017 23:56:56 -0700 (PDT)
X-Originating-IP: [69.7.113.30]
In-Reply-To: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
References: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 7 Aug 2017 00:56:56 -0600
X-Google-Sender-Auth: RZbBE3qhj5YFr57bdS0CNumaKhM
Message-ID: <CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
Subject: Re: grub2-probe confused by double bind mount?
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Mon, 07 Aug 2017 06:57:04 -0000

It's not the double bind mount. I've removed it by eliminating the -o
subvol option and adjusted paths accordingly during assembly. But
grub2-probe still fails inside the chroot, even though it works on the
path I'm chrooting.

mount assembly
https://pastebin.com/LMSPeeiP

strace grub2-probe inside chroot (fails)
https://pastebin.com/S1mA8RTh

strace grub2-probe outside chroot (succeeds)
https://pastebin.com/VkfZnsKu


In the outside chroot (working) case, line 233 it figures out it's
Btrfs with Btrfs specific ioctls. Where the failing case never does
even after digging around in /dev/ which it does find and yet
complaint that it's not mounted. So the error message itself seems
bogus and only a symptom of confusion and not what or why the actual
problem is happening.

The non-working case looks like it starts failing after line 213,
openat /proc/self/mountinfo as if whatever it finds there is not at
all helpful.

inside
< 693 225 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs
rw,seclabel,size=3999060k,nr_inodes=999765,mode=755

outside
> 21 71 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs rw,seclabel,size=3999060k,nr_inodes=999765,mode=755


Chris Murphy

