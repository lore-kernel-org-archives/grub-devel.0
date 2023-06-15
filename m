Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9vGQ-0003UN-Pa
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 18:16:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vincent@cojot.name>)
 id 1q9vGP-0003UF-Td
 for grub-devel@gnu.org; Thu, 15 Jun 2023 18:16:21 -0400
Received: from relay5-d.mail.gandi.net ([217.70.183.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vincent@cojot.name>)
 id 1q9vGO-0008Nf-4e
 for grub-devel@gnu.org; Thu, 15 Jun 2023 18:16:21 -0400
Received: from daltigoth.lasthome.solace.krynn (unknown [74.15.124.135])
 by relay.mail.gandi.net (Postfix) with ESMTPSA id C72DB1C0002
 for <grub-devel@gnu.org>; Thu, 15 Jun 2023 22:16:15 +0000 (UTC)
Date: Thu, 15 Jun 2023 18:16:07 -0400 (EDT)
From: vincent@cojot.name
To: grub-devel@gnu.org
Subject: GRUB 2.02 and APFS filesystems causing boot-time issue
Message-ID: <17244732-1d2b-f508-09ef-45f95257dcb3@cojot.name>
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset=US-ASCII
Received-SPF: pass client-ip=217.70.183.197; envelope-from=vincent@cojot.name;
 helo=relay5-d.mail.gandi.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Thu, 15 Jun 2023 22:16:22 -0000


Hi all,

I'm new to this list and I hope it's the right place to ask for help..

I'd like to better understand how to rebuild grubx64.efi from 
upstream source so I could give a try at fixing the issue I've come 
across:

https://bugzilla.redhat.com/show_bug.cgi?id=1524685

https://savannah.gnu.org/bugs/?64304

Long story short: the simple presence of an APFS filesystem on any disk in 
an x86_64 system makes GRUB spit out errors (as if multiple disks were 
unreadable). The machine still boots fine (after pressing 'q') but the 
process requires human intervention on every reboot.

The machine in question is a Mac Pro (Later 2013) but at this point I'm 
pretty sure it's a software problem since changing the partition type of 
the APFS partition to something else makes GRUB happy again.

This system uses UEFI and the Linux boot entry shows this:

[root@neraka ~]# efibootmgr -v|grep shim
Boot0000* Red Hat Enterprise Linux 
HD(2,GPT,d36bfc93-9920-4346-9c56-bd7c57bdb0bb,0x1000,0x3f800)/File(\EFI\redhat\shimx64.efi)

Is my interpretation of the issue correct? Something causes GRUB to get 
confused when it probes/enumerates the partition and it fails in 
shimx64.efi (a signed grubx64.efi rebuild)

Since shimx64.efi is a signed binary which would not possible for me to 
rebuild, am I correct to think that I instead want to boot grubx64.efi an 
learn how to rebuild it (with efibootmgr it would be easy to add another 
entry pointing to that binary and try to boot from it).

I would love to have a few pointers, Thank you. (I've done some 'C' and 
'ASM' in my past lives so I hope that will be enough... ) :)

Thank you for your consideration,

Vincent

