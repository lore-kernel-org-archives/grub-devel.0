Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYqpq-0007F9-V5
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 08:50:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYqpp-0007Dy-J7
 for grub-devel@gnu.org; Wed, 13 May 2020 08:50:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38866)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYqpo-0000RT-Uy
 for grub-devel@gnu.org; Wed, 13 May 2020 08:50:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54610 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S392078AbgEMMuB (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 14:50:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 14:49:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jacob Kroon <jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] docs/grub: Support for probing partition UUID on MSDOS
 disks
Message-ID: <20200513124956.ezoo4ceanjknv2qc@tomti.i.net-space.pl>
References: <20200513090437.225936-1-jacob.kroon@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200513090437.225936-1-jacob.kroon@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 08:38:22
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 May 2020 12:50:05 -0000

On Wed, May 13, 2020 at 11:04:37AM +0200, Jacob Kroon wrote:
> Support was implemented in commit
>
> c7cb11b2198a07098143ecc67b19497ba25df28f

Next time please provide commit subject too. E.g. commit c7cb11b21
(probe: Support probing for msdos PARTUUID).

> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>

...otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

