Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oBFml-0002N2-Kf
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2022 09:18:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oBFme-0002HY-IH
 for grub-devel@gnu.org; Tue, 12 Jul 2022 09:18:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42192)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oBFmc-0005pS-O6
 for grub-devel@gnu.org; Tue, 12 Jul 2022 09:18:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44536 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2145843AbiGLNSZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Jul 2022 15:18:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Jul 2022 15:18:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v2 2/2] docs: Document efitextmode command
Message-ID: <20220712131822.xh37pyksunqzorxb@tomti.i.net-space.pl>
References: <cover.1652464320.git.development@efficientek.com>
 <23f019b89ff5d8073b99a7df77c03b496a5477d6.1652464320.git.development@efficientek.com>
 <20220705140104.bciz3xavchqhhzu3@tomti.i.net-space.pl>
 <20220708192951.37c69f0a@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220708192951.37c69f0a@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 12 Jul 2022 13:18:41 -0000

On Fri, Jul 08, 2022 at 07:29:51PM -0500, Glenn Washburn wrote:
> On Tue, 5 Jul 2022 16:01:04 +0200
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Fri, May 13, 2022 at 12:54:12PM -0500, Glenn Washburn wrote:
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> >
> > I think this patch should be merged with patch #1.
> >
> > > ---
> > >  docs/grub.texi | 26 ++++++++++++++++++++++++++
> > >  1 file changed, 26 insertions(+)
> > >
> > > diff --git a/docs/grub.texi b/docs/grub.texi
> > > index 5de94d062..178957096 100644
> > > --- a/docs/grub.texi
> > > +++ b/docs/grub.texi
> > > @@ -4049,6 +4049,7 @@ you forget a command, you can run the command @command{help}
> > >  * distrust::                    Remove a pubkey from trusted keys
> > >  * drivemap::                    Map a drive to another
> > >  * echo::                        Display a line of text
> > > +* efitextmode::                 Set/Get text output mode resolution
> > >  * eval::                        Evaluate agruments as GRUB commands
> > >  * export::                      Export an environment variable
> > >  * false::                       Do nothing, unsuccessfully
> > > @@ -4505,6 +4506,31 @@ character will print that character.
> > >  @end deffn
> > >
> > >
> > > +@node efitextmode
> > > +@subsection efitextmode
> > > +
> > > +@deffn Command efitextmode [min | max | mode_num]
> >
> > s/mode_num/<mode_num>/?
> >
> > After some thinking it seems to me this interface is not very convenient.
> > My guess is that the same mode may have different <mode_num> on
> > different implementations/platforms. I think EFI shell "mode" command
> > "col" "row" approach is more universal/reliable. Though I think it makes
> > sense to leave min and max as is...
>
> Hmm, not convenient for who? in what scenario? Its more convenient for
> someone at a grub prompt and wanting to set the mode (type less numbers
> and when switching between modes easier to go to the next higher or
> lower mode). It was more convenient for someone to remember which mode
> they wanted when they want to put it in a grub config, which can take a
> while because the OS generally needs to boot to edit the config.
>
> The only way I can see specifying cols and rows as convenient is for
> someone who wants to make sure that they are at a specific textmode
> resolution. But what is the use case for that? Its also convenient for
> someone reading a grub config file and wanting to know what resolution
> is being requested (which may not be the resolution you get, if its not
> supported). But again, who needs to do that? And this can be remedied
> by a comment in the config file if desired.

There is no guarantee the mode at index A is BxC across all machines.
So, if somebody wants mode BxC on every machine then they should have
a chance to specify it explicitly using "col" "row" arguments.

> How about keeping the mode number usage if one argument is supplied and
> adding the cols/rows usage when two numbers are supplied?

I am OK with it. However, please add a note to the docs saying nobody
can rely on that an index A corresponds to BxC mode on every machine or
something like that.

Daniel

