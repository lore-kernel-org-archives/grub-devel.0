Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHWvY-0000KS-5r
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 14:12:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lHWvU-0000EB-TY
 for grub-devel@gnu.org; Wed, 03 Mar 2021 14:12:54 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:36106)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lHWvR-0006xn-QR
 for grub-devel@gnu.org; Wed, 03 Mar 2021 14:12:51 -0500
Received: from darkstar.example.slint
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id A99F0BE497
 for <grub-devel@gnu.org>; Wed,  3 Mar 2021 19:11:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1614795095; bh=jnPwUkb3aRUkYBKUwVaANx7fzJS6fEowztRvqGBpvgs=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=ppU53rMEbbB8axCW8qLQatYpDwx3Dx0OWnqOIJX3+nMAhlHKqxv+i2/laXOkNI6Er
 Zy0o6jM5wrF/bxk4LXv7MqCK3BmEaIGA3XKh0EaA9zeQmAt01+kHEK/XKemJmD24Ed
 /YhPEP2lTZTzPeAF+uqdMsKNzSF5aUGDwpjVozrPx3V5kwiOenW9OPVTH2yl/It2sp
 GWO8ZPNK/isKv48D3rk1swEN/iDshB6D/4MWc5XlXEvx7gAVxlhU/MoksD5eaSDuIq
 Q81N0nU9AU2WNIAkpMqjtLQgD5dOhoVeF5Ku6x4pQwm3EW4Ap4HU+wgih9okOwIMU4
 shysIz9CqDiVg==
Subject: Re: [SECURITY PATCH 116/117] templates: Disable the os-prober by
 default
To: grub-devel@gnu.org
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-116-daniel.kiper@oracle.com>
 <8c50d25f-b30a-9307-0777-b0e04adc934f@slint.fr>
 <20210303131304.hrcrsbulduzgwwi6@tomti.i.net-space.pl>
 <ff48c94f-48f5-4e22-3fa6-79f9e48a7d1d@physik.fu-berlin.de>
 <20210303190554.iyhk3nlz533w6yql@csclub.uwaterloo.ca>
From: Didier Spaier <didier@slint.fr>
Message-ID: <a8897f7d-dd68-b2f2-e421-c8a16c5a8312@slint.fr>
Date: Wed, 3 Mar 2021 20:11:47 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20210303190554.iyhk3nlz533w6yql@csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 03 Mar 2021 19:12:55 -0000



Le 03/03/2021 à 20:05, Lennart Sorensen a écrit :
> On Wed, Mar 03, 2021 at 07:43:23PM +0100, John Paul Adrian Glaubitz wrote:
>> I'm not sure I'm able to follow the motivation to keep the naming scheme
>> as is.
>>
>> If I have an option called "DISABLE_FEATURE_X", then I would expect setting
>> it to "true" would mean that the feature is disabled not the other way around.
> 
> And existing users have already set it to true to disable it, so true
> better mean disabled.

And at least one existing user had willingly set it to false and didn't
understand why the expected boot entries were not generated after
having upgraded, as they were previously.

Didier

