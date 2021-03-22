Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOQru-0005f0-5w
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 16:09:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57876)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cjwatson@debian.org>)
 id 1lOQrs-0005cd-Pe
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:09:40 -0400
Received: from b-painless.mh.aa.net.uk ([2001:8b0:0:30::52]:37739)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cjwatson@debian.org>)
 id 1lOQrr-0001lS-0u
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:09:40 -0400
Received: from
 f.b.1.7.2.1.e.f.f.f.a.c.5.0.a.6.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
 ([2001:8b0:bff2:eb14:6a05:caff:fe12:71bf] helo=riva.pelham.vpn.ucam.org)
 by painless-b.tch.aa.net.uk with esmtps
 (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.92)
 (envelope-from <cjwatson@debian.org>)
 id 1lOQrp-0005ik-QJ; Mon, 22 Mar 2021 20:09:37 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
 by riva.pelham.vpn.ucam.org with esmtp (Exim 4.92)
 (envelope-from <cjwatson@debian.org>)
 id 1lOQrb-0004QH-9Z; Mon, 22 Mar 2021 20:09:23 +0000
Date: Mon, 22 Mar 2021 20:09:23 +0000
From: Colin Watson <cjwatson@debian.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: mchang@suse.com, grub-devel@gnu.org, Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210322200923.GA16275@riva.ucam.org>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210322161626.GN26923@riva.ucam.org>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: none client-ip=2001:8b0:0:30::52;
 envelope-from=cjwatson@debian.org; helo=b-painless.mh.aa.net.uk
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 22 Mar 2021 20:09:41 -0000

On Mon, Mar 22, 2021 at 04:16:26PM +0000, Colin Watson wrote:
> On Mon, Mar 22, 2021 at 04:20:00PM +0100, Daniel Kiper wrote:
> > NAK for this patch and others "fixing" small MBR gaps. I am not going to
> > deal with this kind of issues any longer because a few folks in the
> > world cannot/do not want/... reinstall their systems. Sorry guys.
> 
> I'd just like to say that I think this is an unfortunate mistake, and
> puts distributions in an invidious position.

Additionally, it doesn't make sense to use this argument to nack
https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00271.html,
which merely makes error messages consistent across the codebase; I
might well have done that sort of cleanup on general principles.
Similarly, are you really going to refuse
https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00278.html
merely because applying it would reduce the image size on i386-pc?  (I
could understand if the argument were "let's remove that code entirely
rather than ifdeffing it out ...)

A blanket nack policy for this sort of thing just doesn't seem to make
any logical sense.

-- 
Colin Watson (he/him)                              [cjwatson@debian.org]

