Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dAGHk-0003DJ-BT
	for mharc-grub-devel@gnu.org; Mon, 15 May 2017 09:43:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46486)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1dAGHi-0003D6-5k
	for grub-devel@gnu.org; Mon, 15 May 2017 09:43:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1dAGHe-0001u9-0j
	for grub-devel@gnu.org; Mon, 15 May 2017 09:43:38 -0400
Received: from foss.arm.com ([217.140.101.70]:60440)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1dAGHd-0001tO-Qv
	for grub-devel@gnu.org; Mon, 15 May 2017 09:43:33 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CAF592B;
	Mon, 15 May 2017 06:43:31 -0700 (PDT)
Received: from [10.1.206.53] (e108454-lin.cambridge.arm.com [10.1.206.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F35633F575;
	Mon, 15 May 2017 06:43:29 -0700 (PDT)
Subject: Re: [PATCH v8 0/3] arm64, xen: add xen_boot support into grub-mkconfig
To: Daniel Kiper <dkiper@net-space.pl>, fu.wei@linaro.org
References: <20170514074347.18787-1-fu.wei@linaro.org>
	<20170515133834.GA26883@router-fw-old.local.net-space.pl>
Cc: grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com,
	linaro-uefi@lists.linaro.org, ian.campbell@docker.com,
	xen-devel@lists.xensource.com, jcm@redhat.com, leif.lindholm@linaro.org,
	sstabellini@kernel.org
From: Julien Grall <julien.grall@arm.com>
Message-ID: <5dc7212b-a1e6-b10d-8691-e97d31a113fe@arm.com>
Date: Mon, 15 May 2017 14:43:28 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <20170515133834.GA26883@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Mon, 15 May 2017 13:43:39 -0000

Hi Daniel,

On 15/05/17 14:38, Daniel Kiper wrote:
> On Sun, May 14, 2017 at 03:43:44PM +0800, fu.wei@linaro.org wrote:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patchset add xen_boot support into grub-mkconfig for
>> generating xen boot entrances automatically
>>
>> Also update the docs/grub.texi for new xen_boot commands.
>
> LGTM, if there are no objections I will commit it at the end
> of this week or the beginning of next one.

Thank you!

Can you also please commit patch [1] which has been sitting on the grub 
ML for more than a year? This is preventing to boot Xen ARM with GRUB.

Cheers,

[1] https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html

-- 
Julien Grall

