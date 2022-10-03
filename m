Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofMrq-0004Zw-SF
	for mharc-grub-devel@gnu.org; Mon, 03 Oct 2022 10:56:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofMrm-0004XN-GK
 for grub-devel@gnu.org; Mon, 03 Oct 2022 10:56:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56941)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofMrk-0004dV-Gp
 for grub-devel@gnu.org; Mon, 03 Oct 2022 10:56:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47762 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2160133AbiJCO4P (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 3 Oct 2022 16:56:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 3 Oct 2022 16:56:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Li Gen <ligenlive@gmail.com>
Subject: Re: [PATCH] cmp: Only return success when both files have the same
 contents
Message-ID: <20221003145613.lb4b7xl3s7wnjii6@tomti.i.net-space.pl>
References: <20220826005629.360450-1-development@efficientek.com>
 <20220929140059.uzmyupoezwx7vdkd@tomti.i.net-space.pl>
 <20221001004450.0429cf7c@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221001004450.0429cf7c@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Mon, 03 Oct 2022 14:56:23 -0000

On Sat, Oct 01, 2022 at 12:44:50AM -0500, Glenn Washburn wrote:
> On Thu, 29 Sep 2022 16:00:59 +0200
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Thu, Aug 25, 2022 at 07:56:29PM -0500, Glenn Washburn wrote:
> > > From: Li Gen <ligenlive@gmail.com>
> > >
> > > This allows the cmp command to be used in GRUB scripts to conditionally
> > > run commands based on whether two files are the same.
> > >
> > > Signed-off-by: Li Gen <ligenlive@gmail.com>
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  grub-core/commands/cmp.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/commands/cmp.c b/grub-core/commands/cmp.c
> > > index e9c3b25d34..e1665cf27b 100644
> > > --- a/grub-core/commands/cmp.c
> > > +++ b/grub-core/commands/cmp.c
> > > @@ -38,6 +38,7 @@ grub_cmd_cmp (grub_command_t cmd __attribute__ ((unused)),
> > >    grub_file_t file2 = 0;
> > >    char *buf1 = 0;
> > >    char *buf2 = 0;
> > > +  grub_err_t err = GRUB_ERR_TEST_FAILURE;
> > >
> > >    if (argc != 2)
> > >      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected"));
> > > @@ -91,6 +92,7 @@ grub_cmd_cmp (grub_command_t cmd __attribute__ ((unused)),
> > >
> > >        /* TRANSLATORS: it's always exactly 2 files.  */
> > >        grub_printf_ (N_("The files are identical.\n"));
> >
> > I think we should add a quite option to not switch video mode if it is
> > not needed. And these new cmp features should be mentioned in doc.
>
> To adding a quiet mode, I completely agree and thought about adding it.
> I decided against it in this patch because it didn't seem related. I
> might get around to doing it, but it could be a while. What do you
> think about having instead a verbose mode, and the default being quiet?

Yeah, I thought about it too. Go for it!.

> Since doing some logic based on cmp output should not really be
> happening, I don't think this should be a problem, only might cause
> some people not to see expected output.

Yep, but I do not expect many users of cmp command right now...

> As for a documentation update, agreed. I try to find some time this
> week to submit a v2 adding the documentation.

Cool! Thanks!

Daniel

