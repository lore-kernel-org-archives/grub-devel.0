Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vku2H-0000Fg-Qy
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 06:09:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43664)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vku29-00006M-OA
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:09:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vku22-0004sP-Ae
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:08:52 -0500
Received: from mail-qa0-x233.google.com ([2607:f8b0:400d:c00::233]:48678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vku22-0004qf-5D
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:08:46 -0500
Received: by mail-qa0-f51.google.com with SMTP id o15so7224030qap.17
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 03:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=M3xU9tMiRJKwaxTGzQSGGyeIJE8HYHQsNr0wKN2FPvI=;
	b=MahJncxbzN3TPxzRjmYrffmBC7MTbAXCjXjyV0PFJUW7OCpZ8DZMKwuVzHUmp5NaGa
	6A6BoFmv3Pj7136pkg/l84R0J6tYw+SZdGuI24VumtbvBcdhVtOjdyZ5KipbBqOg2Xj0
	Azdt4WX66gnuwfOQr7hw/nKjpAJJxYAKt+/90=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=M3xU9tMiRJKwaxTGzQSGGyeIJE8HYHQsNr0wKN2FPvI=;
	b=VKFxtxC966kNf1SjLSurwCmJmOwVvrhhUuODeqYDT+beeXgbc7XYijMSDyVaaaZfoR
	AVreMzIOlB5BcDLYm7849AUHjLeVNBHZ6AyDk4xxrq+tdyu9ztFFVFWwl6pEdap/8zaP
	uCcNcuyMfJaw1ImXeOKw/s/8nlIHXUzEcnrpgCS9xsz4Np33qSBws7DmwExLIuFToECj
	KIMovqLeQxykTq3lw/7dLMpVm0wl1PYSU0qYugLwTm8PvGivvq/Pe3b3wn/c1mr5AGuv
	XidB2T5qQKpzpxlvY91zNr/uWLTanodeFcaJBoyJtfpbWgCNE2jeiSXZGrKVg1LTlqnW
	7Yvg==
X-Gm-Message-State: ALoCoQlQKXMHpn61S/JwJtYwLtb3+f1d859L/Rn55pPdFFAE+YSiOO5G+Z37qv7uyQk3H9pYTeqW
MIME-Version: 1.0
X-Received: by 10.229.172.133 with SMTP id l5mr44356126qcz.18.1385377725424;
	Mon, 25 Nov 2013 03:08:45 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 03:08:45 -0800 (PST)
X-Originating-IP: [83.66.213.156]
In-Reply-To: <20131124190855.1ffc1147@opensuse.site>
References: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
	<20131124190855.1ffc1147@opensuse.site>
Date: Mon, 25 Nov 2013 13:08:45 +0200
X-Google-Sender-Auth: 7jr-hHF57xYijruWVbhOdZDgWn4
Message-ID: <CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::233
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
X-List-Received-Date: Mon, 25 Nov 2013 11:09:00 -0000

Hello.
I have built and installed Grub from trunk (lbeit without docs and
efiemu, which I don't need). I have also installed the boot code and
have booted from grub. Here are my results:
* grub-probe correctly identifies partitions as ZFS.
* grub-mkconfig correctly generates a config file and has the correct
path, insmod code for zfs-booting.
* grub-mkconfig does not detect an ubuntu linux (btrfs) install on separate HDD.
* At boot time, grub menu comes up, and starts to boot normally into
the ZFS pool. However boot stops at mounting root because "no such
file system", and BTX (the FreeBSD loader) is very unresponsive. This
is probably because I have newcons installed as patch in
FreeBSD-current (11).
* Modified grub.cfg to include menu item having "kfreebsd
//@/boot/loader" for chain-loading into BTX. Chain-load method
successfully boots into zfs-based root and mounts all FS. Difference
between direct-boot and chainload seems to be access to zpool.cache,
which is actually different and maybe even a little buggy at this date
in 11 (I had some problems with automatically bringing up non-root
zpools and had to make some modifications in order to get it working)

Advise if any other info is required.
Thanks and Regards.

