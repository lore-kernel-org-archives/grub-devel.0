Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFgk2-0006TC-IV
	for mharc-grub-devel@gnu.org; Thu, 03 Feb 2022 13:21:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39970)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFgk0-0006Lx-9M
 for grub-devel@gnu.org; Thu, 03 Feb 2022 13:21:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45563)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nFgjy-0004yt-Rm
 for grub-devel@gnu.org; Thu, 03 Feb 2022 13:21:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54786 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2129726AbiBCSVn (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Feb 2022 19:21:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Feb 2022 19:21:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB development <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] efi: correct struct grub_efi_boot_services
Message-ID: <20220203182141.5m4qxextkoqtfyci@tomti.i.net-space.pl>
References: <20220122102754.87791-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220122102754.87791-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Thu, 03 Feb 2022 18:21:57 -0000

On Sat, Jan 22, 2022 at 11:27:54AM +0100, Heinrich Schuchardt wrote:
> The UEFI specification defines that the EFI_BOOT_SERVICES.Exit(() service
> may return EFI_SUCCESS or EFI_INVALID_PARAMETER. So it cannot be
> __attribute__((noreturn)).
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

