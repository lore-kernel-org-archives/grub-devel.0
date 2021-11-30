Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ms65j-0001We-72
	for mharc-grub-devel@gnu.org; Tue, 30 Nov 2021 11:34:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms65h-0001Vs-6b
 for grub-devel@gnu.org; Tue, 30 Nov 2021 11:34:49 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52584)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ms65e-0003Ut-Ue
 for grub-devel@gnu.org; Tue, 30 Nov 2021 11:34:48 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53568 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2091809AbhK3QdT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 30 Nov 2021 17:33:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 30 Nov 2021 17:33:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 darren.kenny@oracle.com, ps@pks.im, phcoder@gmail.com
Subject: Re: [PATCH] Drop gnulib fix-base64.patch
Message-ID: <20211130163316.6cems6czanuwaunp@tomti.i.net-space.pl>
References: <20211028192227.351582-1-rharwood@redhat.com>
 <87wnkydgyk.fsf@dja-thinkpad.axtens.net>
 <jlgr1b6dfc8.fsf@redhat.com>
 <20211123172038.jnzcb23yq3llaefy@tomti.i.net-space.pl>
 <jlgczmp39k1.fsf@redhat.com>
 <20211125170904.j5ivye2atyb44rzm@tomti.i.net-space.pl>
 <jlgy2567dkl.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgy2567dkl.fsf@redhat.com>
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
X-List-Received-Date: Tue, 30 Nov 2021 16:34:49 -0000

On Mon, Nov 29, 2021 at 06:21:46PM -0500, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> > Yeah, but I think it would require major overhaul. Does not it? If yes
> > then maybe we should consider move to the Kconfig or something like
> > that.
>
> Perhaps, but please don't mistake me as volunteering for build system

I do not... I am not sure how you inferred I do.

> hacking - I'm mostly just here to upstream patches :)

Cool! I have just asked you to investigate how to improve your patch.
Currently I am not happy with it. I still hope you will send me some
proposals (I do not expect patches immediately; if you prefer just tell
me how do you want to fix the issue in better way). If I get them then
we can continue discussion...

Daniel

