Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXP8j-0002Df-JF
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2022 11:12:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47260)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXP8i-0002D6-MD
 for grub-devel@gnu.org; Thu, 24 Mar 2022 11:12:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39158)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXP8g-0000sR-Q9
 for grub-devel@gnu.org; Thu, 24 Mar 2022 11:12:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43906 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2133367AbiCXPMe (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Mar 2022 16:12:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Mar 2022 16:12:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 rharwood@redhat.com
Subject: Re: [PATCH 2/6] loader/i386/bsd: Initialize ptr variable in
 grub_bsd_add_meta()
Message-ID: <20220324151231.ktavw45mdheuev2h@tomti.i.net-space.pl>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-3-daniel.kiper@oracle.com>
 <c5c372da-85bf-4401-29ad-a06a36c4a914@molgen.mpg.de>
 <20220318142123.10b5a370@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220318142123.10b5a370@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 24 Mar 2022 15:12:40 -0000

On Fri, Mar 18, 2022 at 02:21:23PM -0500, Glenn Washburn wrote:
> On Fri, 18 Mar 2022 08:57:27 +0100
> Paul Menzel <pmenzel@molgen.mpg.de> wrote:
>
> > Dear Daniel,
> >
> >
> > Am 11.03.22 um 00:35 schrieb Daniel Kiper:
> > > Latest GCC may complain in that way:
> >
> > Just for the record, what is the latest GCC for you? 12?
>
> I reported this issue on Debian 11 GCC version 10.2.1[1].

Yeah, I could be more precise here.

> > >    In file included from ../include/grub/disk.h:31,
> > >                     from ../include/grub/file.h:26,
> > >                     from ../include/grub/loader.h:23,
> > >                     from loader/i386/bsd.c:19:
> > >    loader/i386/bsd.c: In function ‘grub_cmd_openbsd’:
> > >    ../include/grub/misc.h:71:10: error: ‘ptr’ may be used uninitialized in this function [-Werror=maybe-uninitialized]
> > >       71 |   return grub_memmove (dest, src, n);
> > >          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> > >    loader/i386/bsd.c:266:9: note: ‘ptr’ was declared here
> > >      266 |   void *ptr;
> > >          |         ^~~
> > >
> > > So, let's fix it by assigning NULL to ptr in grub_bsd_add_meta().
> > >
> > > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > ---
> > >   grub-core/loader/i386/bsd.c | 2 +-
> > >   1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
> > > index 5f3290ce1..346c4f14a 100644
> > > --- a/grub-core/loader/i386/bsd.c
> > > +++ b/grub-core/loader/i386/bsd.c
> > > @@ -263,7 +263,7 @@ grub_err_t
> > >   grub_bsd_add_meta (grub_uint32_t type, const void *data, grub_uint32_t len)
> > >   {
> > >     grub_err_t err;
> > > -  void *ptr;
> > > +  void *ptr = NULL;
> > >
> > >     err = grub_bsd_add_meta_ptr (type, &ptr, len);
> > >     if (err)
> >
> > It’s a bogus warning though, as `grub_bsd_add_meta_ptr()` return an
> > error when ptr wasn’t initialized yet, right?
>
> Yes, as far as I can tell this is bogus and noted that this seems to be
> a GCC issue[1]. I was only able to trigger this when using -O2, which
> seems odd to me.

<handwaving>
I think compiler is not able to infer any sensible relation between
grub_errno value and value returned from grub_malloc() because here
compiler sees only grub_malloc() prototype. So, that is why it complains
here. Of course we are smarter because we know how grub_malloc() works.
Or at least we think we know how it works... :-)
</handwaving>

Anyway, I think it is the simplest fix for this issue. Additionally, it
puts us on safe side if we wrongly assumed correct grub_malloc() behavior
in all cases...

Daniel

