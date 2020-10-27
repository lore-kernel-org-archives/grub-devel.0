Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXWmj-00029q-Av
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 17:45:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXWmh-00028q-2J
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:45:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58285)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXWma-0007JL-IO
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:45:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57964 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2051868AbgJ0VRJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 22:17:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 22:17:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Faidon Liambotis <paravoid@debian.org>
Cc: grub-devel@gnu.org
Subject: Re: Network stack status & bugs?
Message-ID: <20201027211706.ojmfsa4rfhjl2x24@tomti.i.net-space.pl>
References: <20200615095128.GA2796@tty.gr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200615095128.GA2796@tty.gr>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 27 Oct 2020 21:45:39 -0000

Hi Faidon,

First of all, sorry for late reply...

On Mon, Jun 15, 2020 at 12:51:29PM +0300, Faidon Liambotis wrote:
> Hi all,
>
> Around a year ago, in my attempts to use GRUB for PXE, I ran into quite
> a few bugs with GRUB's TCP, DNS and HTTP stack that prevented me from
> using GRUB for that purpose.
>
> I tried my best to troubleshoot them and provide ways to reproduce them.
> I posted my findings in Savannah:
>   - https://savannah.gnu.org/bugs/?56391 TCP FSM bug(s)
>   - https://savannah.gnu.org/bugs/?56390 Non-dual-stack aware DNS
>   - https://savannah.gnu.org/bugs/?49531 HTTP Connection: close
>
> I haven't seen any activity in these for over a year, but that does not
> seem to be unusual for bugs reported to Savannah in general(?).
>
> However, from what I can tell, this mailing list seems to be getting a
> lot of activity and lots of progress being made (including recent e.g.
> the recent UEFI IPv6 improvements, yay!). So, I'm giving this a go
> instead in the hopes to surface those to the attention of more
> knowledgeable folks :)

May I ask you to retest the latest upstream version from git master? I think
we should fix at least some of theses issues for upcoming 2.06 release.

Daniel

