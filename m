Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqVVl-0004HN-Vc
	for mharc-grub-devel@gnu.org; Wed, 23 Sep 2009 13:20:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqVVk-0004H9-Ie
	for grub-devel@gnu.org; Wed, 23 Sep 2009 13:20:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqVVf-0004G2-VQ
	for grub-devel@gnu.org; Wed, 23 Sep 2009 13:20:12 -0400
Received: from [199.232.76.173] (port=54791 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqVVf-0004Fp-Qv
	for grub-devel@gnu.org; Wed, 23 Sep 2009 13:20:07 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:38316)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MqVVf-0003ns-Hj
	for grub-devel@gnu.org; Wed, 23 Sep 2009 13:20:07 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MqVVe-0006vr-DI
	for grub-devel@gnu.org; Wed, 23 Sep 2009 17:20:06 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MqVVd-00047y-00; Wed, 23 Sep 2009 18:20:05 +0100
Date: Wed, 23 Sep 2009 18:20:04 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090923172004.GB13423@riva.ucam.org>
References: <20090915052012.GU13423@riva.ucam.org> <4AB88183.5030709@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AB88183.5030709@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Build info documentation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Sep 2009 17:20:12 -0000

On Tue, Sep 22, 2009 at 09:49:23AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Colin Watson wrote:
> > 	* configure.ac: Check for makeinfo.
> > 	* Makefile.in (MAKEINFO, INFOS, info_INFOS): New variables.
> > 	(MAINTAINER_CLEANFILES): Add $(INFOS), docs/stamp-vti, and
> > 	docs/version.texi.
> > 	(MOSTLYCLEANFILES): Add vti.tmp.
> > 	(docs/version.texi, docs/stamp-vti): Update automatically.
> 
> This part has broken external compile because in extern folder "docs"
> may not be present

Sorry about that. This should be fixed now.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


