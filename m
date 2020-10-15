Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kT2S2-0003Zd-TL
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2020 08:33:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35552)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tianjia.zhang@linux.alibaba.com>)
 id 1kT2S0-0003Xr-Vf
 for grub-devel@gnu.org; Thu, 15 Oct 2020 08:33:44 -0400
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130]:49419)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tianjia.zhang@linux.alibaba.com>)
 id 1kT2Rr-0000A1-Ge
 for grub-devel@gnu.org; Thu, 15 Oct 2020 08:33:38 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R871e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=alimailimapcm10staff010182156082;
 MF=tianjia.zhang@linux.alibaba.com; NM=1; PH=DS; RN=3; SR=0;
 TI=SMTPD_---0UC69ad-_1602765201; 
Received: from B-455UMD6M-2027.local(mailfrom:tianjia.zhang@linux.alibaba.com
 fp:SMTPD_---0UC69ad-_1602765201) by smtp.aliyun-inc.com(127.0.0.1);
 Thu, 15 Oct 2020 20:33:21 +0800
Subject: Re: Why Lua support was removed
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 lsorense@csclub.uwaterloo.ca, grub-devel@gnu.org
References: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
 <CAEaD8JOpwaW=mbV--iE496X9hnR0uqnTFiUCKhFXvuTwBZcnAg@mail.gmail.com>
From: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Message-ID: <bb893601-6684-b9b9-69d8-52bcde4351f8@linux.alibaba.com>
Date: Thu, 15 Oct 2020 20:33:21 +0800
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:78.0)
 Gecko/20100101 Thunderbird/78.3.2
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOpwaW=mbV--iE496X9hnR0uqnTFiUCKhFXvuTwBZcnAg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=115.124.30.130;
 envelope-from=tianjia.zhang@linux.alibaba.com;
 helo=out30-130.freemail.mail.aliyun.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/15 08:33:22
X-ACL-Warn: Detected OS   = Linux 3.x [generic] [fuzzy]
X-Spam_score_int: -108
X-Spam_score: -10.9
X-Spam_bar: ----------
X-Spam_report: (-10.9 / 5.0 requ) BAYES_00=-1.9, ENV_AND_HDR_SPF_MATCH=-0.5,
 NICE_REPLY_A=-1.019, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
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
X-List-Received-Date: Thu, 15 Oct 2020 12:33:45 -0000


Hi,

I know, but it seems that the functions that grub exports to lua are 
relatively small, but it is really cool to be able to use lua in grub.
Thanks for your reply.

Best regards,
Tianjia

