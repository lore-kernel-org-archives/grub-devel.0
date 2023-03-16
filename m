Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pcpHI-0001OO-DS
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2023 11:12:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pcpHF-0001O5-Qn
 for grub-devel@gnu.org; Thu, 16 Mar 2023 11:12:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pcpHD-0003G9-Vb
 for grub-devel@gnu.org; Thu, 16 Mar 2023 11:12:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60544 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S82887AbjCPOzN (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Mar 2023 15:55:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Mar 2023 15:55:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Peter Jones <pjones@redhat.com>,
 Robbie Harwood <rharwood@redhat.com>, grub-devel@gnu.org
Subject: Re: [RFC PATCH] gdb: Add more support for debugging on EFI platforms
Message-ID: <20230316145511.wlwko3nmhwg37oxg@tomti.i.net-space.pl>
References: <20230227213526.2379718-1-development@efficientek.com>
 <jlgzg8lpm2z.fsf@redhat.com>
 <26ffb698-9dc5-405c-b916-5a84218f0fd2@uncooperative.org>
 <20230313122721.6tnkx4zmvxlwqr4e@tomti.i.net-space.pl>
 <f504d3d5-64a3-fa51-1abb-aba04a1c31e6@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f504d3d5-64a3-fa51-1abb-aba04a1c31e6@efficientek.com>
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
X-List-Received-Date: Thu, 16 Mar 2023 15:12:26 -0000

On Wed, Mar 15, 2023 at 03:11:05AM +0000, Glenn Washburn wrote:
> On 3/13/23 12:27, Daniel Kiper wrote:
> > On Fri, Mar 10, 2023 at 03:27:13PM -0500, Peter Jones wrote:
> > > On Thu, Mar 09, 2023 at 06:00:04PM -0500, Robbie Harwood wrote:
> > > > Glenn Washburn <development@efficientek.com> writes:
> > > > >   2. Why should the load command not be printed when secure boot is enabled?
> > > > >     * This was also requested by Daniel, I assume because of infomation leakage
> > > > >       that may be a security concern.
> > > >
> > > > I seem to have also missed Daniel's reply about this earlier, which was:
> > > >
> > > > > > I think leaking info about the GRUB image addresses on the Secure
> > > > > > Boot enabled systems is not the best idea. Or do you think having
> > > > > > this feature enabled by default overweight potential dangers coming
> > > > > > from its misuse?
> > > >
> > > > I don't know how these could help an attacker.  They'd need access to
> > > > console out to retrieve the values, and some way to send input... and
> > > > that's basically physical presence: at the very least, if they have
> > > > those, I imagine they'd just edit the menu entries, or drop to the grub
> > > > shell.
> > >
> > > I'd like to also point out that we currently don't have anything like
> > > ASLR in the pre-boot space, nor much hope of meaningfully getting it,
> > > and typically have an identity memory mapped.  So, a serious attacker
> > > can take a workflow like:
> > >
> > > 1) make a rough guess what kind of system they're attacking - vendor,
> > >     product line, minimum memory size, etc.
> > > 2) get two or three similar machines on ebay
> > > 3) build a certificate chain that's got the exact same topology and cert
> > >     sizes as the real one
> > > 4) enroll that the normal way
> > > 5) rebuild the grub binary with the "should we print this line" test
> > >     inverted, so it's literally 1 bit different (i.e. jz -> jnz)
> > > 6) sign it
> > > 7) watch the load patterns on each of those machines and build a pretty
> > >     simple model for candidate addresses
> > > 8) try them all when trying to exploit whatever bug they've found,
> > >     either on individual attempts or possibly multiple at once if
> > >     they're clever
> > >
> > > If they're also using the shotgun method of identifying targets - i.e.
> > > they've already used some other technique to get root on a bunch of
> > > machines and now they're trying to escalate however many they can to
> > > have Secure Boot breakouts - they're going to have a fair degree of
> > > success with this method, and hiding the addresses will be an incredibly
> > > minor speed bump for them.
> > >
> > > I think worrying about exposing load addresses on the console with open
> > > source firmware and no ASLR is not worth the trouble.
> >
> > Good points! I was thinking about using lsefimmap to leak info about
> > memory usage. Of course this does not directly shows you GRUB memory
> > allocations but it is enough to infer them by comparison of lists of
> > memory regions with and without the GRUB. So, taking into account above
> > it looks printing the GRUB load address does not give potential attacker
> > much advantage and we can print the load address unconditionally. Until
> > I do not hear otherwise...
>
> Ok, so I'm understanding that I can move the printing of the gdb command out
> of the !secureboot condition and have it always print. I'm also

Modulo silent boot... I hope Robbie help us to define how exactly it
should work.

> understanding that I should not disable the gdbinfo command in lockdown
> mode, correct?

Yep!

Daniel

