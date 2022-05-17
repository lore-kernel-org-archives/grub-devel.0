Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nqz9v-0005cv-B8
	for mharc-grub-devel@gnu.org; Tue, 17 May 2022 11:30:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43682)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nqz9u-0005bW-EY
 for grub-devel@gnu.org; Tue, 17 May 2022 11:30:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33597)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nqz9q-00026u-PL
 for grub-devel@gnu.org; Tue, 17 May 2022 11:30:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51366 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2111785AbiEQPal (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 May 2022 17:30:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 May 2022 17:30:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: xxc3ncoredxx@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] util/grub.d/linux: Improve initramfs detection
Message-ID: <20220517153039.4ez3i4inx4hmomsp@tomti.i.net-space.pl>
References: <YnCryLGrCVYFZt1v@dj3ntoo>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YnCryLGrCVYFZt1v@dj3ntoo>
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
X-List-Received-Date: Tue, 17 May 2022 15:30:50 -0000

On Mon, May 02, 2022 at 11:12:56PM -0500, Oskari Pirhonen wrote:
> Add detection for initramfs of the form *.img.old. For example, Gentoo's
> sys-kernel/genkernel installs it as initramfs-*.img and moves any
> existing one to initramfs-*.img.old.
>
> Apply the same scheme to initrd-*.img and initrd-*.gz files for
> consistency.
>
> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

