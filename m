Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pyurW-0005VF-UG
	for mharc-grub-devel@gnu.org; Tue, 16 May 2023 09:37:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyurS-0005UY-Vx
 for grub-devel@gnu.org; Tue, 16 May 2023 09:37:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyurR-0000yC-FA
 for grub-devel@gnu.org; Tue, 16 May 2023 09:37:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39798 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2189492AbjEPNhD (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 16 May 2023 15:37:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 16 May 2023 15:37:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 01/20] Revert "net/http: Allow use of non-standard
 TCP/IP ports"
Message-ID: <20230516133701.5zrfbqqxmngfqphq@tomti.i.net-space.pl>
References: <20230425150531.330881-1-rharwood@redhat.com>
 <20230425150531.330881-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230425150531.330881-2-rharwood@redhat.com>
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
X-List-Received-Date: Tue, 16 May 2023 13:37:07 -0000

On Tue, Apr 25, 2023 at 11:05:12AM -0400, Robbie Harwood wrote:
> The notation introduced in ac8a37dda0eabdd80506bebe4fb9a5a9fd227935
> ("net/http: Allow use of non-standard TCP/IP ports") contradicts that
> used in downstream distributions including Fedora, RHEL, Debian, Ubuntu,
> and others.  Revert it and apply the downstream notation (which was
> originally proposed to grub in 2016).
>
> This reverts commit ac8a37dda0eabdd80506bebe4fb9a5a9fd227935.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

