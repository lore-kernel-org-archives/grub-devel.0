Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obPxq-0001JR-LX
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 13:26:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obPxi-0001HA-RJ
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:26:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33620)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obPxe-0007lZ-Mw
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:26:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55664 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155702AbiIVR0A (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Sep 2022 19:26:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Sep 2022 19:25:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB development <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] commands/efi/lsefisystab: Short text for
 EFI_CONFORMANCE_PROFILES_TABLE
Message-ID: <20220922172557.6aglngyfzenmfep7@tomti.i.net-space.pl>
References: <20220902125845.316505-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220902125845.316505-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Thu, 22 Sep 2022 17:26:12 -0000

On Fri, Sep 02, 2022 at 02:58:45PM +0200, Heinrich Schuchardt wrote:
> The EFI_CONFORMANCE_PROFILES_TABLE_GUID is used for a table of GUIDs for
> conformance profiles (cf. UEFI specification 2.10,
> 4.6.5 EFI_CONFORMANCE_PROFILE_TABLE).
>
> The lsefisystab command is used to display installed EFI configuration
> tables. Currently it only shows the GUID but not a short text for the
> table.
>
> Provide a short text for the EFI_CONFORMANCE_PROFILES_TABLE_GUID.
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

