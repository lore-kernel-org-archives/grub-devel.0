Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRxcj-0008Lx-M0
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 07:07:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52616)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iRxcg-0008LK-Rg
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:07:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iRxcf-00011M-8Y
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:07:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52624)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iRxce-0000yI-TX
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:07:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50736 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1844240AbfKEMHm (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Nov 2019 13:07:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Nov 2019 13:07:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] set linux file descriptor to O_CLOEXEC as default
Message-ID: <20191105120740.nzucxjfxuq5qkjur@tomti.i.net-space.pl>
References: <20191105091915.29462-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191105091915.29462-1-mchang@suse.com>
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
X-List-Received-Date: Tue, 05 Nov 2019 12:07:48 -0000

On Tue, Nov 05, 2019 at 09:19:26AM +0000, Michael Chang wrote:
> We are often bothered by this sort of lvm warning while running grub-install or
> grub-install every now and then.
>
> File descriptor 4 (/dev/vda1) leaked on vgs invocation. Parent PID 1991: /usr/sbin/grub2-install
>
> The requirement related to the warning is dictated in the lvm man page.
>
> "On invocation, lvm requires that only the standard file descriptors stdin,
> stdout and stderr are available.  If others are found, they get closed and
> messages are issued warning about the leak.  This warning can be suppressed by
> setting the environment variable LVM_SUPPRESS_FD_WARNINGS."
>
> While it coulde be disabled through settings, most linux distributions seem to
> enable it by default and the justification provided by the developer looks to
> be valid to me.
>
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=466138#15
>
> Rather than trying to close and reopen the file descriptor to the same file
> multiple times, which is rather cumbersome, for the sake of no vgs invocation
> could happen in between. This patch enables the close-on-exec flag (O_CLOEXEC)
> for new file descriptor returned by the open() system call, making it closed
> thus not inherited by the child process forked and executed by the exec()
> family of functions.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

