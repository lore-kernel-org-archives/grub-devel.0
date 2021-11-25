Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mqIFI-0005IS-2B
	for mharc-grub-devel@gnu.org; Thu, 25 Nov 2021 12:09:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45276)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqIFG-0005Hi-Nh
 for grub-devel@gnu.org; Thu, 25 Nov 2021 12:09:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45453)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqIFE-0000aD-K1
 for grub-devel@gnu.org; Thu, 25 Nov 2021 12:09:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45782 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2117460AbhKYRJG (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Nov 2021 18:09:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Nov 2021 18:09:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 darren.kenny@oracle.com, ps@pks.im, phcoder@gmail.com
Subject: Re: [PATCH] Drop gnulib fix-base64.patch
Message-ID: <20211125170904.j5ivye2atyb44rzm@tomti.i.net-space.pl>
References: <20211028192227.351582-1-rharwood@redhat.com>
 <87wnkydgyk.fsf@dja-thinkpad.axtens.net>
 <jlgr1b6dfc8.fsf@redhat.com>
 <20211123172038.jnzcb23yq3llaefy@tomti.i.net-space.pl>
 <jlgczmp39k1.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgczmp39k1.fsf@redhat.com>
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
X-List-Received-Date: Thu, 25 Nov 2021 17:09:14 -0000

On Wed, Nov 24, 2021 at 09:36:14AM -0500, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> > CC-ing Daren, Patrick and Vladimir...
> >
> > When I started looking at this issue I realized we have bigger problem
> > here than lack of _GL_ATTRIBUTE_CONST definition. In general all _GL_*
> > constants land in config-util.h.in and finally in config-util.h. It
> > does not make a lot of sense because config-util.h is not included
> > when you build GRUB core. Instead it is included when you build GRUB
> > utils. Huh!  AFAICT this means the gnulib is deprived of all its
> > specific constants.  I am not sure how it worked at all in so
> > far. Anyway, I think we have to fix it properly.
> >
> > Robbie, may I ask you to talk to gnulib folks and ask them how we
> > should solve this problem? Please CC all folks CC-ed in this email.
>
> I'm not opposed to getting gnulib's opinion, but don't we already know
> what they suggest from
> https://lists.gnu.org/archive/html/bug-gnulib/2021-11/msg00009.html
> (i.e., run configure twice)?

Yeah, but I think it would require major overhaul. Does not it? If yes
then maybe we should consider move to the Kconfig or something like that.

> (Though if other folks on CC want to provide more input on
> https://lists.gnu.org/archive/html/bug-gnulib/2021-11/msg00028.html that
> would be helpful.)

Yeah, that would be perfect.

Daniel

