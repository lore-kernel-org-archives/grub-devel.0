Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WW8Dm-0005xI-7Q
	for mharc-grub-devel@gnu.org; Fri, 04 Apr 2014 13:48:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WW8Dc-0005wF-3p
	for grub-devel@gnu.org; Fri, 04 Apr 2014 13:48:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WW8DS-0002NK-Ug
	for grub-devel@gnu.org; Fri, 04 Apr 2014 13:47:56 -0400
Received: from e32.co.us.ibm.com ([32.97.110.150]:41185)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WW8DS-0002Mv-My
	for grub-devel@gnu.org; Fri, 04 Apr 2014 13:47:46 -0400
Received: from /spool/local
	by e32.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Fri, 4 Apr 2014 11:47:42 -0600
Received: from d03dlp02.boulder.ibm.com (9.17.202.178)
	by e32.co.us.ibm.com (192.168.1.132) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 4 Apr 2014 11:47:40 -0600
Received: from b03cxnp08025.gho.boulder.ibm.com
	(b03cxnp08025.gho.boulder.ibm.com [9.17.130.17])
	by d03dlp02.boulder.ibm.com (Postfix) with ESMTP id 161C53E40044
	for <grub-devel@gnu.org>; Fri,  4 Apr 2014 11:47:40 -0600 (MDT)
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by b03cxnp08025.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s34Hle7r41549942
	for <grub-devel@gnu.org>; Fri, 4 Apr 2014 19:47:40 +0200
Received: from d03av02.boulder.ibm.com (localhost [127.0.0.1])
	by d03av02.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP
	id s34HldTl029628
	for <grub-devel@gnu.org>; Fri, 4 Apr 2014 11:47:39 -0600
Received: from ram.oc3035372033.ibm.com (dyn9050019135.mts.ibm.com
	[9.50.19.135] (may be forged))
	by d03av02.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s34HlZJk029467
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES128-SHA bits=128 verify=NO);
	Fri, 4 Apr 2014 11:47:38 -0600
Date: Fri, 4 Apr 2014 10:47:35 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
Message-ID: <20140404174735.GB16534@ram.oc3035372033.ibm.com>
References: <20140401214945.209b4894@opensuse.site>
	<533B1FF2.9040503@gmail.com>
	<20140403173336.GA16534@ram.oc3035372033.ibm.com>
	<20140403215356.1b953172@opensuse.site>
	<20140403183705.GK29218@ram.oc3035372033.ibm.com>
	<20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
	<20140404062851.1228cd3b@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20140404062851.1228cd3b@opensuse.site>
User-Agent: Mutt/1.5.20 (2009-12-10)
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14040417-0928-0000-0000-00000100C2BA
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 32.97.110.150
Cc: phcoder@gmail.com, pfsmorigo@br.ibm.com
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
X-List-Received-Date: Fri, 04 Apr 2014 17:48:05 -0000

On Fri, Apr 04, 2014 at 06:28:51AM +0400, Andrey Borzenkov wrote:
> В Thu, 3 Apr 2014 13:32:22 -0700
> Ram Pai <linuxram@us.ibm.com> пишет:
> 
> > 
> > They generate a 32bit BE grub binary  on a LE system?  No. I dont think
> > so. Because the cross-compile tool chain is not enabled do so.
> > 
> 
> bor@opensuse:/tmp/binaries> file usr/bin/grub2-mkimage
> usr/bin/grub2-mkimage: ELF 64-bit LSB executable, 64-bit PowerPC or cisco 7500, version 1 (SYSV), dynamically linked (uses shared libs), for GNU/Linux 3.0.0, BuildID[sha1]=4a9b7759e1c41a2b2de9f4d33bc179186bf04f8f, stripped
> bor@opensuse:/tmp/binaries> file usr/lib/grub2/powerpc-ieee1275/kernel.exec
> usr/lib/grub2/powerpc-ieee1275/kernel.exec: ELF 32-bit MSB executable, PowerPC or cisco 4500, version 1 (SYSV), statically linked, not stripped
> bor@opensuse:/tmp/binaries> 

I know Dinar had attempted and abondoned the work, because it did not work for him.

As of now that thing is not there anymore...if you look at openSUSE:Factory:PowerPC/grub2
RP


