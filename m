Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z2t4E-0000bo-Oq
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2015 23:22:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50529)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1Z2t4C-0000bh-NF
	for grub-devel@gnu.org; Wed, 10 Jun 2015 23:22:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1Z2t47-0008SG-IN
	for grub-devel@gnu.org; Wed, 10 Jun 2015 23:22:08 -0400
Received: from victor.provo.novell.com ([137.65.250.26]:34125
	helo=prv3-mh.provo.novell.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1Z2t47-0008Rx-BS
	for grub-devel@gnu.org; Wed, 10 Jun 2015 23:22:03 -0400
Received: from linux-dsax.tai.apac.novell.com
	(prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by prv3-mh.provo.novell.com with ESMTP (TLS encrypted);
	Wed, 10 Jun 2015 21:21:46 -0600
Date: Thu, 11 Jun 2015 11:13:01 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Support menuentry options in simple configuration interface
Message-ID: <20150611031301.GB26646@linux-dsax.tai.apac.novell.com>
References: <1432626794-18469-1-git-send-email-mchang@suse.com>
	<20150530103906.60110e8c@opensuse.site>
	<20150601033549.GA7379@linux-dsax.tai.apac.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150601033549.GA7379@linux-dsax.tai.apac.novell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.26
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Jun 2015 03:22:10 -0000

On Mon, Jun 01, 2015 at 11:35:49AM +0800, Michael Chang wrote:
> On Sat, May 30, 2015 at 10:39:06AM +0300, Andrei Borzenkov wrote:
> > В Tue, 26 May 2015 15:53:14 +0800
> > Michael Chang <mchang@suse.com> пишет:
> > 
> > > This patch provides settings in simple configuration interface that can set
> > > common options to menuentry. One of the use cases is specifying the security
> > > settings thus it won't be overwritten by grub-mkconfig. For eg.
> > > 
> > > GRUB_MENU_ENTRY_OPTION_LINUX="--unrestricted"
> > > GRUB_MENU_ENTRY_OPTION_OSPROBER="--users user1"
> > > 
> > 
> > I'm not sure. I actually feel like configurations that need detailed
> > per user authorizations simply do not fit into simplistic
> > grub-mkconfig. Next someone will miss per-menuentry user list.
> 
> Thanks for comment. I'm also not sure as per menu entry options not fit
> well with global options context provided by simple interface. But from
> my understanding, generic options settings maybe more welcome from
> upstream POV, so that's why I send it here as RFC patch. :)
> 
> > 
> > Most common request is really to allow menu boot while restricting
> > command line, so I think that adding support for this to grub-mkconfig
> > would be fine. 
> 
> Yes. We have quite many users request the password protection to work
> the same way as legacy grub, that is actually what --unrestricted could
> provide them, but they need to manually patch grub scripts to keep their
> settings persist as currently distribution tools have no way to
> integrate it by lacking of inteface in simple config. We can extend that
> on our own, of course, but it seems better to coordinated on upstream if
> possible.
> 
> How do you think proposed option like this ?
> 
>   GRUB_UNRESTRICTED_MENU_ENTRY="true"

Hi Andrei,

Do you have any comment on the new setting? I am absolutely happy to
work on the patch if it's the way to go.

If not, do you have any other recommends or be it a down-stream settings
is more feasible here ?

Thanks,
Michael
> 
> to have generated menu-entry with --unrestricted options set?
> 
> > Otherwise something more detailed should really be left
> > to distribution specific tools or manual creation of grub.cfg.
> 
> Agreed.
> 
> Thanks,
> Michael
> 
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

