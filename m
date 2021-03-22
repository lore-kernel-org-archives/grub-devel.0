Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOSLD-0006N7-QH
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 17:44:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51018)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lOSL8-0006Mq-Li
 for grub-devel@gnu.org; Mon, 22 Mar 2021 17:43:59 -0400
Received: from bedivere.hansenpartnership.com ([2607:fcd0:100:8a00::2]:33128)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lOSL2-00010K-IV
 for grub-devel@gnu.org; Mon, 22 Mar 2021 17:43:55 -0400
Received: from localhost (localhost [127.0.0.1])
 by bedivere.hansenpartnership.com (Postfix) with ESMTP id 4980E128014C;
 Mon, 22 Mar 2021 14:43:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1616449429;
 bh=RlFVxFMWFDsV1BBqsO3gnxl+2C12TVs/5u3J1lx5AwQ=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=bnP/A9JZGxtpLfLnjKpANaOlATJejbUA1M0rMTsFHM/nItcOf1j5lEmter/RvHqDQ
 bzrlM/n43HpoUX0byYiAfKSIW8Tvxst86OTxxwE7+BIy+EwbdJbLQbUivoduHCZuhE
 hwR0Tf9RhhD9sBVP+Zi/OKEMUafImDjkwa+v+up0=
Received: from bedivere.hansenpartnership.com ([127.0.0.1])
 by localhost (bedivere.hansenpartnership.com [127.0.0.1]) (amavisd-new,
 port 10024)
 with ESMTP id 6HTO0kf-7tfI; Mon, 22 Mar 2021 14:43:49 -0700 (PDT)
Received: from jarvis.int.hansenpartnership.com (unknown
 [IPv6:2601:600:8280:66d1::527])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by bedivere.hansenpartnership.com (Postfix) with ESMTPSA id CD17F128014A;
 Mon, 22 Mar 2021 14:43:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1616449429;
 bh=RlFVxFMWFDsV1BBqsO3gnxl+2C12TVs/5u3J1lx5AwQ=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=bnP/A9JZGxtpLfLnjKpANaOlATJejbUA1M0rMTsFHM/nItcOf1j5lEmter/RvHqDQ
 bzrlM/n43HpoUX0byYiAfKSIW8Tvxst86OTxxwE7+BIy+EwbdJbLQbUivoduHCZuhE
 hwR0Tf9RhhD9sBVP+Zi/OKEMUafImDjkwa+v+up0=
Message-ID: <7c8674ad3cb80f2ba5d5ed4a7ed7d180260fe9a8.camel@HansenPartnership.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Colin Watson
 <cjwatson@debian.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, mchang@suse.com, Marco A Benatto
 <mbenatto@redhat.com>, Javier Martinez Canillas <javierm@redhat.com>
Date: Mon, 22 Mar 2021 14:43:47 -0700
In-Reply-To: <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
 <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.34.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:fcd0:100:8a00::2;
 envelope-from=James.Bottomley@HansenPartnership.com;
 helo=bedivere.hansenpartnership.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 22 Mar 2021 21:43:59 -0000

On Mon, 2021-03-22 at 15:19 -0500, Glenn Washburn wrote:
> On Mon, 22 Mar 2021 16:16:26 +0000
> Colin Watson <cjwatson@debian.org> wrote:
> 
> > On Mon, Mar 22, 2021 at 04:20:00PM +0100, Daniel Kiper wrote:
> > > NAK for this patch and others "fixing" small MBR gaps. I am not
> > > going to deal with this kind of issues any longer because a few
> > > folks in the world cannot/do not want/... reinstall their
> > > systems. Sorry guys.
> > 
> > I'd just like to say that I think this is an unfortunate mistake,
> > and puts distributions in an invidious position.
> 
> Forgive my ignorance, this seems like a fairly simple patch. While I
> personally do not like maintaining patches just solely for myself, my
> understanding is that distros are quite accustomed to carrying
> patches for very long periods of time (indefinitely?). Is part of the
> push back because its onerous for distro/package maintainers? Or is
> this more a coming from a matter of principal?

The point of an open source upstream is to provide a code base from
which users can build things.  That's why most upstreams aren't simply
code dumps, but are buildable projects.  Since most users don't build
things any more, distributions serve as the build and delivery
mechanism for the majority.  This means that in an ideal world the
upstream and the distributions that package them have a synergistic
relationship.  Ideally any patch which is useful to more than one
distribution should be in the upstream,  so in the ideal model the
upstream serves as a communication and synchronization point for
distributions even if they serve greatly differing markets and open
discussion of these differences helps the upstream determine the best
form of any proposed change which often provides great synergy when a
common and agreed upon resolution is achieved because the distributions
are reflecting the needs of their users back into the upstream and the
upstream is, in turn, responding and refining the inputs.

In the real world, of course, there are a variety of dysfunctional
upstream to distro relationships for reasons as varied as philosophical
differences to personality clashes.  However, when the relationship
becomes dysfunctional it's usually the everyone (including the
upstream) who suffers.

James



