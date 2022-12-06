Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2ZtB-0001Bb-RE
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 10:29:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2Zt9-00019s-W6
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:29:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2Zt7-0001HS-T9
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:29:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54600 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2165471AbiLFP3h (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 6 Dec 2022 16:29:37 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 6 Dec 2022 16:29:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "t.feng via Grub-devel" <grub-devel@gnu.org>
Cc: "t.feng" <fengtao40@huawei.com>, daniel.kiper@oracle.com,
 yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH V3 0/4] bash-completion:fix shellcheck error and warning
Message-ID: <20221206152934.v2nfevgzpgvtqnlf@tomti.i.net-space.pl>
References: <20221206134931.818205-1-fengtao40@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221206134931.818205-1-fengtao40@huawei.com>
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
X-List-Received-Date: Tue, 06 Dec 2022 15:29:44 -0000

On Tue, Dec 06, 2022 at 09:49:27PM +0800, t.feng via Grub-devel wrote:
> Hi,
> The patch set fix some warning and error in grub-completion.bash.in.
> And shellcheck also provides 'info' and 'style' level check, i think
> grub do not need to modify.
>
> shellcheck -s bash -S warning grub-completion.bash.in
>
> shellcheck:https://github.com/koalaman/shellcheck
>
> V3:
>   change functions variables as local
>
> V2:
>   split warnings patches
>   fix error '"'
>
> ************************
>
> t.feng (4):
>   bash-completion:fix shellcheck error
>   bash-completion:fix shellcheck SC2207-Warning
>   bash-completion:fix shellcheck SC2155-Warning
>   bash-completion:disable shellcheck SC2120-Warning

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

