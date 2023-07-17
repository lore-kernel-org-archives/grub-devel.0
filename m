Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLO1t-0007AN-U9
	for mharc-grub-devel@gnu.org; Mon, 17 Jul 2023 09:12:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qLGhL-0005DW-GH
 for grub-devel@gnu.org; Mon, 17 Jul 2023 01:23:03 -0400
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qLGhG-0006oV-DW
 for grub-devel@gnu.org; Mon, 17 Jul 2023 01:23:03 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R541e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046051;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=4; SR=0;
 TI=SMTPD_---0VnVLlte_1689571057; 
Received: from 30.97.48.244(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0VnVLlte_1689571057) by smtp.aliyun-inc.com;
 Mon, 17 Jul 2023 13:17:38 +0800
Message-ID: <87536c36-095f-13a9-f9ab-fdc814f73f8c@linux.alibaba.com>
Date: Mon, 17 Jul 2023 13:17:37 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.13.0
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
To: development@efficientek.com, Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 jefflexu@linux.alibaba.com
References: <20230716160308.24926-1-zhaoyifan@sjtu.edu.cn>
 <20230716225111.1317e4d3@crass-HP-ZBook-15-G2>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20230716225111.1317e4d3@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
X-Spam_score_int: -99
X-Spam_score: -10.0
X-Spam_bar: ----------
X-Spam_report: (-10.0 / 5.0 requ) BAYES_00=-1.9, ENV_AND_HDR_SPF_MATCH=-0.5,
 NICE_REPLY_A=-0.091, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 17 Jul 2023 09:12:41 -0400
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
X-List-Received-Date: Mon, 17 Jul 2023 05:23:03 -0000

Hi Glenn,

On 2023/7/17 11:51, Glenn Washburn wrote:
> On Mon, 17 Jul 2023 00:03:08 +0800
> Yifan Zhao <zhaoyifan@sjtu.edu.cn> wrote:
> 
>> EROFS is a lightweight read-only filesystem designed for performance which
>> has already been widely used in several scenarios, such as Android system
>> partitions, container images, and rootfs for embedded devices.
>>
>> This patch brings EROFS uncompressed support. Now, it's possible to boot
>> directly through GRUB with an EROFS rootfs.
>>
>> EROFS compressed support will be developed later since it has more work
>> to polish.
> 
> I would expect that a very small minority are using EROFS without compression.
> Does that also seem true to you? This is relevant because I believe GRUB is
> in a feature freeze, but if there were a compelling reason to include this in
> the upcoming release, Daniel might make an exception (just guessing). On the
> one hand, in favor of including the current code without compression in the
> next release is that its simple enough and doesn't touch existing code, so a
> bug should have minor impact on the rest of GRUB. On the other hand, if there
> is a low probability of its use, perhaps its not worth it. As it stands, it

Thanks for the reply!

EROFS can have per-file compression, which means some files could be compressed,
the others are not.  Therefore, the majority of rootfs can still be compressed,
but leave the real kernel image uncompressed though, so we could still boot
systems from EROFS filesystems with EROFS rootfs images.

One barrier to support EROFS compression is that there is no public LZ4 library
in grub (Yifan said there is one in the ZFS filesystem, but no generic one.)

Personally I'd suggest support uncompressed EROFS for now since it removes
another filesystem dependency of EROFS rootfs so we don't need to add another
partition for this.


> seems that GRUB is being released every couple years.

Ok, I think if we missed this release, we will wait for another two years.

Thanks,
Gao Xiang


> 
> When you create an updated patch series, it would be much appreciated if you
> use --range-diff or --interdiff so that reviewers (me) can verify more easily
> the changes.
> 
>>
>> Signed-off-by: Yifan Zhao <zhaoyifan@sjtu.edu.cn>

