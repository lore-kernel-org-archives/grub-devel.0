Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pwivO-0006av-6R
	for mharc-grub-devel@gnu.org; Wed, 10 May 2023 08:28:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwivN-0006ab-1n
 for grub-devel@gnu.org; Wed, 10 May 2023 08:28:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pwivL-0000m7-8l
 for grub-devel@gnu.org; Wed, 10 May 2023 08:28:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48938 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188682AbjEJM2A (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 10 May 2023 14:28:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 10 May 2023 14:27:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 brking@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, rharwood@redhat.com, mlewando@redhat.com
Subject: Re: [PATCH 0/6] NVMeoFC support on Grub
Message-ID: <20230510122759.kx74elty5ylqatxd@tomti.i.net-space.pl>
References: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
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
X-List-Received-Date: Wed, 10 May 2023 12:28:05 -0000

On Mon, May 08, 2023 at 07:28:34PM +0530, Avnish Chouhan wrote:
> This patch series adds support of NVMeoFC on grub. It consists of six
> patches.
>
> Patch 1/6 (0001-ieee1275-powerpc-implements-fibre-channel-discovery-.patch):
> grub-ofpathname doesn't work with fibre channel because there is no
> function currently implemented for it.
> This patch enables it by prividing a function that looks for the port
> name, building the entire path for OF devices.
>
> Patch 2/6(0002-ieee1275-powerpc-enables-device-mapper-discovery.patch):
> This patch enables the device mapper discovery on ofpath.c. Currently,
> when we are dealing with a device like /dev/dm-* the ofpath returns null
> since there is no function implemented to handle this case.
> This patch implements a function that will look into /sys/block/dm-*
> devices and search recursively inside slaves directory to find the root
> disk.
>
> Patch 3/6(0003-ieee1275-implement-FCP-methods-for-WWPN-and-LUNs.patch):
> This patch enables the fcp-targets and fcp-luns methods which are
> responsible to get WWPNs and LUNs for fibre channel devices.
> Those methods are specially necessary if the boot directory and grub
> installation are in different FCP disks, allowing the dev_iterate()
> to find the WWPNs and LUNs when called by searchfs.uuid tool.
>
> Patch 4/6(0004-change-partition-parser.patch):
> Usually grub will parse the PFW arguments by searching for the first occurence of the character ':'.
> However, we can have this char more than once on NQN.
> This patch changes the logic to find the last occurence of this char so we can get the proper values
> for NVMeoFC
>
> Patch 5/6(0005-ieee1275-add-support-for-NVMeoFC.patch):
> This patch implements the functions to scan and discovery of NVMeoFC.
>
> Patch 6/6(0006-ieee1275-ofpath-enable-NVMeoF-logical-device-transla.patch):
> This patch add code to enable the translation of logical devices to the of NVMeoFC paths.

We are nearing to the code freeze and I am stopping getting new features
which were not approved/reviewed by the GRUB maintainers earlier. So,
please do not except any reviews from me in the following weeks. Though
I will certainly will take a look at the series after the GRUB release...

Daniel

