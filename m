Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mOJpd-0007qx-U1
	for mharc-grub-devel@gnu.org; Thu, 09 Sep 2021 09:11:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37256)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mOJpZ-0007pW-BW
 for grub-devel@gnu.org; Thu, 09 Sep 2021 09:11:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34485)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mOJpV-0006TT-9m
 for grub-devel@gnu.org; Thu, 09 Sep 2021 09:11:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50238 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2111720AbhIINKu (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 9 Sep 2021 15:10:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 9 Sep 2021 15:10:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH v2] tests: Keep grub-fs-tester ziso9660 from failing for
 wrong reasons
Message-ID: <20210909131048.dikcbjywkqkigmyq@tomti.i.net-space.pl>
References: <20210908213452.10254-1-scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210908213452.10254-1-scdbackup@gmx.net>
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
X-List-Received-Date: Thu, 09 Sep 2021 13:11:07 -0000

On Wed, Sep 08, 2021 at 11:34:52PM +0200, Thomas Schmitt wrote:
> The test for the ability to decompress zisofs encoded files is supposed
> to fail due to the lack of this ability in GRUB. But it fails early with
>   xorriso : FAILURE : -volid: Text too long (1650 > 32)
> because "ziso9660" is not in the list of filesystems which accept at most
> 32 bytes in their FSLABEL.
> If this is fixed, the test returns false success because the xorriso run
> does not produce any zisofs compressed files. The problem is in the
> sequence of native xorriso commands used. The command -set_filter_r
> applies only to the files which are already inserted into the emerging
> ISO filesystem. In the current sequence no files have been inserted yet
> by command -add when the last of two -set_filter_r commands is executed.
> After this is corrected, xorriso refuses to work because the global
> settings of command -zisofs can be made only before command -set_filter_r
> has attached zisofs filters to the data files in the emerging ISO.
> Further: A bug in xorriso causes a false warning about FSLABEL being
> too long for Joliet. Shortcommings of Joliet cause warnings about
> symbolic links. Such warnings might distract from the actual reason why
> the test is expected to fail.
>
> So add "ziso9660" to the 32-byte FSLABEL list.
> Fix the xorriso run to produce compressed files which for now cause
> righteous failure of the test. Do this by removing a surplus group of
> -set_filter_r and -zisofs commands, by moving the other such group
> behind -add, and by swapping -set_filter_r and -zisofs.
> Remove the -as mkisofs options which produce a Joliet filesystem tree.
>
> Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for working on this!

Daniel

