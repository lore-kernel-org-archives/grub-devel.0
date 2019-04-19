Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHRVY-00059H-HB
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 07:16:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hHRVV-0004zU-NP
	for grub-devel@gnu.org; Fri, 19 Apr 2019 07:16:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hHRM3-0006EI-RE
	for grub-devel@gnu.org; Fri, 19 Apr 2019 07:06:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51692)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hHRM1-00069G-Qj
	for grub-devel@gnu.org; Fri, 19 Apr 2019 07:06:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45800 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1904267AbfDSLGk (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 19 Apr 2019 13:06:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 19 Apr 2019 13:06:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nick Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Optimization calculation expression of FOR_MODULES(var)
Message-ID: <20190419110636.cqecpoy5jt5bhiks@tomti.i.net-space.pl>
References: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
	<706f503c-9c43-891d-6459-1954c8a4206a@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <706f503c-9c43-891d-6459-1954c8a4206a@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Apr 2019 11:16:38 -0000

On Thu, Apr 11, 2019 at 07:25:35AM -0700, Nick Vinson wrote:
> You cannot remove sizeof(A) from the expression, as doing so may cause
> the updated expression to compute a different answer.
>
> Consider ((H*)var)->size = 64, B = 32, and A = 64.
>
> In the original form, you have the expression (64 + 64 - 1) / 64 * 64 /
> 32 which equals 2.
> In your proposal, you have the expression (64 + 64 - 1) / 32 which equals 3.
>
> This could result in incorrect behavior later on.  If I were Daniel, I
> would want to see something that shows the change in behavior does not
> result in incorrect behavior.

I dived deeper into the issue. It looks that Nick is right. AIUI you
cannot cancel sizeof(A) due to specifics of C integer division. So,
I get back my RB and I am not going to apply this patch.

Daniel

> Regards,
> Nicholas Vinson
>
> On 4/11/19 1:39 AM, Milo Wenxiang Niu wrote:
> > From: Milo Wenxiang X Niu <printer.wx@aliyun.com>
> >
> > It's just to remove the common factor: "sizeof (grub_addr_t)"  from the numerator and denominator of the fractional expression of next var.
> > Let me explain it:
> > Shortly:
> > 	H: struct grub_module_header ;
> > 	B: grub_uint32_t ;
> > 	A: grub_addr_t;
> >
> > Thus, original expression can be expressed as:
> > 	var = (H *)((B*)var) + ( offset_exp ))
> > ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> >              (((H*)var)->size + sizeof(A) - 1)    sizeof(A)  |
> > offset_exp = --------------------------------- * ----------- |
> >                       sizeof(A)                   sizeof(B)  |
> > ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> > Remove the common factor "sizeof(A)" of fractional offset_exp, we got the result.
> > offset_exp_new = ((H*)->size + sizeof(A) - 1) / sizeof(B)
> > 			   = ((struct grub_module_header *) var)->size + sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)
> >
> > so:
> > var =(H *)(((B*)var) + ( (((H*)var)->size + sizeof(A) - 1) / sizeof(B) ))
> > That's what I do.
> >
> > Still, the new offset express is meaningfull:
> >     *numerator: ((struct grub_module_header *) var)->size + sizeof (grub_addr_t) -1)
> > 		it present the offset value united by byte.
> > 	*denominator: sizeof (grub_uint32_t)
> > 		it's means "struct grub_module_header" aligned by sizeof(grub_uint32_t)
> > ---
> >  include/grub/kernel.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> > index 133a37c..b257224 100644
> > --- a/include/grub/kernel.h
> > +++ b/include/grub/kernel.h
> > @@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);
> >    var && (grub_addr_t) var \
> >      < (grub_modbase + (((struct grub_module_info *) grub_modbase)->size));    \
> >    var = (struct grub_module_header *)					\
> > -    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)->size + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof (grub_addr_t) / sizeof (grub_uint32_t))))
> > +    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)->size + sizeof (grub_addr_t) - 1) / sizeof (grub_uint32_t))))
> >
> >  grub_addr_t grub_modules_get_end (void);

