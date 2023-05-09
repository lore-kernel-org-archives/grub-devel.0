Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pwOGd-0007bj-3K
	for mharc-grub-devel@gnu.org; Tue, 09 May 2023 10:24:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwOGb-0007bZ-Ls
 for grub-devel@gnu.org; Tue, 09 May 2023 10:24:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwOGa-0004qk-6z
 for grub-devel@gnu.org; Tue, 09 May 2023 10:24:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36296 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183835AbjEIOYd (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 9 May 2023 16:24:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 9 May 2023 16:24:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/3] dns: simplify error handling of recv_hook()
 function
Message-ID: <20230509142429.5mx4w3z3i5yqyh2w@tomti.i.net-space.pl>
References: <20230503102131.59126-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230503102131.59126-1-rmetrich@redhat.com>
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
X-List-Received-Date: Tue, 09 May 2023 14:24:37 -0000

On Wed, May 03, 2023 at 12:21:29PM +0200, Renaud Métrich wrote:
> Signed-off-by: Renaud Métrich <rmetrich@redhat.com>

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

