Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c1xp8-0004qj-C8
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2016 11:51:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1c1xp4-0004nl-U4
	for grub-devel@gnu.org; Wed, 02 Nov 2016 11:51:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1c1xp1-0007MU-TI
	for grub-devel@gnu.org; Wed, 02 Nov 2016 11:51:31 -0400
Received: from foss.arm.com ([217.140.101.70]:53996)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1c1xp1-0007MG-NK
	for grub-devel@gnu.org; Wed, 02 Nov 2016 11:51:27 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1301729;
	Wed,  2 Nov 2016 08:51:26 -0700 (PDT)
Received: from [10.1.218.32] (e108454-lin.cambridge.arm.com [10.1.218.32])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7F7EC3F41F;
	Wed,  2 Nov 2016 08:51:24 -0700 (PDT)
Subject: Re: [Xen-devel] GRUB ARM Xen patches
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	linaro-uefi@lists.linaro.org, xen-devel@lists.xensource.com
References: <20161102123349.GA21819@router-fw-old.local.net-space.pl>
Cc: arvidjaar@gmail.com, jcm@redhat.com, julien.grall@linaro.org,
	leif.lindholm@linaro.org, phcoder@gmail.com, fu.wei@linaro.org
From: Julien Grall <julien.grall@arm.com>
Message-ID: <685febd3-8db7-b68d-7518-4c00cd90079f@arm.com>
Date: Wed, 2 Nov 2016 15:51:22 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20161102123349.GA21819@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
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
X-List-Received-Date: Wed, 02 Nov 2016 15:51:32 -0000



On 02/11/16 12:33, Daniel Kiper wrote:
> Hi,

Hi Daniel,


> Julien asked me to apply some GRUB ARM Xen patches. On the basis of
> his requested I identified following patch(es):
>   - [PATCH] arm64: xen_boot: Fix xen boot using Grub on AARCH64
>     https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
>   - [PATCH v6 0/4] arm64,xen: add xen_boot support into grup-mkconfig
>     http://lists.gnu.org/archive/html/grub-devel/2016-07/msg00034.html
>
> Is this list complete or am I missing something?

The list is complete.

>
> I have some concerns and I wish to be sure that I comment relevant
> patch(es) and do not miss other required GRUB ARM Xen pieces.

Cheers,

-- 
Julien Grall

