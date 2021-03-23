Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOl6A-0006Ig-LQ
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 13:45:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lOl68-0006GA-PF
 for grub-devel@gnu.org; Tue, 23 Mar 2021 13:45:44 -0400
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:59311)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lOl66-0005SZ-UB
 for grub-devel@gnu.org; Tue, 23 Mar 2021 13:45:44 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 2733E460E9B; Tue, 23 Mar 2021 13:45:35 -0400 (EDT)
Date: Tue, 23 Mar 2021 13:45:35 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Colin Watson <cjwatson@debian.org>,
 Glenn Washburn <development@efficientek.com>, mchang@suse.com,
 Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210323174534.vpgek445wb5wiidf@csclub.uwaterloo.ca>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
 <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
 <20210322204527.GO26923@riva.ucam.org>
 <20210323163312.xmhzcsxfqovgm27y@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210323163312.xmhzcsxfqovgm27y@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 23 Mar 2021 17:45:45 -0000

On Tue, Mar 23, 2021 at 05:33:12PM +0100, Daniel Kiper wrote:
> How long are you going to support such systems? 1, 5 or 10 years? This
> approach makes GRUB upstream as a hostage of small MBR gaps users.
> Anyway, I think we have to make users aware that small MBR gaps are not
> supported any longer. Otherwise we will be playing whack-a-mole game
> which we will loose sooner or later.

I was surprised to find a 63 sector gap on one of my systems recently
when upgrading the root disk to a larger drive (by cloning the old disk
and then resizing with gparted).  I decided being that this was an SSD
it was in my interest to change it to 1MB alignment while doing the
resizing anyhow.  I guess this install has been around for a while from
before Debian changed to using 1MB alignment by default.  So some such
systems apparently are still around.

Perhaps you need to actually have grub generate a warning when installed
in a 63 sector gap for a while (where a while preferaby is more than one
release cycle for common distributions, so hence more than 2 or 3 years)
so that people get told there will be a problem with upgrades at some
point and they should look into fixing their partitioning now.

Ideally to make people know about it, put the warning on the boot screen,
not just when doing grub install.  Make people aware so they can start
to look into what they need to do to change their system.  Finding out
after they can't boot is too late.

-- 
Len Sorensen

