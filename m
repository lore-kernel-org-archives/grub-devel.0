Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVQKK-0003hC-Fo
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 14:55:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36809)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVQKA-0003Pa-PP
	for grub-devel@gnu.org; Wed, 02 Apr 2014 14:55:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVQK2-0002N0-VQ
	for grub-devel@gnu.org; Wed, 02 Apr 2014 14:55:46 -0400
Received: from e7.ny.us.ibm.com ([32.97.182.137]:44167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVQK2-0002Mt-Mh
	for grub-devel@gnu.org; Wed, 02 Apr 2014 14:55:38 -0400
Received: from /spool/local
	by e7.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Wed, 2 Apr 2014 14:55:38 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e7.ny.us.ibm.com (192.168.1.107) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 2 Apr 2014 14:55:36 -0400
Received: from b01cxnp22036.gho.pok.ibm.com (b01cxnp22036.gho.pok.ibm.com
	[9.57.198.26])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 64B4238C8045
	for <grub-devel@gnu.org>; Wed,  2 Apr 2014 14:55:36 -0400 (EDT)
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by b01cxnp22036.gho.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	s32ItahM8454412
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 18:55:36 GMT
Received: from d01av04.pok.ibm.com (localhost [127.0.0.1])
	by d01av04.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	s32ItZrW022158
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 14:55:36 -0400
Received: from ram.oc3035372033.ibm.com (dyn9050019135.mts.ibm.com
	[9.50.19.135] (may be forged))
	by d01av04.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s32ItVaG021710
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Wed, 2 Apr 2014 14:55:33 -0400
Date: Wed, 2 Apr 2014 11:55:30 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [RFC PATCH 11/23] Fix powerpc setjmp/longjmp 64bit issues
Message-ID: <20140402185530.GH29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-12-git-send-email-linuxram@us.ibm.com>
	<20140401212719.30c3d1f9@opensuse.site>
	<20140402170605.GD29218@ram.oc3035372033.ibm.com>
	<20140402211959.001bb882@opensuse.site>
	<20140402174834.GG29218@ram.oc3035372033.ibm.com>
	<20140402215654.05c67265@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140402215654.05c67265@opensuse.site>
User-Agent: Mutt/1.5.20 (2009-12-10)
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14040218-5806-0000-0000-00002480BDBC
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.137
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
X-List-Received-Date: Wed, 02 Apr 2014 18:55:55 -0000

On Wed, Apr 02, 2014 at 09:56:54PM +0400, Andrey Borzenkov wrote:
> В Wed, 2 Apr 2014 10:48:34 -0700
> Ram Pai <linuxram@us.ibm.com> пишет:
> 
> > On Wed, Apr 02, 2014 at 09:19:59PM +0400, Andrey Borzenkov wrote:
> > > В Wed, 2 Apr 2014 10:06:05 -0700
> > > Ram Pai <linuxram@us.ibm.com> пишет:
> > > 
> > > > On Tue, Apr 01, 2014 at 09:27:19PM +0400, Andrey Borzenkov wrote:
> > > > > В Wed, 26 Feb 2014 10:31:10 -0800
> > > > > Ram Pai <linuxram@us.ibm.com> пишет:
> > > > > 
> > > > > > From: Anton Blanchard <anton@samba.org>
> > > > > > 
> > > > > >  Fix powerpc setjmp/longjmp 64bit issues
> > > > > > 
> > > > > > Signed-off-by: Ram Pai <linuxram@us.ibm.com>
> > > > > > From:  Anton Blanchard <anton@samba.org>
> > > > > > ---
> > > > > >  grub-core/lib/powerpc/setjmp.S | 94 +++++++++++++++++++++++-------------------
> > > > > >  1 file changed, 52 insertions(+), 42 deletions(-)
> > > > > > 
> > > > > > diff --git a/grub-core/lib/powerpc/setjmp.S b/grub-core/lib/powerpc/setjmp.S
> > > > > > index 716b563..51fcae9 100644
> > > > > > --- a/grub-core/lib/powerpc/setjmp.S
> > > > > > +++ b/grub-core/lib/powerpc/setjmp.S
> > > > > > @@ -25,33 +25,43 @@ GRUB_MOD_LICENSE "GPLv3+"
> > > > > >  
> > > > > >  	.text
> > > > > >  
> > > > > > +#if defined( __powerpc64__ ) || defined( __powerpc64le__ )
> > > > > 
> > > > > Where is __powerpc64__ defined? Your previous patch adds only
> > > > > __powerpc64le__ and it does exist in current code as well?
> > > > 
> > > > It is already defined even prior to this patch series.
> > > 
> > > Where?
> > 
> > just checked. Looks like it is defined automatically by the compiler automatically when -m64 is
> > specified.
> > 
> 
> grub does not use -m64 on powerpc. Existing target is 32 bit.

Confirmed with our toolchain folks. the gcc compiler for LE targets
assumes -m64 by default. -m32 is not supported for LE target.

However, it does feel a little kludgy to have __powerpc64__ defined by
the compiler and __powerpc64le__ by my patches. Have to figure out a way
to clean it up.

RP


