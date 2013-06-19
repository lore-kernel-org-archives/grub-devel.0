Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UpBvT-0006Mf-MZ
	for mharc-grub-devel@gnu.org; Wed, 19 Jun 2013 02:31:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47618)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UpBvQ-0006M6-IY
	for grub-devel@gnu.org; Wed, 19 Jun 2013 02:31:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UpBvP-0002oR-LQ
	for grub-devel@gnu.org; Wed, 19 Jun 2013 02:31:24 -0400
Received: from mail-lb0-f170.google.com ([209.85.217.170]:43233)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UpBvP-0002oE-ED
	for grub-devel@gnu.org; Wed, 19 Jun 2013 02:31:23 -0400
Received: by mail-lb0-f170.google.com with SMTP id t13so4363651lbd.29
	for <grub-devel@gnu.org>; Tue, 18 Jun 2013 23:31:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ct9WDw8LpOTLNrUJ1vnd09jFaYeN5v9iLX1QaoOnxVU=;
	b=xDVOpFb91u4lxSypI0BzrCw7vxBHG6ufQakGtkVnPEA+JeFCRcWVB1GuK4O6fFjgqT
	0Js0H/jbIBUD9hBHCGC61sg77oiPvtmQqD+iNChLg+JcwWl9gwUEBQCzzbValkQ6XTKJ
	UQguyZHU59YSeMJRFtCYFv/zmhZ6uDFAl+9qU9GDpgXSlDWHsKA8KEYQLLm5ZvL8W6xf
	Cnya2BAccDxjmxM4e36t0KlqjN77ib2fwDimxoc7BwdFSCDTiV0AwrMKkqn26PAsm3lZ
	yU9ds859AwRE9mz2jDooavHKAE09Zt/3RTITnrIUC1qcrugBOOivN2VTbTtsdYYQZ6YW
	n6+Q==
MIME-Version: 1.0
X-Received: by 10.112.51.16 with SMTP id g16mr2639053lbo.0.1371623481721; Tue,
	18 Jun 2013 23:31:21 -0700 (PDT)
Received: by 10.112.89.166 with HTTP; Tue, 18 Jun 2013 23:31:21 -0700 (PDT)
In-Reply-To: <51C0AD80.9010606@ubuntu.com>
References: <20130603084818.74125432@opensuse.site>
	<51C0AD80.9010606@ubuntu.com>
Date: Wed, 19 Jun 2013 10:31:21 +0400
Message-ID: <CAA91j0WXzdmiajUUubAqiaynsNnS2wapZR+UJhu2VZ9KqTRP-w@mail.gmail.com>
Subject: Re: grubenv vs. diskfilter
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.170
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
X-List-Received-Date: Wed, 19 Jun 2013 06:31:26 -0000

On Tue, Jun 18, 2013 at 10:57 PM, Phillip Susi <psusi@ubuntu.com> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> On 6/3/2013 12:48 AM, Andrey Borzenkov wrote:
>> While grub itself can be installed on diskfilter devices (LVM,
>> Linux MD, ...), diskfilter devices are read-only. As grubenv is
>> automatically assumed to be in /boot/grub, this makes it impossible
>> to set variables from within grub. So grub cannot reset boot once
>> indicator, cannot save currently selected menu entry etc.
>
> I've been kicking around the thought that grub-pc should just put
> grubenv in the embed area attached to the core img, and grub-efi
> should put it in the ESP.

This still leaves the case when core.img cannot be embedded (and
adding extra space obviously increases chances of that) or delilberate
blocklist installs (openSUSE defaults to booting from partition). And
we still have PPC, SPARC and hopefully ARM to handle.

And we need some way for user space to auto-detect where environment
block is located ...

>                                         That would solve grubenv not working on
> btrfs too.
>

Does btrfs guarantee that bootloader area is always located on a
single physical device?

