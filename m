Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ldx0D-0004fi-JQ
	for mharc-grub-devel@gnu.org; Tue, 04 May 2021 11:30:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ldx0B-0004b4-Ab
 for grub-devel@gnu.org; Tue, 04 May 2021 11:30:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39569)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ldx05-00024X-Oq
 for grub-devel@gnu.org; Tue, 04 May 2021 11:30:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41046 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2095016AbhEDPaK (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 4 May 2021 17:30:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 4 May 2021 17:30:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Dimitri John Ledkov <xnox@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] unix exec: avoid atexit handlers when child execvp fails
Message-ID: <20210504153008.mazgonwcqbezfs7z@tomti.i.net-space.pl>
References: <20210429113434.25353-1-xnox@ubuntu.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210429113434.25353-1-xnox@ubuntu.com>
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
X-List-Received-Date: Tue, 04 May 2021 15:30:23 -0000

On Thu, Apr 29, 2021 at 12:34:34PM +0100, Dimitri John Ledkov wrote:
> Functions `grub_util_exec_pipe()` and `grub_util_exec_pipe_stderr()`
> currently call `execvp()`. If the call fails for any reason, the child
> currently calls `exit(127)`. This in turn executes the parents
> `atexit()` handlers from the forked child, and then the same handlers
> are called again from parent. This is usually not desired, and can
> lead to deadlocks, and undesired behaviour.
>
> This patch fixes up "unix exec: avoid atexit handlers when child
> exits" further.
>
> Fixes e75cf4a58b5eaf482804e5e1b2cc7d4399df350e
>
> Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

