Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNefX-0004xt-7u
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 11:04:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44768)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNefU-0004sm-7F
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:04:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNefP-0004FU-3s
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:04:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59435)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNefO-0004DN-OU
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:04:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1929764AbfJXPE3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2019 17:04:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2019 17:04:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hector Marco <hecmargi@upv.es>
Cc: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org,
 Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
Subject: Re: [PATCH] Fix security issue when reading username and password
Message-ID: <20191024150427.4tig22aqw6clbci5@tomti.i.net-space.pl>
References: <20191018123901.13945-1-javierm@redhat.com>
 <20191023101406.yrrlihinqlblkmyx@tomti.i.net-space.pl>
 <183c3cc5-cf99-ceae-49d7-a80834495221@upv.es>
 <d593ac91-b38f-b4b1-e8fe-50efbc7b2a3f@upv.es>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d593ac91-b38f-b4b1-e8fe-50efbc7b2a3f@upv.es>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 24 Oct 2019 15:04:54 -0000

Hi Hector,

On Thu, Oct 24, 2019 at 03:22:43PM +0100, Hector Marco wrote:
> Hello Daniel,
>
> Something went wrong in my last email, what I wanted to say is:
>
> The patch prevents that "cur_len" underflows. No negative values for
> "cur_len" so no way to underflow the "cur_len" variable and therefore no
> vulnerability.

First of all cur_len is unsigned. So, it does not get negative values at
all. Though even it was signed I cannot see where in the code it can get
negative value. Am I missing something?

Daniel

> Hector.
>
>
> On 24/10/2019 15:13, Hector Marco wrote:
> > Hello Daniel,
> >
> > The patch prevents that "cur_len" underflows. No negative values for
> > "cur_len" so way to underflow the "cur_len" variable and therefore
> >
> > I hope this helps,
> >
> > Hector.
> >
> >
> >
> > On 23/10/2019 11:14, Daniel Kiper wrote:
> >> On Fri, Oct 18, 2019 at 02:39:01PM +0200, Javier Martinez Canillas wrote:
> >>> From: Hector Marco-Gisbert <hecmargi@upv.es>
> >>>
> >>>   This patch fixes two integer underflows at:
> >>>     * grub-core/lib/crypto.c
> >>>     * grub-core/normal/auth.c
> >>>
> >>> Resolves: CVE-2015-8370
> >>>
> >>> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
> >>> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
> >>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> >>> ---
> >>>
> >>>  grub-core/lib/crypto.c  | 2 +-
> >>>  grub-core/normal/auth.c | 2 +-
> >>>  2 files changed, 2 insertions(+), 2 deletions(-)
> >>>
> >>> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
> >>> index ca334d5a40e..e6c78d16d39 100644
> >>> --- a/grub-core/lib/crypto.c
> >>> +++ b/grub-core/lib/crypto.c
> >>> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
> >>>  	  break;
> >>>  	}
> >>>
> >>> -      if (key == '\b')
> >>> +      if (key == '\b' && cur_len)
> >>>  	{
> >>>  	  if (cur_len)
> >>>  	    cur_len--;
> >>> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> >>> index 6be678c0de1..c35ce972473 100644
> >>> --- a/grub-core/normal/auth.c
> >>> +++ b/grub-core/normal/auth.c
> >>> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
> >>>  	  break;
> >>>  	}
> >>>
> >>> -      if (key == GRUB_TERM_BACKSPACE)
> >>> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
> >>>  	{
> >>>  	  if (cur_len)
> >>>  	    {
> >>
> >> TBH, I do not understand how this patch helps. It only delays continue
> >> execution to the next "if (!grub_isprint (key))" if cur_len == 0.
> >>
> >> Daniel

