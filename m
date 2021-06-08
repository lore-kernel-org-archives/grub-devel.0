Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqfwB-0001ky-Bh
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2021 13:54:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lqfwA-0001kq-AT
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:54:50 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:38592)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lqfw8-0005gI-FX
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:54:49 -0400
Received: from ici.slint.fr (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr
 [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id E3DC7A4215
 for <grub-devel@gnu.org>; Tue,  8 Jun 2021 18:54:23 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1623171263; bh=gtc/f+fVt7XAUAWbmXE+x/lsbtQWNu1FPq3m9j7Z77s=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=krKVbXGOwT9Fh9G3zw09tcnZ+vpSv5SzIK3vpZlzLv0MCzABT6ozdUzqdCdaJAHwT
 6rA1ilPQGQswfMpXygwn5mNJMFW3yXBuGx6BZ7s2yYj7cxd0ItKGCp9rDiAfrCs3Ny
 bp37F3uyXik/X7FbqRB0z1UVbn5Z3j08kwepBhSfgTrgFBS874dUwHm9muc052XGji
 ZoUdYZxCyeLt9vBBj1gAKIBE112RjvjVBD5AyRMzxmc/Uq6wCBNlUOuc4+7CLrdwGf
 JFnEa7SIDTm+/QMFLpjIGA1EqestmyZY4pE3FlX4SiJSMXLvpdWQJdkxsNYfkhcLQQ
 o4NYBt+VIU8kw==
Subject: Re: GRUB 2.06 released
To: grub-devel@gnu.org
References: <20210608173415.wfzcvysid5rnkdnw@tomti.i.net-space.pl>
 <ad1ec7b5-82ac-67b9-d6e0-851f1b12b9d8@physik.fu-berlin.de>
From: Didier Spaier <didier@slint.fr>
Message-ID: <2d3595cf-aa20-52b8-8a4e-c5aff552b002@slint.fr>
Date: Tue, 8 Jun 2021 19:54:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <ad1ec7b5-82ac-67b9-d6e0-851f1b12b9d8@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 08 Jun 2021 17:54:50 -0000

Le 08/06/2021 à 19:36, John Paul Adrian Glaubitz a écrit :
> Hi Daniel!
> 
> On 6/8/21 7:34 PM, Daniel Kiper wrote:
>> GRUB maintainers are proud to announce GRUB 2.06 that has been just released.
>> You can find list of new features and major fixes since release 2.04 in the
>> NEWS file.
> 
> Congratulations. I'm glad the new release is finally out.
> 
>> We would like to thank all the people who have contributed to the project.
> 
> I concur. Thanks a lot to everyone helping to make this happen!
> 
> Adrian

Congratulations and thanks from me too!

Cheers,
Didier

