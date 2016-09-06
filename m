Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bhE35-0001Zw-9V
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2016 06:56:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bhE33-0001YI-2G
	for grub-devel@gnu.org; Tue, 06 Sep 2016 06:56:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bhE2y-0000RO-UZ
	for grub-devel@gnu.org; Tue, 06 Sep 2016 06:56:12 -0400
Received: from foss.arm.com ([217.140.101.70]:54102)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1bhE2y-0000R0-OF
	for grub-devel@gnu.org; Tue, 06 Sep 2016 06:56:08 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 33BC4BD7;
	Tue,  6 Sep 2016 03:56:06 -0700 (PDT)
Received: from [10.1.218.32] (e108454-lin.cambridge.arm.com [10.1.218.32])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DA2C43F251;
	Tue,  6 Sep 2016 03:56:04 -0700 (PDT)
Subject: Re: [Xen-devel] [PATCH v6 0/4] arm64, xen: add xen_boot support into
	grup-mkconfig
To: Daniel Kiper <daniel.kiper@oracle.com>
References: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
	<5ecbd508-55b6-affe-73d9-8624b5b46b59@arm.com>
	<20160901215103.GI20645@olila.local.net-space.pl>
Cc: grub-devel@gnu.org, xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org,
	linaro-uefi@lists.linaro.org, fu.wei@linaro.org
From: Julien Grall <julien.grall@arm.com>
Message-ID: <d15e25de-1fa7-9f57-a07f-c29b2f2afdc5@arm.com>
Date: Tue, 6 Sep 2016 11:56:03 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20160901215103.GI20645@olila.local.net-space.pl>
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
X-List-Received-Date: Tue, 06 Sep 2016 10:56:14 -0000



On 01/09/16 22:51, Daniel Kiper wrote:
> Hey Julien,

Hi Daniel,

> On Thu, Sep 01, 2016 at 01:47:05PM +0100, Julien Grall wrote:
>> We have a couple series (this series and [1]) to allow grub booting
>> Xen on ARM that have been waiting on the GRUB ML for a while to be
>> pushed.
>>
>> Those patches have been tested and already integrated in some
>> distributions. It would be nice to get them in GRUB upstream.
>
> As I can see at least some of them listed here:
> https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqkgBx57HM/
>
> So, this is good sign. Currently, we are agreeing what should be
> taken into 2.02 train. We are considering just most important things
> and fixes. Hence, I am not able to promise that we include in 2.02
> all ARM patches mentioned by you if they are not on the above list
> right now. However, if it does not happen I will put them on the
> list for release after 2.02 (assuming that they are OK).

So it looks like that this series is in the list. However, the patch [1] 
is missing. It is a requirement for this series, without it Xen will 
crash when booting with GRUB.

>
>> Would it be possible for you to take a look?
>
> Sure thing. However, I am working on some stuff for Xen 4.8 and as
> you may know deadline is quite close. So, I will take care of
> GRUB2 things in the second half of September. Stay tuned...

It is fine by me.

Thank you,

[1] https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html

-- 
Julien Grall

