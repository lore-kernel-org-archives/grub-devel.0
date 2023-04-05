Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pk5ZL-0002Lq-CD
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 12:01:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk5Yr-00029O-7y
 for grub-devel@gnu.org; Wed, 05 Apr 2023 12:00:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk5Yp-0002Fu-46
 for grub-devel@gnu.org; Wed, 05 Apr 2023 12:00:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53316 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2184167AbjDEQAe (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Apr 2023 18:00:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Apr 2023 18:00:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 avnish@linux.vnet.ibm.com, brking@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com
Subject: Re: [PATCH] grub-core/disk: Replace transform_sector function
Message-ID: <20230405160018.l3tddxpay72mpd4c@tomti.i.net-space.pl>
References: <20230403100917.11775-1-mchauras@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230403100917.11775-1-mchauras@linux.vnet.ibm.com>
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
X-List-Received-Date: Wed, 05 Apr 2023 16:00:54 -0000

On Mon, Apr 03, 2023 at 03:39:18PM +0530, Mukesh Kumar Chaurasiya wrote:
> transform_sector function is not very clear in what it's doing
> and confusing, grub already has a function which is doing the same
> thing in a very self explanatory way. i.e. grub_disk_to_native_sector
> So it's much better to use self explanatory one than transfor_sector
>
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

