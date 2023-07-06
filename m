Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHQIK-0008IE-6D
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 10:49:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qHQIH-0008GQ-5m
 for grub-devel@gnu.org; Thu, 06 Jul 2023 10:49:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qHQIF-0001hX-Fw
 for grub-devel@gnu.org; Thu, 06 Jul 2023 10:49:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53922 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2194015AbjGFOtM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Jul 2023 16:49:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Jul 2023 16:49:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org
Subject: Re: Next Arch Linux shim_lock error with latest grub.git
Message-ID: <20230706144911.lbmaoozufdlvwhry@tomti.i.net-space.pl>
References: <9275ee01-b369-82db-0cbb-c76e8d8d7005@googlemail.com>
 <20230706135320.xpp63vlo5msbidaq@tomti.i.net-space.pl>
 <a88e69aa-6742-85e3-6596-666a7524bae6@googlemail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a88e69aa-6742-85e3-6596-666a7524bae6@googlemail.com>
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
X-List-Received-Date: Thu, 06 Jul 2023 14:49:17 -0000

On Thu, Jul 06, 2023 at 04:17:34PM +0200, Tobias Powalowski via Grub-devel wrote:
> Am 06.07.23 um 15:53 schrieb Daniel Kiper:
> > This and [1] suggest problems with updating the GRUB modules.
> > The grub_is_shim_lock_enabled symbol is provided by the GRUB kernel.
> > If for some reason the GRUB kernel is downgraded but modules are not
> > then newer version of the linux.mod tries to call the function which
> > does not exist. Please double check Arch linux properly updates the GRUB
> > including the modules. In this case especially downgrades are prone to
> > errors.
> >
> > Daniel
> >
> > [1] https://www.reddit.com/r/archlinux/comments/14rlz7x/comment/jqtoio9/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
>
> Hi Daniel,
>
> thanks for clarification, so the issue is on the user's system and not a
> packaging bug.

Probably. If you could share with me a link to the binary/package which
fails I could double check all symbols are in place.

Daniel

