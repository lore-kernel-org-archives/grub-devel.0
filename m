Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nf29s-0007rH-FA
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2022 12:17:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49450)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nf29q-0007qz-0s
 for grub-devel@gnu.org; Thu, 14 Apr 2022 12:17:22 -0400
Received: from rateau.libregerbil.fr ([2001:bc8:2c1b:100::]:59518
 helo=mx.libregerbil.fr)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nf29n-000495-RJ
 for grub-devel@gnu.org; Thu, 14 Apr 2022 12:17:21 -0400
Received: from [172.16.131.185] (unknown [62.23.86.66])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (Client did not present a certificate)
 by mx.libregerbil.fr (Postfix) with ESMTPSA id 4KfPjy3kQhz32dx;
 Thu, 14 Apr 2022 18:17:10 +0200 (CEST)
Message-ID: <a8faff15-ac04-6924-d9c5-7523d1970b95@libregerbil.fr>
Date: Thu, 14 Apr 2022 18:17:06 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.0
Subject: Re: [PATCH v2 0/3] grub-probe: improve support of LUKS2
Content-Language: fr
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, development@efficientek.com, ps@pks.im
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220414161124.aum7udacaj7pmilx@tomti.i.net-space.pl>
From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
In-Reply-To: <20220414161124.aum7udacaj7pmilx@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2001:bc8:2c1b:100::;
 envelope-from=pierre-louis.bonicoli@libregerbil.fr; helo=mx.libregerbil.fr
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 14 Apr 2022 16:17:22 -0000

On 14/04/2022 18.11, Daniel Kiper wrote:
> Adding Glenn and Patrick...
> 
> Pierre-Louis, may I ask you to CC both of them next time?

Yes, of course :) !

-- 
Pierre-Louis

