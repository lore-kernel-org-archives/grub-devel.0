Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZvKr-0001XR-WA
	for mharc-grub-devel@gnu.org; Wed, 08 Mar 2023 10:04:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pZvKq-0001X9-C1
 for grub-devel@gnu.org; Wed, 08 Mar 2023 10:04:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pZvKp-0001zt-1d
 for grub-devel@gnu.org; Wed, 08 Mar 2023 10:04:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55778 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2179863AbjCHPEE (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Mar 2023 16:04:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Mar 2023 16:04:02 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v3 07/10] grub-core/kern/efi: Remove redundant
 null-termination
Message-ID: <20230308150402.fkna4ipv6luw25ja@tomti.i.net-space.pl>
References: <20230302182045.810724-1-osteffen@redhat.com>
 <20230302182045.810724-8-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230302182045.810724-8-osteffen@redhat.com>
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
X-List-Received-Date: Wed, 08 Mar 2023 15:04:08 -0000

On Thu, Mar 02, 2023 at 07:20:42PM +0100, Oliver Steffen wrote:
> grub_calloc already initializes the buffer with \0, no

Nit, s/grub_calloc/grub_calloc()/...

> need to set the null-terminator at the end.

s/null-terminator/NUL-terminator/

>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

