Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVOcS-0007LX-07
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 13:06:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOcH-0006rj-0t
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:06:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOc9-0004Yw-5s
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:06:20 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:47343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WVOc9-0004Yo-0g
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:06:13 -0400
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Wed, 2 Apr 2014 13:06:12 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 2 Apr 2014 13:06:10 -0400
Received: from b01cxnp22033.gho.pok.ibm.com (b01cxnp22033.gho.pok.ibm.com
	[9.57.198.23])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 6282038C8046
	for <grub-devel@gnu.org>; Wed,  2 Apr 2014 13:06:10 -0400 (EDT)
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by b01cxnp22033.gho.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	s32H6A167799144
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 17:06:10 GMT
Received: from d01av01.pok.ibm.com (localhost [127.0.0.1])
	by d01av01.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	s32H69b2018816
	for <grub-devel@gnu.org>; Wed, 2 Apr 2014 13:06:10 -0400
Received: from ram.oc3035372033.ibm.com (dyn9050019135.mts.ibm.com
	[9.50.19.135] (may be forged))
	by d01av01.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s32H65Kp018563
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Wed, 2 Apr 2014 13:06:08 -0400
Date: Wed, 2 Apr 2014 10:06:05 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [RFC PATCH 11/23] Fix powerpc setjmp/longjmp 64bit issues
Message-ID: <20140402170605.GD29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-12-git-send-email-linuxram@us.ibm.com>
	<20140401212719.30c3d1f9@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140401212719.30c3d1f9@opensuse.site>
User-Agent: Mutt/1.5.20 (2009-12-10)
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14040217-0320-0000-0000-000002D5F384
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
X-List-Received-Date: Wed, 02 Apr 2014 17:06:29 -0000

On Tue, Apr 01, 2014 at 09:27:19PM +0400, Andrey Borzenkov wrote:
> В Wed, 26 Feb 2014 10:31:10 -0800
> Ram Pai <linuxram@us.ibm.com> пишет:
> 
> > From: Anton Blanchard <anton@samba.org>
> > 
> >  Fix powerpc setjmp/longjmp 64bit issues
> > 
> > Signed-off-by: Ram Pai <linuxram@us.ibm.com>
> > From:  Anton Blanchard <anton@samba.org>
> > ---
> >  grub-core/lib/powerpc/setjmp.S | 94 +++++++++++++++++++++++-------------------
> >  1 file changed, 52 insertions(+), 42 deletions(-)
> > 
> > diff --git a/grub-core/lib/powerpc/setjmp.S b/grub-core/lib/powerpc/setjmp.S
> > index 716b563..51fcae9 100644
> > --- a/grub-core/lib/powerpc/setjmp.S
> > +++ b/grub-core/lib/powerpc/setjmp.S
> > @@ -25,33 +25,43 @@ GRUB_MOD_LICENSE "GPLv3+"
> >  
> >  	.text
> >  
> > +#if defined( __powerpc64__ ) || defined( __powerpc64le__ )
> 
> Where is __powerpc64__ defined? Your previous patch adds only
> __powerpc64le__ and it does exist in current code as well?

It is already defined even prior to this patch series. in this
patch series i am just adding __powerpc64le__ .

-- 
Ram Pai


