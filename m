Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7Kdb-0003W6-IN
	for mharc-grub-devel@gnu.org; Wed, 03 Feb 2021 11:04:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1l7KdZ-0003Qk-2X
 for grub-devel@gnu.org; Wed, 03 Feb 2021 11:04:13 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:36787 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1l7KdW-00051v-VQ
 for grub-devel@gnu.org; Wed, 03 Feb 2021 11:04:12 -0500
Received: from [192.168.0.2] (ip5f5aea93.dynamic.kabel-deutschland.de
 [95.90.234.147])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id D9DF920645D7F;
 Wed,  3 Feb 2021 17:03:57 +0100 (CET)
Subject: Re: [RFC] efi spi flash support - where to place
To: Michael Lawnick <ml.lawnick@gmx.de>
References: <2d4eb2cf-bdef-930e-f87a-689c16127390@gmx.de>
 <280c9985-2be9-df27-c58c-e1d32fe82f0e@molgen.mpg.de>
 <041f9948-dfeb-459a-deb6-f0fcc27d4811@gmx.de>
 <cab0e912-e919-094a-8aef-7fa5222589ef@molgen.mpg.de>
 <752d756d-d785-0f7c-df2e-10354d23faa6@gmx.de>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <a7bd264a-0ad2-2bda-7e1c-cc85beeaf6a8@molgen.mpg.de>
Date: Wed, 3 Feb 2021 17:03:56 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <752d756d-d785-0f7c-df2e-10354d23faa6@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.178,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 03 Feb 2021 16:04:13 -0000

Dear Michael,


Am 01.02.21 um 10:46 schrieb Michael Lawnick:
> Am 22.01.2021 um 16:58 schrieb Paul Menzel:
>>> I'm not (yet) in sync with grub timeline, when is next release planned
>>> (last commit date)?
>>
>> March *last* year sometime? ;-) I think the current date is March,
>> though re-reading the list posts, do not hold your breath, that it will
>> be committed, as the maintainers won’t have time to apply the commit.
> 
> :-)
> 
> My commit is currently in approval process for upstream by company.
> Hope to get a 'go' next week.

Awesome. Thank you for going the extra mile to upstream the stuff.

> In parallel I am now working on EFI_PCI_IO_CONTROL and run into a
> problem while trying to find a common API:

[…]

Please start a new thread with a new descriptive subject line for this 
issue to increase your chances of getting a response, and to follow the 
mailing list netiquette.


Kind regards,

Paul

