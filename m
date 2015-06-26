Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z8Osv-000469-0v
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2015 04:21:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oss-000462-K4
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:21:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oso-0001ci-KB
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:21:14 -0400
Received: from mail-ig0-f169.google.com ([209.85.213.169]:38216)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oso-0001cP-Ed
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:21:10 -0400
Received: by igin14 with SMTP id n14so8714353igi.1
	for <grub-devel@gnu.org>; Fri, 26 Jun 2015 01:21:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=hxnVfpP4Bob5XpJ5xH5dxC+ZM2LuqL3a51Y405tTcw4=;
	b=QislNSUgCJuDWv6URqFemGFOIqV0ppxBp4LZvN5OwIR2dCIOelC92tUccdjWwDftG9
	rMrgFVTBzsMSCVSsslM9dhhMXZbucAiNjr6EhSQRBCTX9uBUHucYbVWYK3GhVEj1JvY9
	tznbeI9TWIeeUS3el5F5uieCKJmQWEikY73ScvEX5+mV+iPl+IfsUwOOErQirVB2dQkd
	2deqkq87vse2WRoNa0xWLfqPDgQDfwbl9r/0rWUP1oLNNLPLre+45wtj+Q+FqwUFNVI5
	URtZiJ5ncjfdMtSjX0ou8K+vcZ1Y5r4T6RpPLckmT2qxc23paFSHyLx8fXDwNGB66soi
	2ZQA==
X-Gm-Message-State: ALoCoQl/uDerxqMX+D2bp0kWg7CG0/XVsqkyY5KELT+blu9yRqkN6gV1UYRSZI1xE4mUjlII8JsY
MIME-Version: 1.0
X-Received: by 10.42.110.75 with SMTP id o11mr2005828icp.14.1435306869473;
	Fri, 26 Jun 2015 01:21:09 -0700 (PDT)
Received: by 10.36.130.194 with HTTP; Fri, 26 Jun 2015 01:21:09 -0700 (PDT)
In-Reply-To: <20150626000953.M20169@lampinc.com>
References: <20150626000953.M20169@lampinc.com>
Date: Fri, 26 Jun 2015 15:21:09 +0700
Message-ID: <CAG1y0sf_9j2muYB-b5+TQdN468junEjNyUsx2h8JGk3YNghHBw@mail.gmail.com>
Subject: Re: grub rescue read or write sector outside of partition
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.169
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
X-List-Received-Date: Fri, 26 Jun 2015 08:21:15 -0000

On Fri, Jun 26, 2015 at 7:33 AM, Dale Carstensen <dlc@lampinc.com> wrote:
> Somewhere I found that grub rescue has only a few commands, none
> of them "help" or a list of commands, and no TAB-expansions.
> Well, they seem to be ls, set, unset and insmod.  Supposedly,
> running insmod normal, then normal, will get back to the
> fuller set of commands with help, but that's where it gets
> the "outside of partition" error, it seems.

You could include the modules you want in grub image so you can get
tab expansion even when you got dropped to grub rescue prompt. Or
include whole bunch of modules so you can boot even without the module
directory. Some modules will be automatically included as dependency
of another module, so for example if you include "ls" then "normal"
will automatically be included

This is what I use:

grub-install --modules="all_video help cat echo ls search test
part_gpt part_msdos loopback fat ntfscomp ext2 btrfs xfs zfsinfo
iso9660 configfile linux chain boot" /dev/sda

-- 
Fajar

