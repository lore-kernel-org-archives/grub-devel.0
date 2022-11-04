Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqwID-0005Sc-H8
	for mharc-grub-devel@gnu.org; Fri, 04 Nov 2022 08:59:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqwIB-0005S7-9q
 for grub-devel@gnu.org; Fri, 04 Nov 2022 08:59:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqwI9-0004jP-Lh
 for grub-devel@gnu.org; Fri, 04 Nov 2022 08:59:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43278 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2165393AbiKDM7U (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Nov 2022 13:59:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Nov 2022 13:59:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, javierm@redhat.com, phcoder@gmail.com, mchang@suse.com
Subject: Re: [PATCH v2 1/1] normal: Add paging instructions to interactive
 prompt
Message-ID: <20221104125918.7gvv34564d4rsqrq@tomti.i.net-space.pl>
References: <20221031193549.92061-1-rharwood@redhat.com>
 <20221031193549.92061-2-rharwood@redhat.com>
 <20221103155812.qyuryvjmp5bfqrh3@tomti.i.net-space.pl>
 <jlgk04bwvus.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgk04bwvus.fsf@redhat.com>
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
X-List-Received-Date: Fri, 04 Nov 2022 12:59:27 -0000

On Thu, Nov 03, 2022 at 05:50:51PM -0400, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
> > On Mon, Oct 31, 2022 at 03:35:49PM -0400, Robbie Harwood wrote:
> >> Conditionally add instructions for enabling paging to the prompt of
> >> interactive shells.  This is not an ideal solution, as ineractive users
> >> must always run a command in order to get the behavior they want, but it
> >> avoids problematic interactions between prompting and sourcing files.
> >>
> >> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> >> ---
> >>  grub-core/normal/main.c | 4 +++-
> >>  grub-core/normal/term.c | 6 ++++++
> >>  include/grub/normal.h   | 1 +
> >>  3 files changed, 10 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> >> index cb0e8e7fd2..d9d7c4ad28 100644
> >> --- a/grub-core/normal/main.c
> >> +++ b/grub-core/normal/main.c
> >> @@ -411,9 +411,11 @@ grub_normal_read_line_real (char **line, int cont, int nested)
> >>    if (cont)
> >>      /* TRANSLATORS: it's command line prompt.  */
> >>      prompt = _(">");
> >> -  else
> >> +  else if (grub_get_more())
> >>      /* TRANSLATORS: it's command line prompt.  */
> >>      prompt = _("grub>");
> >> +  else
> >> +    prompt = _("(enable paging with `set pager=1`) grub>");
> >
> > Do we really need to update prompt? Why do not print it once at the top
> > of the screen after entering into normal mode first time?
>
> My thinking was this: if a user enters the command prompt from the menu
> and types "help", then not only is it not paginated, but the
> instructions for enabling pagination have scrolled off the screen.

Why do not add instructions for enabling pagination at the end of "help"
command print out?

> Rereading I do see that you and Vladimir were after the initial blob,
> not the command line prompt.  I don't know if I agree that's
> sufficient... will think about it more, I guess.

OK...

Daniel

