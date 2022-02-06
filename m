Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGeQW-0007oh-3S
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 05:05:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48388)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <trcm@pm.me>) id 1nGeQU-0007kH-44
 for grub-devel@gnu.org; Sun, 06 Feb 2022 05:05:46 -0500
Received: from mail-40133.protonmail.ch ([185.70.40.133]:31002)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <trcm@pm.me>) id 1nGeQQ-0007Cj-2D
 for grub-devel@gnu.org; Sun, 06 Feb 2022 05:05:44 -0500
Date: Sun, 06 Feb 2022 10:05:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
 s=protonmail2; t=1644141930;
 bh=jB9UDwrvMIkYOQwiaqieonrzKM40ppT13HZZgHCAHc4=;
 h=Date:To:From:Cc:Reply-To:Subject:Message-ID:In-Reply-To:
 References:From:To:Cc;
 b=cnTtov/kuNWlRzKHK+CsCdFU3E1dC03Md4mRmYkuLmAfpewCYU2kgs9MmJlE78JA8
 6gl9THGD8goiDIEiCKm9f5nVJiMJ75Pbq2skEOyRcJpB0+WrckkJLL0N8ABV3kjvPF
 008lvI36h01M/FQwIHYD0KabA/kScpk3j+ZaIYrGXxTRLmy8AN56bKhIOVwxZ9Igdl
 3zmI/YbqZ0i9yMK7I+yRv30fH9Eo8cVeOHLp03uLiFuWPQ3FA0kHIbFVSIq/GFsnPr
 L3YZd+Dure0W4n9lx6rQDatAgv6ixwusAkxfIehtkgTls9lAU6Lp4W0fdhQfSVjIGQ
 nW25jeBCi0DEA==
To: grub-devel@gnu.org
From: Tom Matthews <trcm@pm.me>
Cc: cardoe@cardoe.com
Reply-To: Tom Matthews <trcm@pm.me>
Subject: Re: [PATCH] zfs: fix LINUX_ROOT_DEVICE when grub-probe fails
Message-ID: <459B4E81-F4B8-4C38-8DB5-AF97D9B9F23B@pm.me>
In-Reply-To: <665CCEA0-1C5D-4A26-976D-1A7F539AB7E2@pm.me>
References: <665CCEA0-1C5D-4A26-976D-1A7F539AB7E2@pm.me>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.133; envelope-from=trcm@pm.me;
 helo=mail-40133.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Feb 2022 10:05:46 -0000


> On Thu, Dec 17, 2020 at 08:27:14PM -0600, Doug Goldstein wrote:
>> When grub-probe fails, the current code is to just stuff an empty result
>> in which causes the user to not knowingly have a system that no longer
>> boots. grub-probe can fail because the ZFS pool that contains the root
>> filesystem might have features that grub does not yet support which is a
>> common configuration for people with a rpool and a bpool. This behavior
>> uses the zdb utility to dump the same value as the filesystem label
>> would print.
>>
>> Signed-off-by: Doug Goldstein <cardoe@cardoe.com>
>
> For an unknown reason xgettext hangs during build after this patch.
> Could you check what is going on?
>
> Daniel

I just applied Dougs patch to the latest git master branch code,
and found no issue through any of the bootstrap, configure, or make stages.

Daniel, would you be able to try your build again with the patch please?

Tom



