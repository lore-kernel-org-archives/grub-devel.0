Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muxqn-00071Q-0Q
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 09:23:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35074)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muxqk-00070q-TR
 for grub-devel@gnu.org; Wed, 08 Dec 2021 09:23:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36434)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muxqi-0001Zo-U8
 for grub-devel@gnu.org; Wed, 08 Dec 2021 09:23:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38566 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2123797AbhLHOXH (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 15:23:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 15:23:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Marcel Kolaja <mkolaja@redhat.com>
Subject: Re: [PATCH] grub-mkconfig: restore umask for grub.cfg
Message-ID: <20211208142304.bxe7n7fgl5qj2agi@tomti.i.net-space.pl>
References: <20211203081328.27214-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211203081328.27214-1-mchang@suse.com>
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
X-List-Received-Date: Wed, 08 Dec 2021 14:23:15 -0000

On Fri, Dec 03, 2021 at 04:13:28PM +0800, Michael Chang via Grub-devel wrote:
> Since commit:
>
>   ab2e53c8a grub-mkconfig: Honor a symlink when generating configuration
> by grub-mkconfig
>
> has inadvertently discarded umask for creating grub.cfg in the process
> of grub-mkconfig. The resulting wrong permission (0644) would allow
> unprivileged users to read grub's configuration file content. This
> presents a low confidentiality risk as grub.cfg may contain non-secured
> plain-text passwords.
>
> This patch restores the missing umask and set the file mode of creation
> to 0600 preventing unprivileged access.
>
> Fixes: CVE-2021-3981
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

