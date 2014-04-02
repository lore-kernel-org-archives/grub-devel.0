Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVOpi-0006w1-HH
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2014 13:20:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45555)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVOpc-0006rg-62
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:20:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVOpW-0000qw-BK
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:20:08 -0400
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:62552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVOpW-0000nF-3C
	for grub-devel@gnu.org; Wed, 02 Apr 2014 13:20:02 -0400
Received: by mail-lb0-f180.google.com with SMTP id 10so417333lbg.39
	for <grub-devel@gnu.org>; Wed, 02 Apr 2014 10:20:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=fEoKClO4Pr5WktF4ksz5xNtsu3ELzH/21kDY0yqJB/M=;
	b=r5ZOUp75e0v3EEQKcv1qgZUqS065tQdDMh0svb3stVASLZgqwsX7aalIinCySfmG4o
	93RrVd6tDxB0QaZDzoZo8gxyd6BXjXxC6jQpuSmBFqeyhuTVbVgcBeFSY4JLPERswHGz
	8vmTAdlGfNk5zJkfVOvSNCPYR/k4lN46u2CXHdupvOoSlfaGK3QQbUdJouVGG5Jws7i6
	5fEjyB64ibXEJgpw86I74MYdG+e+TajHGEEjdv3MCU5OMTZUjzmhgOmdM08tIqwS+WCq
	oeD4Dynj9bG8otp/u3xwKZ24QEBJPrMqEy+jm3BfiiGVi4/PrTQIxymXA5Igef2lKWsi
	8EtQ==
X-Received: by 10.112.39.97 with SMTP id o1mr766844lbk.38.1396459200889;
	Wed, 02 Apr 2014 10:20:00 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id oy7sm1773952lbb.16.2014.04.02.10.19.59
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 02 Apr 2014 10:20:00 -0700 (PDT)
Date: Wed, 2 Apr 2014 21:19:59 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Ram Pai <linuxram@us.ibm.com>
Subject: Re: [RFC PATCH 11/23] Fix powerpc setjmp/longjmp 64bit issues
Message-ID: <20140402211959.001bb882@opensuse.site>
In-Reply-To: <20140402170605.GD29218@ram.oc3035372033.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-12-git-send-email-linuxram@us.ibm.com>
	<20140401212719.30c3d1f9@opensuse.site>
	<20140402170605.GD29218@ram.oc3035372033.ibm.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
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
X-List-Received-Date: Wed, 02 Apr 2014 17:20:13 -0000

В Wed, 2 Apr 2014 10:06:05 -0700
Ram Pai <linuxram@us.ibm.com> пишет:

> On Tue, Apr 01, 2014 at 09:27:19PM +0400, Andrey Borzenkov wrote:
> > В Wed, 26 Feb 2014 10:31:10 -0800
> > Ram Pai <linuxram@us.ibm.com> пишет:
> > 
> > > From: Anton Blanchard <anton@samba.org>
> > > 
> > >  Fix powerpc setjmp/longjmp 64bit issues
> > > 
> > > Signed-off-by: Ram Pai <linuxram@us.ibm.com>
> > > From:  Anton Blanchard <anton@samba.org>
> > > ---
> > >  grub-core/lib/powerpc/setjmp.S | 94 +++++++++++++++++++++++-------------------
> > >  1 file changed, 52 insertions(+), 42 deletions(-)
> > > 
> > > diff --git a/grub-core/lib/powerpc/setjmp.S b/grub-core/lib/powerpc/setjmp.S
> > > index 716b563..51fcae9 100644
> > > --- a/grub-core/lib/powerpc/setjmp.S
> > > +++ b/grub-core/lib/powerpc/setjmp.S
> > > @@ -25,33 +25,43 @@ GRUB_MOD_LICENSE "GPLv3+"
> > >  
> > >  	.text
> > >  
> > > +#if defined( __powerpc64__ ) || defined( __powerpc64le__ )
> > 
> > Where is __powerpc64__ defined? Your previous patch adds only
> > __powerpc64le__ and it does exist in current code as well?
> 
> It is already defined even prior to this patch series.

Where?

bor@opensuse:~/src/grub> grep -rw __powerpc64__ .
bor@opensuse:~/src/grub> 


> in this
> patch series i am just adding __powerpc64le__ .
> 


