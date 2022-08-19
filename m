Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP2qk-0006hR-V2
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 10:19:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP2qf-0006g8-QN
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:19:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53171)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP2qd-000291-L3
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:19:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2146709AbiHSOTk (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 Aug 2022 16:19:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 Aug 2022 16:19:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Alec Brown <alec.r.brown@oracle.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com
Subject: Re: [PATCH v2 0/5] Fix coverity bugs and add checks for elf values
 in grub-core
Message-ID: <20220819141938.f4asjawka23srkaz@tomti.i.net-space.pl>
References: <1660343149-8188-1-git-send-email-alec.r.brown@oracle.com>
 <m2fshx7roe.fsf@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2fshx7roe.fsf@oracle.com>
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
X-List-Received-Date: Fri, 19 Aug 2022 14:19:47 -0000

On Mon, Aug 15, 2022 at 11:00:01AM +0100, Darren Kenny wrote:
> Hi Alec,
>
> These changes look good to me,
>
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Alec, thank you for patiently working on this!

Daniel

