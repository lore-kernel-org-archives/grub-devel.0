Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVOZS-0003aW-JJ
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 13:03:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40884)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOZI-0003Zb-Er
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:03:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOZ7-0003MY-PH
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:03:16 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:46645)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOZ7-0003MT-Kk
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:03:05 -0400
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Wed, 2 Apr 2014 13:03:04 -0400
Received: from d01dlp02.pok.ibm.com (9.56.250.167)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 2 Apr 2014 13:03:02 -0400
Received: from b01cxnp22036.gho.pok.ibm.com (b01cxnp22036.gho.pok.ibm.com
	[9.57.198.26])
	by d01dlp02.pok.ibm.com (Postfix) with ESMTP id E518C6E8040
	for <grub-devel@gnu.org>; Wed,  2 Apr 2014 13:02:54 -0400 (EDT)
Received: from d01av02.pok.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by b01cxnp22036.gho.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	s32H30QB9699730
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 17:03:00 GMT
Received: from d01av02.pok.ibm.com (localhost [127.0.0.1])
	by d01av02.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	s32H2xTh011121
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 13:03:00 -0400
Received: from ram.oc3035372033.ibm.com (dyn9050019135.mts.ibm.com
	[9.50.19.135] (may be forged))
	by d01av02.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s32H2um3010871
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Wed, 2 Apr 2014 13:02:59 -0400
Date: Wed, 2 Apr 2014 10:02:56 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [RFC PATCH 08/23] Add powerpc64 types
Message-ID: <20140402170256.GB29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-9-git-send-email-linuxram@us.ibm.com>
	<20140401211503.37824ba0@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140401211503.37824ba0@opensuse.site>
User-Agent: Mutt/1.5.20 (2009-12-10)
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14040217-0320-0000-0000-000002D5F236
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.138
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	tlfalcon@linux.vnet.ibm.com, tbberry@us.ibm.com,
	anton@au1.ibm.com, tonyb@au1.ibm.com, Anton Blanchard <anton@samba.org>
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
X-List-Received-Date: Wed, 02 Apr 2014 17:03:24 -0000

On Tue, Apr 01, 2014 at 09:15:03PM +0400, Andrey Borzenkov wrote:
> В Wed, 26 Feb 2014 10:31:07 -0800
> Ram Pai <linuxram@us.ibm.com> пишет:
> 
> > From: Anton Blanchard <anton@samba.org>
> > 
> >  Add powerpc64 types
> > 
> > Signed-off-by: Ram Pai <linuxram@us.ibm.com>
> > From: Anton Blanchard <anton@samba.org>
> > ---
> >  include/grub/powerpc/types.h | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> > 
> > diff --git a/include/grub/powerpc/types.h b/include/grub/powerpc/types.h
> > index a098ae6..7a2fc6b 100644
> > --- a/include/grub/powerpc/types.h
> > +++ b/include/grub/powerpc/types.h
> > @@ -19,11 +19,19 @@
> >  #ifndef GRUB_TYPES_CPU_HEADER
> >  #define GRUB_TYPES_CPU_HEADER	1
> >  
> > +#ifdef __powerpc64le__
> > +/* The size of void *.  */
> > +#define GRUB_TARGET_SIZEOF_VOID_P	8
> > +
> > +/* The size of long.  */
> > +#define GRUB_TARGET_SIZEOF_LONG		8
> > +#else
> >  /* The size of void *.  */
> >  #define GRUB_TARGET_SIZEOF_VOID_P	4
> >  
> >  /* The size of long.  */
> >  #define GRUB_TARGET_SIZEOF_LONG		4
> > +#endif
> >  
> >  /* powerpc is big-endian.  */
> >  #define GRUB_TARGET_WORDS_BIGENDIAN	1
> 
> This sure can't be right on LE platform?


I have it updated later in the patch series. I think
it is better to merge that patch with this one.


BTW:  I have a new patch series, which simplifies the build,
and takes out lot of duplication. Will send that out soon.


Thanks,

-- 
Ram Pai


