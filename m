Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGdGo-0005nJ-WC
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 18:06:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdGl-0005i6-NK
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:06:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdGk-0004a3-QO
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:06:19 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:57720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TGdGk-0004Zz-KO
	for grub-devel@gnu.org; Tue, 25 Sep 2012 18:06:18 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1TGdGj-0001nL-6f; Tue, 25 Sep 2012 23:06:17 +0100
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1TGdGi-0004MQ-A6; Tue, 25 Sep 2012 23:06:16 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 957183E4510; 
	Tue, 25 Sep 2012 23:06:14 +0100 (BST)
Date: Tue, 25 Sep 2012 23:06:13 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Bug#688799: grub-common: grub-mknetdir does not need to be run
	by root -- move out of sbin?
Message-ID: <20120925220613.GA14917@riva.dynamic.greenend.org.uk>
References: <20120925180646.4941.35599.reportbug@stylus.lair.fifthhorseman.net>
	<20120925220431.GE29365@riva.dynamic.greenend.org.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120925220431.GE29365@riva.dynamic.greenend.org.uk>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
Cc: 688799-forwarded@bugs.debian.org,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>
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
X-List-Received-Date: Tue, 25 Sep 2012 22:06:20 -0000

On Tue, Sep 25, 2012 at 11:04:31PM +0100, Colin Watson wrote:
> It's a reasonable argument, yes.  If we do this, I think it should be
> upstream, as in the following patch.  What do folks on grub-devel think?

Oops, forgotten ChangeLog entry:

2012-09-25  Colin Watson  <cjwatson@ubuntu.com>

	* Makefile.util.def (grub-mknetdir): Move to $prefix/bin.

> === modified file 'Makefile.util.def'
> --- Makefile.util.def	2012-09-22 20:19:58 +0000
> +++ Makefile.util.def	2012-09-25 21:48:23 +0000
> @@ -487,8 +487,8 @@ script = {
>  };
>  
>  script = {
> -  mansection = 8;
> -  installdir = sbin;
> +  mansection = 1;
> +  installdir = bin;
>    name = grub-mknetdir;
>  
>    common = util/grub-mknetdir.in;

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

