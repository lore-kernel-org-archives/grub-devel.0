Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iP8AE-00026L-KS
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2019 12:46:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42953)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iP8A5-00024p-D0
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:46:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iP8A3-0006qC-Ba
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:46:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39366)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iP8A2-0006nX-Vg
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:46:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41352 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1909284AbfJ1QqQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 28 Oct 2019 17:46:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 28 Oct 2019 17:46:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Max Tottenham via Grub-devel <grub-devel@gnu.org>
Cc: Max Tottenham <mtottenh@akamai.com>
Subject: Re: Transfering Data from GRUB to userspace?
Message-ID: <20191028164613.tfklmvw3k7wxf46l@tomti.i.net-space.pl>
References: <20191028105820.GC11778@akamai.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191028105820.GC11778@akamai.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Oct 2019 16:46:35 -0000

Hi Max,

On Mon, Oct 28, 2019 at 10:58:21AM +0000, Max Tottenham via Grub-devel wrote:
> Hi Folks
>
> I've often found myself in a position where I've needed to perform some
> debugging of remote hardware that does not have a network accessible KVM
> attached. To that end, being able to remotely log into a machine and
> have some method of accessing GRUB2 boot time debug messages from
> userspace (in my case linux), would be rather useful. It also dawned on
> me that this capability might be the sort of thing that folks upstream
> might be keen on.
>
> I have done a little thinking and have thought of two possible
> approaches:
>
> 1. Perform some hacking of the grub environment block (load/save env)
> handling to be able to write log data to either the same file in /boot,
> or perhaps a separate distinct debug log file.

This can be difficult and unreliable.

> 2. Export the debug log to a running kernel as another initrd image. In
> other words, have GRUB2 buffer a bunch of log messages and then append
> that log data as a separate initrd archive. Some early userspace program
> would then be able to copy that archive to the real filesystem, or
> stick it into the kernel log buffer. The logfile in the
> initrd that GRUB generates could have either a configurable name based
> on some setting in grub.cfg, or some well known default name (like
> /grub2-debug.log)
>
> I initially started with 1, but I dislike the approach of having GRUB2
> write to the filesystem, it's also a little cumbersome to setup,
>
> Approach 2 seems like it would work (at least for linux, I've no
> experience with the BSDs but presumably any OS that can load multiple
> initrd's would be able to use this approach too), and has the advantage
> that it doesn't have to touch any data on disk.

Yeah, I think you are right. Additionally, please take a look at [1] and
especially at [2]. The series is about to commit and setup_indirect part
can be very useful for you. And I would like to see similar feature in the
Multiboot2 protocol [3].

Additionally, I think you can take a look at ACPI ERST and UEFI variables.
Both can be interesting for you and are used in Linux kernel by something
called pstore (in general "grep -Ir pstore Documentation" will show you
some interesting things, e.g. ramoops). Though this stuff is limited in size.

Daniel

[1] https://lkml.org/lkml/2019/10/24/378
[2] https://lkml.org/lkml/2019/10/24/387
[3] https://www.gnu.org/software/grub/manual/multiboot2/

