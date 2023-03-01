Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXMFa-0000Bg-6g
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 08:12:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXMFY-0000BT-Ie
 for grub-devel@gnu.org; Wed, 01 Mar 2023 08:12:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXMFW-0000Xc-TV
 for grub-devel@gnu.org; Wed, 01 Mar 2023 08:12:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44474 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2169534AbjCANLt (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Mar 2023 14:11:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Mar 2023 14:11:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org,
 development@efficientek.com, dja@axtens.net,
 sudhakar@linux.ibm.com, nasastry@in.ibm.com, avnish@imap.linux.ibm.com
Subject: Re: [PATCH v4 0/6] Dynamic allocation of memory regions and IBM vTPM
 2.0
Message-ID: <20230301131146.ccynt63t5dzqkrzn@tomti.i.net-space.pl>
References: <20230206150325.3756840-1-stefanb@linux.ibm.com>
 <jlg1qm9brww.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlg1qm9brww.fsf@redhat.com>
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
X-List-Received-Date: Wed, 01 Mar 2023 13:12:04 -0000

On Tue, Feb 28, 2023 at 12:50:39PM -0500, Robbie Harwood wrote:
> Stefan Berger <stefanb@linux.ibm.com> writes:
>
> > Hello,
> >
> > This is an addition to the series sent from Daniel Axtens
> > (https://lists.gnu.org/archive/html/grub-devel/2022-04/msg00064.html).
> >
> > Patch 'ieee1275: request memory with ibm,client-architecture-support'
> > implements vectors 1-4 of client-architecture-support negotiation
> > However, during some tests, we found this can be a problem if:
> >
> > - we have more than 64 CPUs
> > - Hardware Management Console (HMC) is configured to minimum of CPUs >64 (for
> > example, min of 200 CPUs)
> > - Grub needs to request memory.
> >
> > If vector 5 is not implemented, Power Hypervisor will consider the default
> > value for vector 5 and 64 will bet set as the maximum  number of CPUs
> > supported by the OS, causing the machine to fail to init. Today we support
> > 256 CPUs (max) on Power, so we need to implement vector 5 and set the MAX
> > CPUs bits to this value.
> >
> > Add an IBM/ieee1275 vTPM 2.0 driver that requires the preceeding memory
> > patches due to the grub's TPM subsystem needing large chunks of memory for
> > hashing of files such as initrd and kernel.
> >
> >   Stefan
>
> For the series:
>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for doing this work!

Daniel

