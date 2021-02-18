Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCXyL-00016v-0Z
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2021 20:19:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38130)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lCXyI-00016b-RE
 for grub-devel@gnu.org; Wed, 17 Feb 2021 20:19:10 -0500
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:50871)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lCXyG-00061F-V7
 for grub-devel@gnu.org; Wed, 17 Feb 2021 20:19:10 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id E5C6F460E95; Wed, 17 Feb 2021 20:19:06 -0500 (EST)
Date: Wed, 17 Feb 2021 20:19:06 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Henning Schild <henning.schild@siemens.com>
Subject: Re: Atomic writing to environment file
Message-ID: <20210218011906.aie6t6sanw4rshdn@csclub.uwaterloo.ca>
References: <eedccaa7-3ad3-235d-8331-5a7b9ee2052c@denx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eedccaa7-3ad3-235d-8331-5a7b9ee2052c@denx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 18 Feb 2021 01:19:11 -0000

On Tue, Feb 16, 2021 at 08:44:43AM +0100, Claudius Heine wrote:
> we were looking into using grub to implement an A/B system update mechanism
> [1] and came to the point where we need to change the grub environment from
> user space (grub-editenv) and from grub itself (save_env).
> 
> We looked at the code [2] and [3], and it sort of looks like the environment
> file is written directly in both cases. We suspect that this might cause the
> environment file to become invalid/empty in a power-loss scenario.
> 
> Other write schemes, like: `write file.tmp; mv file.tmp file` or using
> hard-links (if the fs supports it) might provide a better protection against
> a power-loss scenario.
> 
> If this is an issue, then we would be willing to contribute some changes to
> grub for this.
> 
> kind regards,
> Claudius Heine
> 
> [1]
> https://sbabic.github.io/swupdate/overview.html#double-copy-with-fall-back
> [2] https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/commands/loadenv.c#n380
> [3] https://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-editenv.c#n186

Of course the current method conviniently doesn't need to fully understand
a filesystem, it just needs to update the existing block's contents.
Of course on filesystems like zfs that has checksums, that would still
need to be updated too somehow.

I was under the impression grub really only implemented enough filesystem
code to read the filesystems, not write them.

I guess one method that could work in a simple way was to have two files
and put a version number in each one, and update it each time you write to
one after you updated the contents to make the updated file the newest.
Of course I am not sure if any disk really has any problem with sector
level updates being partially done or if they ever promise that you will
always get complete sector updates.

-- 
Len Sorensen

