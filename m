Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nP4Op-00064g-6e
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2022 10:26:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37882)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nP4On-00063v-Th
 for grub-devel@gnu.org; Tue, 01 Mar 2022 10:26:49 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41406)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nP4Om-0007bA-KZ
 for grub-devel@gnu.org; Tue, 01 Mar 2022 10:26:49 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41648 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2134475AbiCAP0j (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 1 Mar 2022 16:26:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 1 Mar 2022 16:26:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB development <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] commands/efi/lsefisystab: short text
 EFI_IMAGE_SECURITY_DATABASE_GUID
Message-ID: <20220301152637.q3tsqhg7zpyhaudi@tomti.i.net-space.pl>
References: <20220301111431.165734-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220301111431.165734-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Tue, 01 Mar 2022 15:26:50 -0000

On Tue, Mar 01, 2022 at 12:14:31PM +0100, Heinrich Schuchardt wrote:
> The EFI_IMAGE_SECURITY_DATABASE_GUID is used for the image execution
> information table (cf. UEFI specification 2.9, 32.5.3.1 Using The Image
> Execution Information Table).
>
> The lsefisystab command is used to display installed EFI configuration
> tables. Currently it only shows the GUID but not a short text for the
> table.
>
> Provide a short text for the EFI_IMAGE_SECURITY_DATABASE_GUID.
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

