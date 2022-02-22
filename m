Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMVE3-0007Z6-JS
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 08:29:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48510)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMVE0-0007X8-M3; Tue, 22 Feb 2022 08:29:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34756)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMVDu-0007O7-Ns; Tue, 22 Feb 2022 08:29:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58346 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2126966AbiBVN2k (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Tue, 22 Feb 2022 14:28:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Feb 2022 14:28:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: samuel.thibault@ens-lyon.org
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Add support for pci-arbiter and rumpdisk
Message-ID: <20220222132827.dgi63fp22oajzf5r@tomti.i.net-space.pl>
References: <20220220192303.irc52kqryt76txjf@begin>
 <20220221234903.danxqm7hr5xemtpk@begin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220221234903.danxqm7hr5xemtpk@begin>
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
X-List-Received-Date: Tue, 22 Feb 2022 13:29:06 -0000

On Tue, Feb 22, 2022 at 12:49:03AM +0100, Samuel Thibault wrote:
> Samuel Thibault, le dim. 20 févr. 2022 20:23:03 +0100, a ecrit:
> > This adds pci-arbiter and rumpdisk as bootstrap modules whenever they are
> > available.  This opens the path for fully-userland disk support.
>
> I forgot:
>
> Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

