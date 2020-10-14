Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kScEf-0004mN-4q
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2020 04:34:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tianjia.zhang@linux.alibaba.com>)
 id 1kScEd-0004m3-FZ
 for grub-devel@gnu.org; Wed, 14 Oct 2020 04:34:11 -0400
Received: from out4436.biz.mail.alibaba.com ([47.88.44.36]:6521)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tianjia.zhang@linux.alibaba.com>)
 id 1kScEW-0000YZ-RR
 for grub-devel@gnu.org; Wed, 14 Oct 2020 04:34:06 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R131e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=alimailimapcm10staff010182156082;
 MF=tianjia.zhang@linux.alibaba.com; NM=1; PH=DS; RN=3; SR=0;
 TI=SMTPD_---0UC..yrr_1602664412; 
Received: from B-455UMD6M-2027.local(mailfrom:tianjia.zhang@linux.alibaba.com
 fp:SMTPD_---0UC..yrr_1602664412) by smtp.aliyun-inc.com(127.0.0.1);
 Wed, 14 Oct 2020 16:33:32 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
From: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Why Lua support was removed
Message-ID: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
Date: Wed, 14 Oct 2020 16:33:31 +0800
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:78.0)
 Gecko/20100101 Thunderbird/78.3.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=47.88.44.36;
 envelope-from=tianjia.zhang@linux.alibaba.com;
 helo=out4436.biz.mail.alibaba.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/14 04:33:56
X-ACL-Warn: Detected OS   = Linux 3.1-3.10
X-Spam_score_int: -105
X-Spam_score: -10.6
X-Spam_bar: ----------
X-Spam_report: (-10.6 / 5.0 requ) BAYES_00=-1.9, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Oct 2020 08:34:11 -0000

Hi everyone,

I want to use lua to do some logic on grub, which needs to be embedded 
in the lua interpreter. I found that grub supports lua as early as 2009, 
and only a few months later, the lua was removed. I checked the 
Changelog and git log, the reason for removal was not found, I want to 
know why the support for lua was removed.

Judging from the current situation, if grub wants to support a scripting 
language, lua is undoubtedly the most suitable and completely feasible. 
Is it acceptable to support lua in grub now? If possible, I will 
consider doing this.

Best regards,
Tianjia

