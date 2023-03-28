Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1phAm1-0004nI-DK
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 10:58:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1phAlz-0004mx-9j
 for grub-devel@gnu.org; Tue, 28 Mar 2023 10:58:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1phAlx-0005Z2-QE
 for grub-devel@gnu.org; Tue, 28 Mar 2023 10:58:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36512 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183360AbjC1O6C (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Mar 2023 16:58:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Mar 2023 16:57:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com,
 brking@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, rharwood@redhat.com,
 mlewando@redhat.com, mchang@suse.com, msuchanek@suse.com
Subject: Re: [PATCH v2 1/2] ieee1275 : Converting plain numbers to constants
 in Vec5
Message-ID: <20230328145756.3krt6pjdlvwu3b5m@tomti.i.net-space.pl>
References: <20230327065540.10927-1-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230327065540.10927-1-avnish@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 28 Mar 2023 14:58:07 -0000

On Mon, Mar 27, 2023 at 12:25:39PM +0530, Avnish Chouhan wrote:
> This patch converts the plain numbers used in Vec5 properties to
> constants.
>
> 1. LPAR : Client program supports logical partitioning and
>    associated hcall()s.
> 2. SPLPAR : Client program supports the Shared

"the Shared" what? Something seems missing here...

> 3. CMO : Enables the Cooperative Memory Over-commitment Option.
> 4. MAX_CPU : Defines maximum number of CPUs supported.
>
> Signed-off-by: Avnish Chouhan <avnish@linux.vnet.ibm.com>

If you fix the issue mentioned above you can add
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

