Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUYSY-0002sC-HY
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 13:28:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33990)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lUYSW-0002rX-MM
 for grub-devel@gnu.org; Thu, 08 Apr 2021 13:28:48 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:54124)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lUYST-0008Cn-JY
 for grub-devel@gnu.org; Thu, 08 Apr 2021 13:28:47 -0400
Received: from ici.slint.fr (sfa89-1-78-208-157-71.fbx.proxad.net
 [78.208.157.71])
 by darkstar.slint.fr (Postfix) with ESMTPSA id EEFE6A1D12
 for <grub-devel@gnu.org>; Thu,  8 Apr 2021 18:28:36 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1617899317; bh=Mh/R8gby4duTGsT+gsEEL+Ied+qN8DmTCZYBCHA9wOQ=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=ek5G+kfytqACnl1fWPjR9jJW3s4xdX8fevoCkLR/5q0okhLiRyD79x66wowbIrtUV
 LmO2bHjLu+8G7bA6lGfVGWQFcoMRFt2Ov0p5r0jhZXuIpQvFiNcBEgSEAUIeoOj0cB
 pYNvtmzyvr3PtxxbX4sZ5SIOKRy9dtD1Ut426IGWaTzt8Q9Fj7+orjOkK2lqcdBH6u
 AgsxuSUOhcXFRY6npI2XCVhhdP50s1npUUEzwZhpzFNBWyo17A62FEWV3GGoGnN7GQ
 /3ciLhEkI0mW+YQrDV6uZkW8EK73OdsW6oGiSpkl+dyVk99rMYkrWZuABy8ZksxOkH
 DqfWT8c6zweOA==
Subject: GRUB 2.06
To: grub-devel@gnu.org
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
From: Didier Spaier <didier@slint.fr>
Message-ID: <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
Date: Thu, 8 Apr 2021 21:28:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 08 Apr 2021 17:28:48 -0000

I am fine with shipping GRUB up to some commit in Slint, but not all
distributions accept to do that, or to carry a zillion patches as does 
Debian.

As result, end users complain "GRUB is broken" whereas a patch that fix the
issue of which they suffer of has been committed upstream a long time ago.

An example that comes to mind is:
6643507ce30f775008e093580f0c9499dfb2c485

Folks running Slackware-current also suffer of it:
https://https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544

Best regards
Didier

Le 08/04/2021 à 18:53, Daniel Kiper a écrit :
> On Wed, Mar 31, 2021 at 07:11:51PM -0500, Glenn Washburn wrote:
>> The first patch adds a long overdue note to the cryptomount command that UUIDs
>> should be specified without dash, differently than how fs uuids are specified.
>>
>> The second patch makes the indentation of command description text for cutmem
>> and badmem conform with the indentation of the rest of the commands.
>>
>> Glenn
>>
>> Glenn Washburn (2):
>>    docs: Add note to cryptomount that UUIDs should be specified without
>>      dashes
>>    docs: Conform badmem and cutmem description indentations with other
>>      commands
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

