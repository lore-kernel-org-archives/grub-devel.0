Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHWoq-00058j-Tg
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 14:06:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37882)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lHWop-00058V-6Z
 for grub-devel@gnu.org; Wed, 03 Mar 2021 14:05:59 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:60737)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lHWon-0004x5-Fx
 for grub-devel@gnu.org; Wed, 03 Mar 2021 14:05:58 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 43C34460D13; Wed,  3 Mar 2021 14:05:55 -0500 (EST)
Date: Wed, 3 Mar 2021 14:05:55 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Didier Spaier <didier@slint.fr>
Subject: Re: [SECURITY PATCH 116/117] templates: Disable the os-prober by
 default
Message-ID: <20210303190554.iyhk3nlz533w6yql@csclub.uwaterloo.ca>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-116-daniel.kiper@oracle.com>
 <8c50d25f-b30a-9307-0777-b0e04adc934f@slint.fr>
 <20210303131304.hrcrsbulduzgwwi6@tomti.i.net-space.pl>
 <ff48c94f-48f5-4e22-3fa6-79f9e48a7d1d@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ff48c94f-48f5-4e22-3fa6-79f9e48a7d1d@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=129.97.134.17;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 03 Mar 2021 19:05:59 -0000

On Wed, Mar 03, 2021 at 07:43:23PM +0100, John Paul Adrian Glaubitz wrote:
> I'm not sure I'm able to follow the motivation to keep the naming scheme
> as is.
> 
> If I have an option called "DISABLE_FEATURE_X", then I would expect setting
> it to "true" would mean that the feature is disabled not the other way around.

And existing users have already set it to true to disable it, so true
better mean disabled.

-- 
Len Sorensen

