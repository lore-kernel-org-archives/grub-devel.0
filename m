Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obQDV-0001Hw-6j
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 13:42:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obQDR-0001G4-HL
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:42:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33693)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obQDM-00005p-0X
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:42:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55734 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152572AbiIVRmN (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Sep 2022 19:42:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Sep 2022 19:42:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Li Gen <ligenlive@gmail.com>
Subject: Re: [PATCH] efi: Correct function prototype for register_key_notify
 method of grub_efi_simple_text_input_ex_interface
Message-ID: <20220922174211.nav3puhjiiccsizr@tomti.i.net-space.pl>
References: <20220825051216.127081-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220825051216.127081-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 22 Sep 2022 17:42:28 -0000

On Thu, Aug 25, 2022 at 12:12:17AM -0500, Glenn Washburn wrote:
> From: Li Gen <ligenlive@gmail.com>
>
> The register_key_notify() method should have an output parameter which is a
> pointer to the unique handle assigned to the registered notification.
>
> Signed-off-by: Li Gen <ligenlive@gmail.com>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

