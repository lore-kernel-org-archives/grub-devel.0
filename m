Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOlOM-00020V-Vs
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 14:04:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOlO3-0001rm-Nl
 for grub-devel@gnu.org; Tue, 23 Mar 2021 14:04:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38711)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOlNw-0007IQ-9V
 for grub-devel@gnu.org; Tue, 23 Mar 2021 14:04:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44028 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097704AbhCWRwK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Mar 2021 18:52:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Mar 2021 18:52:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@debian.org>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] kern/dl: Disable grub_dl_unload_unneeded
Message-ID: <20210323175207.gakexoh27kmv7tqq@tomti.i.net-space.pl>
References: <20210320012244.GA4330@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210320012244.GA4330@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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
X-List-Received-Date: Tue, 23 Mar 2021 18:04:27 -0000

On Sat, Mar 20, 2021 at 01:22:44AM +0000, Colin Watson wrote:
> grub_dl_unload_unneeded has been unused by default since de04eecfa9 put
> its only call within an "#if 0", so there's no point in it sitting
> around taking up space in the core image.  Turn the "#if 0" into "#ifdef
> GRUB_UNLOAD_UNNEEDED_MODULES" just in case somebody is turning this code
> back on locally for some reason, and guard all the relevant code with it
> rather than just the call in grub_memalign.

I would drop this function entirely. If somebody needs it they can
restore it from git history.

Daniel

