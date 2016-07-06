Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bKrD6-0001Kk-NZ
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2016 14:06:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bKrD5-0001Ip-Ak
	for grub-devel@gnu.org; Wed, 06 Jul 2016 14:06:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bKrD0-0000L8-6r
	for grub-devel@gnu.org; Wed, 06 Jul 2016 14:06:06 -0400
Received: from foss.arm.com ([217.140.101.70]:58465)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bKrD0-0000Ks-0s
	for grub-devel@gnu.org; Wed, 06 Jul 2016 14:06:02 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54ADA28;
	Wed,  6 Jul 2016 11:06:59 -0700 (PDT)
Received: from [10.1.215.28] (e108454-lin.cambridge.arm.com [10.1.215.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6D7D93F213;
	Wed,  6 Jul 2016 11:05:58 -0700 (PDT)
Subject: Re: [Xen-devel] [PATCH v4 0/4] arm64, xen: add xen_boot support into
	grup-mkconfig
To: Fu Wei <fu.wei@linaro.org>
References: <1462889006-23671-1-git-send-email-fu.wei@linaro.org>
	<577B9078.5060504@arm.com>
	<CADyBb7siapLHoW8v46s1Gv5N=s6b=-41o9ppQLMz7Yd-moRCGA@mail.gmail.com>
Cc: grub-devel@gnu.org, arvidjaar@gmail.com,
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Stefano Stabellini <sstabellini@kernel.org>, Jon Masters <jcm@redhat.com>, 
	julien.grall@linaro.org, Leif Lindholm <leif.lindholm@linaro.org>,
	linaro-uefi@lists.linaro.org, Steve Capper <Steve.Capper@arm.com>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <577D4885.3010408@arm.com>
Date: Wed, 6 Jul 2016 19:05:57 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.8.0
MIME-Version: 1.0
In-Reply-To: <CADyBb7siapLHoW8v46s1Gv5N=s6b=-41o9ppQLMz7Yd-moRCGA@mail.gmail.com>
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
X-List-Received-Date: Wed, 06 Jul 2016 18:06:08 -0000

Hi Fu Wei,

On 06/07/16 18:58, Fu Wei wrote:
> On 5 July 2016 at 18:48, Julien Grall <julien.grall@arm.com> wrote:
>> Hi Fu Wei,
>>
>> What is the status of this series? IIRC the comments on this version were
>> minor.
>
> Sorry, I missed the suggestion of docs, I have rebased them to latest
> upstream grub and posted v5 just now.

Thank you for the new series :). I will give a look tomorrow.

Cheers,

--
Julien Grall

