Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kSgit-0005Gc-HH
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2020 09:21:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45532)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1kSgip-0005Fp-Hr
 for grub-devel@gnu.org; Wed, 14 Oct 2020 09:21:41 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59769)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1kSgil-0004ZM-IW
 for grub-devel@gnu.org; Wed, 14 Oct 2020 09:21:39 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 0EB87461288; Wed, 14 Oct 2020 09:21:33 -0400 (EDT)
Date: Wed, 14 Oct 2020 09:21:33 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: Why Lua support was removed
Message-ID: <20201014132132.h6bdwn7snzwb5azt@csclub.uwaterloo.ca>
References: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=129.97.134.17;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/14 09:21:33
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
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
X-List-Received-Date: Wed, 14 Oct 2020 13:21:41 -0000

On Wed, Oct 14, 2020 at 04:33:31PM +0800, Tianjia Zhang wrote:
> I want to use lua to do some logic on grub, which needs to be embedded in
> the lua interpreter. I found that grub supports lua as early as 2009, and
> only a few months later, the lua was removed. I checked the Changelog and
> git log, the reason for removal was not found, I want to know why the
> support for lua was removed.
> 
> Judging from the current situation, if grub wants to support a scripting
> language, lua is undoubtedly the most suitable and completely feasible. Is
> it acceptable to support lua in grub now? If possible, I will consider doing
> this.

Looking at the grub source in Debian I see:

grub-2.04/debian/grub-extras/lua/

It however appears disabled in the build of the package.  I guess it
stopped working at some point and was dropped if it was ever actually
enabled.  It is not mentioned in any way in the changelog making me
think it was added at some point but never enabled.

Was it ever actually part of grub, or was it just an external add-on you
could use with it?

-- 
Len Sorensen

