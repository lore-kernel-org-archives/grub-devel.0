Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew2ss-0006uV-N9
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 05:39:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32981)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2sq-0006u8-I3
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:39:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2sn-0006nn-GG
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:39:44 -0400
Received: from avasout06.plus.net ([212.159.14.18]:46969)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@jelmail.com>) id 1ew2sn-0006mA-9M
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:39:41 -0400
Received: from [10.0.200.1] ([212.159.104.145]) by smtp with ESMTP
	id w2shepikqy3jiw2siePEUE; Wed, 14 Mar 2018 09:39:36 +0000
X-CM-Score: 0.00
X-CNFS-Analysis: v=2.3 cv=fL8XI6Se c=1 sm=1 tr=0
	a=LmiDhuzNXzDmzyv3sIr6Rw==:117 a=LmiDhuzNXzDmzyv3sIr6Rw==:17
	a=IkcTkHD0fZMA:10 a=I-XFVNcYuyfZMQUPk-wA:9 a=QEXdDO2ut3YA:10
From: John Lane <grub@jelmail.com>
Subject: Re: Support for detached LUKS header
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
References: <20180307213530.GB19421@router-fw-old.local.net-space.pl>
Message-ID: <9394f88d-8237-b2b7-130c-073a8eaf1b7c@jelmail.com>
Date: Wed, 14 Mar 2018 09:39:35 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180307213530.GB19421@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfIxIdSvwI749ud/Q/uOA+iQAjGMpoVmarlzUPqr7S4BjmtuNvxvXW38c623TjiNopkIkjI9owJDHnAI3qjuBsLb7IfsXVWBd/S8kGbIwFggO/nK8m4L3
	mvieT3+aMp7xtZRu4D/NYwhKGnnKwlZpIRVK/MZl1LNneM3wsFNO3dis
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 212.159.14.18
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
X-List-Received-Date: Wed, 14 Mar 2018 09:39:45 -0000


> Could anyone give their approval for merging?

> May I ask you or the original author to rebase the patches
> on the latest master? Then I will take a look. And please
> do not forget to CC me.

> Daniel

Daniel I am the original author of the aforementioned patches.

I have reapplied my patches to the current master head
(28b0d19061d66e3633148ac8e44decda914bf266).

I had to make a slight tweak to patch 4 to change one line of context
surrounding one hunk of the patch, but I didn't need to change any of
the patch code.

There are also two new patches with changes received from contributors'
pull requests.

I will forward the patches shortly.

My patches apply cleanly to the current head.

