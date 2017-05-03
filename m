Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d5ziG-0000yN-1T
	for mharc-grub-devel@gnu.org; Wed, 03 May 2017 15:13:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=289059c77=Andrew.Cooper3@citrix.com>)
	id 1d5ziD-0000yH-V1
	for grub-devel@gnu.org; Wed, 03 May 2017 15:13:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=289059c77=Andrew.Cooper3@citrix.com>)
	id 1d5ziA-0006zI-QH
	for grub-devel@gnu.org; Wed, 03 May 2017 15:13:21 -0400
Received: from smtp.ctxuk.citrix.com ([185.25.65.24]:34241
	helo=SMTP.EU.CITRIX.COM)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=289059c77=Andrew.Cooper3@citrix.com>)
	id 1d5ziA-0006vh-Gs
	for grub-devel@gnu.org; Wed, 03 May 2017 15:13:18 -0400
X-IronPort-AV: E=Sophos;i="5.38,284,1491264000"; d="scan'208";a="45377236"
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: <fu.wei@linaro.org>, <dkiper@net-space.pl>, <grub-devel@gnu.org>,
	<arvidjaar@gmail.com>, <phcoder@gmail.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
CC: <xen-devel@lists.xensource.com>, <jcm@redhat.com>,
	<leif.lindholm@linaro.org>, <julien.grall@arm.com>,
	<sstabellini@kernel.org>, <linaro-uefi@lists.linaro.org>
From: Andrew Cooper <andrew.cooper3@citrix.com>
Message-ID: <680df766-68fa-4506-837b-48906594a6c2@citrix.com>
Date: Wed, 3 May 2017 20:13:14 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <20170502070627.11389-3-fu.wei@linaro.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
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
X-List-Received-Date: Wed, 03 May 2017 19:13:22 -0000

On 02/05/17 08:06, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patch adds the support of xen_boot command for aarch64:
>     xen_hypervisor
>     xen_module
> These two commands are only for aarch64, since it has its own protocol and
> commands to boot xen hypervisor and Dom0, but not multiboot.
>
> For other architectures, they are still using multiboot and module
> commands.
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>

Sorry if I am jumping in late and asking awkward questions, but what is
special about Xen/aarch64 here?  Why is it using a non-standard entry
mechanism?

~Andrew

