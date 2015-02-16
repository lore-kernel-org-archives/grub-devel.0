Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNGVQ-0002nu-Le
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2015 02:54:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNGVP-0002no-5D
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:54:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNGVO-0006i1-7q
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:54:11 -0500
Received: from mail-qc0-x233.google.com ([2607:f8b0:400d:c01::233]:41481)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YNGVO-0006hx-48
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:54:10 -0500
Received: by mail-qc0-f179.google.com with SMTP id r5so23022264qcx.10
	for <grub-devel@gnu.org>; Sun, 15 Feb 2015 23:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=QTXWvTOwWIZ4/2heCGsBjaAc78qcmSpEJs+6+bO540A=;
	b=QlA/8vKQG0XwJi4MbS56XKeWQJdtsxt1AibMbPhMWu7uNreP1pnLumMo9HlzWPHWKv
	1j8uRZ7yKSmiXgxQPKK6vT7Qagcyw59DKaZieFktilHSps0yNLISU5HPN2++BDUe3iFl
	HJmKzruj45kuKjYbdKzQfV2pYUKQKEVu1qf2EJLTyr0x93ykkGj/A51YpjC8MTnNrZAB
	P/nJIGjAdLI26cFyhyfFrGcRGLk5CiFir8SscccjvX5yNgX4TAE2BNmEdcmZnwJTTElf
	B0NDaWyKwjbFSw+VAUG7nRsXziSdvIcxo4OmLB2YuRKMSjj7ExYT0rXfYydNw9NMVXBu
	uZVw==
MIME-Version: 1.0
X-Received: by 10.140.233.147 with SMTP id e141mr441055qhc.74.1424073249502;
	Sun, 15 Feb 2015 23:54:09 -0800 (PST)
Received: by 10.140.142.207 with HTTP; Sun, 15 Feb 2015 23:54:09 -0800 (PST)
In-Reply-To: <20150216092513.3e39a4c5@rsbsd.rsb>
References: <20150215213713.5123e30a@rsbsd.rsb>
	<20150216062933.2e36fe63@opensuse.site>
	<20150216092513.3e39a4c5@rsbsd.rsb>
Date: Mon, 16 Feb 2015 10:54:09 +0300
Message-ID: <CAA91j0X0zo2LSMHAKB+8dn_5uVfoS0nsHeG=On1SY0D6++LXvg@mail.gmail.com>
Subject: Re: Live-ISO's over PXE+HTTP using loopback
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Beeblebrox <zaphod@berentweb.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::233
Cc: grub-devel <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Feb 2015 07:54:12 -0000

On Mon, Feb 16, 2015 at 10:25 AM, Beeblebrox <zaphod@berentweb.com> wrote:
> Hi Andrei, thanks for the answer.
>
>> You need to tell your kernel/initrd where to find ISO and it should be
>> able to fetch data from it via HTTP.
>
> I was advised on debian-live, "if ISO contains httpfs, you can boot by pointing the live initramfs to the iso location on your web server"; essentially the same thing you stated.
>
> That's done by params in the "linux" line then? Something like this?
>   loopback loop0 ($root)$path$isofile
>   linux (loop0)/casper/vmlinuz.efi boot=casper fromiso=$isofile httpfs=$loop0

grub2 device names are not known by linux, so at least the last kernel
parameter is obviously bogus.

>   initrd (loop0)/casper/initrd.lz  }
>
> This is not working though, so:
> * Should "fromiso=" be full path "($root)$path$isofile"?
> * For "httpfs=", can loop0 be used or should I revert to "($root)$path$isofile"?

See above. It should use whatever kernel/initrd understands and
neither $loop nor $root are understood by kernel. The fact is that
linux kernel cannot read from grub2 (loop) device so unless necessary
support is in initrd this simply cannot be done.

> * Any other suggestions in above syntax appreciated.
>
> Thanks and Regards.
>
> --
> FreeBSD_amd64_11-Current_RadeonKMS

