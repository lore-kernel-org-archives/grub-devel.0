Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhXAj-0001PW-K4
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 09:48:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36134)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nhXAh-0001Mz-Da
 for grub-devel@gnu.org; Thu, 21 Apr 2022 09:48:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40880)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nhXAf-0005Zk-Bp
 for grub-devel@gnu.org; Thu, 21 Apr 2022 09:48:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60716 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2133210AbiDUNs0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 21 Apr 2022 15:48:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 21 Apr 2022 15:48:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 4/5] tests: Ensure that mountpoints are unmounted
 before exiting
Message-ID: <20220421134824.2x4sbx25mw7ajfuj@tomti.i.net-space.pl>
References: <cover.1644184605.git.development@efficientek.com>
 <8fb4d98fd61a524c915999adc318ebbd08236216.1644184605.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8fb4d98fd61a524c915999adc318ebbd08236216.1644184605.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 21 Apr 2022 13:48:36 -0000

On Sun, Feb 06, 2022 at 04:00:11PM -0600, Glenn Washburn wrote:
> When all tests complete successfully, filesystems mounted by grub-fs-tester
> will be unmounted before exiting. However, on certain test failures the
> tester will exit with a failure code and not unmount previously mounted
> filesystems. Now keep track of mounts and umounts and run an exit handler
> on exit or process interruption that will umount all mounts that haven't
> already been unmounted.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Sorry, somehow I have missed this and next patch from the series.

For both of them Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

