Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1Aq6-0000A6-LF
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 09:10:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46379)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f168q-0004aP-O0
	for grub-devel@gnu.org; Wed, 28 Mar 2018 04:09:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f168m-0006aI-7b
	for grub-devel@gnu.org; Wed, 28 Mar 2018 04:09:08 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:21974
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f168l-0006WG-S8
	for grub-devel@gnu.org; Wed, 28 Mar 2018 04:09:04 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="38286185"
Received: from bogon (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 28 Mar 2018 16:08:57 +0800
Received: from G08CNEXCHPEKD02.g08.fujitsu.local (unknown [10.167.33.83])
	by cn.fujitsu.com (Postfix) with ESMTP id 410C54D0EFCD
	for <grub-devel@gnu.org>; Wed, 28 Mar 2018 16:08:54 +0800 (CST)
Received: from [10.167.226.60] (10.167.226.60) by
	G08CNEXCHPEKD02.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.361.1; Wed, 28 Mar 2018 16:08:52 +0800
To: <grub-devel@gnu.org>
From: Cao jin <caoj.fnst@cn.fujitsu.com>
Subject: stale comment in diskboot.S ?
Message-ID: <6c344dd6-426b-84f7-0e97-da6cc81d6d9c@cn.fujitsu.com>
Date: Wed, 28 Mar 2018 16:09:00 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: 410C54D0EFCD.A6467
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 183.91.158.132
X-Mailman-Approved-At: Wed, 28 Mar 2018 09:10:05 -0400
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
X-List-Received-Date: Wed, 28 Mar 2018 08:09:09 -0000

Hi,

I was reading the code, and I want to confirm is following comment is stale?

	/*
	 * _start is loaded at 0x2000 and is jumped to with
	 * CS:IP 0:0x2000 in kernel.
	 */

As I understand, it is loaded at 0x8000 and is jumped to with 0:0x8000.
-- 
Sincerely,
Cao jin



