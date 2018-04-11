Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f66Fr-0004ZN-PH
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2018 23:17:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33364)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66Fp-0004YC-68
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:17:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66Fm-00078s-2D
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:17:01 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:3547
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66Fl-00072T-M4
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:16:57 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="38764949"
Received: from bogon (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 11 Apr 2018 11:16:46 +0800
Received: from G08CNEXCHPEKD02.g08.fujitsu.local (unknown [10.167.33.83])
	by cn.fujitsu.com (Postfix) with ESMTP id A99A1472400E;
	Wed, 11 Apr 2018 11:16:41 +0800 (CST)
Received: from [10.167.226.60] (10.167.226.60) by
	G08CNEXCHPEKD02.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.361.1; Wed, 11 Apr 2018 11:16:40 +0800
Subject: Re: stale comment in diskboot.S ?
To: Daniel Kiper <dkiper@net-space.pl>
CC: <grub-devel@gnu.org>
References: <6c344dd6-426b-84f7-0e97-da6cc81d6d9c@cn.fujitsu.com>
	<20180410202513.GA25917@router-fw-old.local.net-space.pl>
From: Cao jin <caoj.fnst@cn.fujitsu.com>
Message-ID: <620cb8a8-386e-77d7-5cb2-908802bfa2d1@cn.fujitsu.com>
Date: Wed, 11 Apr 2018 11:16:19 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180410202513.GA25917@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: A99A1472400E.A4BC9
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 183.91.158.132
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
X-List-Received-Date: Wed, 11 Apr 2018 03:17:02 -0000

Hi Daniel,

On 04/11/2018 04:25 AM, Daniel Kiper wrote:
> On Wed, Mar 28, 2018 at 04:09:00PM +0800, Cao jin wrote:
>> Hi,
>>
>> I was reading the code, and I want to confirm is following comment is stale?
>>
>> 	/*
>> 	 * _start is loaded at 0x2000 and is jumped to with
>> 	 * CS:IP 0:0x2000 in kernel.
>> 	 */
>>
>> As I understand, it is loaded at 0x8000 and is jumped to with 0:0x8000.
> 
> It looks that you are right. Could you fix that comment?
> I am happy to take a patch for it.
> 

Sure, patch is on the way.

-- 
Sincerely,
Cao jin



