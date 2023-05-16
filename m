Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pyus7-0006Bs-C5
	for mharc-grub-devel@gnu.org; Tue, 16 May 2023 09:37:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyus5-0005wu-SM
 for grub-devel@gnu.org; Tue, 16 May 2023 09:37:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyus0-0001CR-Mi
 for grub-devel@gnu.org; Tue, 16 May 2023 09:37:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39802 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2189514AbjEPNhc (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 16 May 2023 15:37:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 16 May 2023 15:37:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Aaron Miller <aaronmiller@fb.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v5 02/20] net: read bracketed ipv6 addrs and port numbers
Message-ID: <20230516133731.u7nzfkj73xw6kqqu@tomti.i.net-space.pl>
References: <20230425150531.330881-1-rharwood@redhat.com>
 <20230425150531.330881-3-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230425150531.330881-3-rharwood@redhat.com>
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
X-List-Received-Date: Tue, 16 May 2023 13:37:46 -0000

On Tue, Apr 25, 2023 at 11:05:13AM -0400, Robbie Harwood wrote:
> Allow specifying port numbers for http and tftp paths and allow ipv6
> addresses to be recognized with brackets around them, which is required
> to specify a port number.
>
> Co-authored-by: Aaron Miller <aaronmiller@fb.com>
> Signed-off-by: Aaron Miller <aaronmiller@fb.com>
> Co-authored-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

