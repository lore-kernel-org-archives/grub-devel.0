Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQtKj-0001dy-55
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 20:26:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQtKh-0001ah-0I
	for grub-devel@gnu.org; Wed, 06 Aug 2008 20:26:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQtKf-0001XV-ES
	for grub-devel@gnu.org; Wed, 06 Aug 2008 20:26:22 -0400
Received: from [199.232.76.173] (port=37445 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQtKf-0001XJ-2U
	for grub-devel@gnu.org; Wed, 06 Aug 2008 20:26:21 -0400
Received: from mta11.charter.net ([216.33.127.80]:54404)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KQtKe-0005CS-Pm
	for grub-devel@gnu.org; Wed, 06 Aug 2008 20:26:20 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080807002607.KRCQ20777.mta11.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Wed, 6 Aug 2008 20:26:07 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080807002607.WQIL570.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Wed, 6 Aug 2008 20:26:07 -0400
Message-ID: <489A4119.5080407@isaac.cedarswampstudios.org>
Date: Wed, 06 Aug 2008 20:26:01 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080805074229.3e5862c5@gibibit.com>	<20080805201403.GD1113@thorin>	<20080805135021.55c9a2e8@gibibit.com>
	<20080805215402.GA4756@thorin>
In-Reply-To: <20080805215402.GA4756@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH][RFC] gdb support in GRUB build system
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
X-List-Received-Date: Thu, 07 Aug 2008 00:26:23 -0000

>> In that case, should --enable-debug be the default, or --disable-debug?
> 
> I'd prefer to disable debug as default.  What do others think?

It only creates extra files in the build, unless something 
is done with them?  It's not the /boot or core.img getting 
expanded here.  Also, if users need debugging info, it's 
much more reliable to fall back on files of debugging 
symbols that are already generated and match the installed 
grub binary compile.  Or did I get confused?  I didn't think 
they were incredibly huge size files either, so I'd say 
enable them by default.

-Isaac


