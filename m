Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bfRVM-00062R-FE
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2016 08:54:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bfRVG-0005yO-VB
	for grub-devel@gnu.org; Thu, 01 Sep 2016 08:54:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bfRVC-0004e6-Ak
	for grub-devel@gnu.org; Thu, 01 Sep 2016 08:53:58 -0400
Received: from foss.arm.com ([217.140.101.70]:37442)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bfRVC-0004de-4D
	for grub-devel@gnu.org; Thu, 01 Sep 2016 08:53:54 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2EC00A5E;
	Thu,  1 Sep 2016 05:47:08 -0700 (PDT)
Received: from [10.1.218.32] (e108454-lin.cambridge.arm.com [10.1.218.32])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE06D3F212;
	Thu,  1 Sep 2016 05:47:06 -0700 (PDT)
Subject: Re: [PATCH v6 0/4] arm64, xen: add xen_boot support into grup-mkconfig
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
References: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
Cc: fu.wei@linaro.org, linaro-uefi@lists.linaro.org,
	xen-devel@lists.xensource.com, jcm@redhat.com, leif.lindholm@linaro.org,
	sstabellini@kernel.org
From: Julien Grall <julien.grall@arm.com>
Message-ID: <5ecbd508-55b6-affe-73d9-8624b5b46b59@arm.com>
Date: Thu, 1 Sep 2016 13:47:05 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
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
X-List-Received-Date: Thu, 01 Sep 2016 12:54:02 -0000

Hi Daniel,

I have heard you became co-maintainer of GRUB. Congratulations for that :).

We have a couple series (this series and [1]) to allow grub booting Xen 
on ARM that have been waiting on the GRUB ML for a while to be pushed.

Those patches have been tested and already integrated in some 
distributions. It would be nice to get them in GRUB upstream.

Would it be possible for you to take a look?

Regards,

[1] https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html

On 26/07/16 10:13, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patchset add xen_boot support into grup-mkconfig for
> generating xen boot entrances automatically
>
> Also update the docs/grub.texi for new xen_boot commands.
>
> This patchset has been tested on Foudation model with a bug fix:
> http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
>
> ChangeLog:
> v6: http://lists.gnu.org/archive/html/grub-devel/2016-07/
>     Fix Coding style of util/grub.d/20_linux_xen.in, use soft tab.
>
> v5: http://lists.gnu.org/archive/html/grub-devel/2016-07/msg00008.html
>     Update the introduction of xen_module commands in docs/grub.texi,
>     according to the suggestion from Julien Grall
>
> v4: http://lists.gnu.org/archive/html/grub-devel/2016-05/
>     according to the XSM loading mechanism of Xen(upstreamed),
>     update the introduction of xen_module commands in docs/grub.texi
>
> v3: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00314.html
>     reorder the patches
>     update the introduction of xen_module commands in docs/grub.texi
>
> v2: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00282.html
>     add "--nounzip" option support in xen_module
>     use "feature_xen_boot" instead of "grub_xen_boot"
>     update the introduction of xen boot commands in docs/grub.texi
>
> v1 :first upstream patchset:
>     http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00264.html
>
> Fu Wei (4):
>   i386,xen: Add xen_hypervisor and xen_module aliases for i386
>   arm64: add "--nounzip" option support in xen_module command
>   * util/grub.d/20_linux_xen.in: Add xen_boot command support
>   arm64: update the introduction of xen boot commands in docs/grub.texi
>
>  docs/grub.texi                    | 32 +++++++++-----------------------
>  grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
>  grub-core/loader/i386/xen.c       |  7 +++++++
>  grub-core/normal/main.c           |  2 +-
>  util/grub.d/20_linux_xen.in       | 13 ++++++++++---
>  5 files changed, 44 insertions(+), 27 deletions(-)
>

-- 
Julien Grall

