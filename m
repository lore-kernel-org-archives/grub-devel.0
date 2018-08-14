Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fpTTn-0003YU-LB
	for mharc-grub-devel@gnu.org; Tue, 14 Aug 2018 03:10:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48169)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTTl-0003Y9-Mj
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:10:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTTg-0006Hz-LI
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:10:57 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:26293
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTTg-0006HW-5L
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:10:52 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="43442249"
Received: from unknown (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 14 Aug 2018 15:10:51 +0800
Received: from G08CNEXCHPEKD01.g08.fujitsu.local (unknown [10.167.33.80])
	by cn.fujitsu.com (Postfix) with ESMTP id 0C52F4B6AE0B
	for <grub-devel@gnu.org>; Tue, 14 Aug 2018 15:10:46 +0800 (CST)
Received: from [10.167.226.60] (10.167.226.60) by
	G08CNEXCHPEKD01.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.399.0; Tue, 14 Aug 2018 15:10:48 +0800
To: <grub-devel@gnu.org>
From: Cao jin <caoj.fnst@cn.fujitsu.com>
Subject: questions about relocator16.S
Message-ID: <72c25ae5-3294-8bb0-4716-9044ff4b46f8@cn.fujitsu.com>
Date: Tue, 14 Aug 2018 15:09:43 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: 0C52F4B6AE0B.ABCA7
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
X-List-Received-Date: Tue, 14 Aug 2018 07:10:58 -0000

Hi,

  I am learning these code, and now have 2 questions:

1. at the bottom of relocator_common.S, there is:

LOCAL(jump_vector):
	/* Jump location. Is filled by the code */
	.long	0
	.long	CODE_SEGMENT

Since it is offset & segment selector value, why is not ".word
CODE_SEGMENT", is there any subtle difference?

2. in relocator16.S, after "RELOAD_GDT", the other segment registers are
updated two times with DATA_SEGMENT & PSEUDO_REAL_DSEG, they are pretty
close, there is no memory read/write between them, so why we need the
updates with DATA_SEGMENT?

-- 
Sincerely,
Cao jin



