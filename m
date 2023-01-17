Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pHq76-0000TE-2q
	for mharc-grub-devel@gnu.org; Tue, 17 Jan 2023 12:51:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pHq6w-0000JS-Tb
 for grub-devel@gnu.org; Tue, 17 Jan 2023 12:51:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pHq6v-0004I4-8E
 for grub-devel@gnu.org; Tue, 17 Jan 2023 12:51:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56396 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2172993AbjAQRqg (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Jan 2023 18:46:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Jan 2023 18:46:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] gentpl.py: Remove .interp section from .img files.
Message-ID: <20230117174633.ahpw4woodsxoydaw@tomti.i.net-space.pl>
References: <cover.1673596114.git.nvinson234@gmail.com>
 <afc217e8ce907a8a97bd407175d2ff782e8c5714.1673596114.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <afc217e8ce907a8a97bd407175d2ff782e8c5714.1673596114.git.nvinson234@gmail.com>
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
X-List-Received-Date: Tue, 17 Jan 2023 17:51:06 -0000

On Fri, Jan 13, 2023 at 02:56:35AM -0500, Nicholas Vinson wrote:
> Whn building .img files, a .interp section from the .image files will
> sometimes be copied into the .img file. This additional section pushes
> the .img file beyond the 512-byte limit and causes grub-install to fail
> to run for i386-pc platforms.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

