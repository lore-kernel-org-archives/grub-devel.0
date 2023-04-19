Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppADZ-0002fu-IY
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2023 11:59:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ppADT-0002ei-PE
 for grub-devel@gnu.org; Wed, 19 Apr 2023 11:59:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ppADH-0005vK-LO
 for grub-devel@gnu.org; Wed, 19 Apr 2023 11:59:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45528 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2185792AbjDSP7L (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Apr 2023 17:59:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Apr 2023 17:59:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 01/19] Revert "net/http: Allow use of non-standard
 TCP/IP ports"
Message-ID: <20230419155909.eii5dnetlgs32isv@tomti.i.net-space.pl>
References: <20230109233045.85477-1-rharwood@redhat.com>
 <20230109233045.85477-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230109233045.85477-2-rharwood@redhat.com>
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
X-List-Received-Date: Wed, 19 Apr 2023 15:59:36 -0000

On Mon, Jan 09, 2023 at 06:30:27PM -0500, Robbie Harwood wrote:
> This reverts commit ac8a37dda0eabdd80506bebe4fb9a5a9fd227935.

Please explain why we need to revert this patch.

Daniel

