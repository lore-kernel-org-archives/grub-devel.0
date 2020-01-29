Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iwmjU-0001RL-7I
	for mharc-grub-devel@gnu.org; Wed, 29 Jan 2020 07:46:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37923)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iwmjR-0001Qx-If
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:46:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iwmjQ-0005uW-K2
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:46:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41467)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iwmjP-0005sK-TF
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:46:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57672 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1834829AbgA2Mm7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Jan 2020 13:42:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Jan 2020 13:42:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Robert Marshall <rmarshall@redhat.com>
Subject: Re: [PATCH v6 5/5] docs: Update info with grub.cfg netboot selection
 order
Message-ID: <20200129124257.4hlraxebpdctgz6d@tomti.i.net-space.pl>
References: <20200122110157.1062269-1-javierm@redhat.com>
 <20200122110157.1062269-6-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200122110157.1062269-6-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 29 Jan 2020 12:46:10 -0000

On Wed, Jan 22, 2020 at 12:01:56PM +0100, Javier Martinez Canillas wrote:
> From: Robert Marshall <rmarshall@redhat.com>
>
> Add documentation to the GRUB manual that specifies the order netboot
> clients use to select a GRUB configuration file.
>
> Also explain that the feature is enabled by default but can be disabled
> by setting the 'feature_net_search_cfg' environment variable to 'n' in
> an embedded configuration file.
>
> Signed-off-by: Robert Marshall <rmarshall@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

