Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1phArO-0005jS-HE
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 11:03:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1phArL-0005jH-AS
 for grub-devel@gnu.org; Tue, 28 Mar 2023 11:03:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1phArJ-0006wp-Hu
 for grub-devel@gnu.org; Tue, 28 Mar 2023 11:03:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36588 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183379AbjC1PDf (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Mar 2023 17:03:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Mar 2023 17:03:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 brking@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, rharwood@redhat.com,
 mlewando@redhat.com, mchang@suse.com, msuchanek@suse.com
Subject: Re: [PATCH v2 2/2] ieee1275 : extended support in options vector5
Message-ID: <20230328150332.3ds2wflvwn3x4dry@tomti.i.net-space.pl>
References: <20230327065540.10927-1-avnish@linux.vnet.ibm.com>
 <20230327065540.10927-2-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230327065540.10927-2-avnish@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 28 Mar 2023 15:03:40 -0000

On Mon, Mar 27, 2023 at 12:25:40PM +0530, Avnish Chouhan wrote:
> This patch enables the multiple options in Options Vector5 which are
> required and solves the boot issue seen on some machines which are looking for these specific options.
>
> 1. LPAR : Client program supports logical partitioning and
>    associated hcall()s.
> 2. SPLPAR : Client program supports the Shared
>    Processor LPAR Option.

Ahhh... Here it is... I can add it to the patch #1 on you behalf before push...

> 3. DYN_RCON_MEM : Client program supports the
>    “ibm,dynamic-reconfiguration-memory” property and it may be
>    presented in the device tree.
> 4. LARGE_PAGES : Client supports pages larger than 4 KB.
> 5. DONATE_DCPU_CLS : Client supports donating dedicated processor cycles.
> 6. PCI_EXP : Client supports PCI Express implementations
>    utilizing Message Signaled Interrupts (MSIs).
>
> 7. CMOC : Enables the Cooperative Memory Over-commitment Option.
> 8. EXT_CMO : Enables the Extended Cooperative Memory Over-commit
>    Option.
>
> 9. ASSOC_REF : Enables “ibm,associativity” and
>    “ibm,associativity-reference-points” properties.
> 10. AFFINITY : Enables Platform Resource Reassignment Notification.
> 11. NUMA : Supports NUMA Distance Lookup Table Option.
>
> 12. HOTPLUG_INTRPT : Supports Hotplug Interrupts.
> 13. HPT_RESIZE : Enable Hash Page Table Resize Option.
>
> 14. MAX_CPU : Defines maximum number of CPUs supported.
>
> 15. PFO_HWRNG : Supports Random Number Generator.
> 16. PFO_HW_COMP : Supports Compression Engine.
> 17. PFO_ENCRYPT : Supports Encryption Engine.
>
> 18. SUB_PROCESSORS : Supports Sub-Processors.
>
> 19. DY_MEM_V2 : Client program supports the “ibm,dynamic-memory-v2” property in the
>     “ibm,dynamic-reconfiguration-memory” node and it may be presented in the device tree.
> 20. DRC_INFO : Client program supports the “ibm,drc-info” property definition and it may be
>     presented in the device tree.
>
> Signed-off-by: Avnish Chouhan <avnish@linux.vnet.ibm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

