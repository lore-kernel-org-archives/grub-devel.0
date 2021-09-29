Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVbfB-0003F2-5k
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2021 11:38:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51444)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1mVbf9-00039T-3d
 for grub-devel@gnu.org; Wed, 29 Sep 2021 11:38:27 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:55927)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1mVbf7-00038T-GK
 for grub-devel@gnu.org; Wed, 29 Sep 2021 11:38:26 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 06F02461D99; Wed, 29 Sep 2021 11:38:24 -0400 (EDT)
Date: Wed, 29 Sep 2021 11:38:23 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, Qu Wenruo <wqu@suse.com>
Subject: Re: About the code style requirement
Message-ID: <20210929153823.GQ6676@csclub.uwaterloo.ca>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 29 Sep 2021 15:38:27 -0000

On Wed, Sep 29, 2021 at 03:04:59PM +0800, Qu Wenruo via Grub-devel wrote:
> Oh, didn't know there would be license problem.

There often is. :)

> Then it would be complex.
> 
> Quite some code is directly copied from kernel without modification, those
> should still be GPL-2.0 only.
> 
> For code already cross-ported to U-boot, it's GPL-2.0+, I guess it would be
> OK there.
> 
> But from what I see in btrfs-progs, most of them is still GPL 2.0.
> 
> I guess during the cross-port to U-boot, I have already broken the GPL 2.0
> requirement...
> 
> Any advice on this problem?

Does libbtrfsutils provide what you need?  It appears to be LGPLv2.1+.

-- 
Len Sorensen

