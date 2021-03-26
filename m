Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lPrTK-0005vQ-3N
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2021 14:46:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPrTI-0005su-Hf
 for grub-devel@gnu.org; Fri, 26 Mar 2021 14:46:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44058)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPrTG-0003XT-Lu
 for grub-devel@gnu.org; Fri, 26 Mar 2021 14:46:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55150 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098322AbhCZSnT (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Mar 2021 19:43:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Mar 2021 19:43:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Sergei Trofimovich <slyfox@gentoo.org>,
 debian-ia64 <debian-ia64@lists.debian.org>
Subject: Re: GRUB error: unknown filesystem on ia64
Message-ID: <20210326184315.awfdlparysi3hqii@tomti.i.net-space.pl>
References: <c71dabe0-797f-b9bf-72e9-743099923be8@physik.fu-berlin.de>
 <20210326180133.z5qjvtwt7loxvuqt@tomti.i.net-space.pl>
 <db423fc8-2cfd-4485-eff5-a3b725223294@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <db423fc8-2cfd-4485-eff5-a3b725223294@physik.fu-berlin.de>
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
X-List-Received-Date: Fri, 26 Mar 2021 18:46:12 -0000

On Fri, Mar 26, 2021 at 07:28:37PM +0100, John Paul Adrian Glaubitz wrote:
> Hi Daniel!
>
> On 3/26/21 7:01 PM, Daniel Kiper wrote:
> >> I have not bisected the issue yet, but maybe anyone has got any idea?
> >
> > May I ask you to do a bisect for us?
>
> The issue was introduced by this patch as discussed here [1]:
>
> From: Peter Jones <pjones@redhat.com>
>
> Add a init_pe_section() helper function to setup PE sections. This makes
> the code simpler and easier to read.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> The address pointing to the modules within the GRUB core.img no longer matches
> the actual position of the modules. Hence, GRUB can't load the built-in modules
> anymore.

Ahhh... OK, great. So, only one bug to fix... :-)

Daniel

