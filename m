Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU7wp-0007dC-M5
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 18:39:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU7wn-0007cp-Im
	for grub-devel@gnu.org; Fri, 15 Aug 2008 18:39:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU7wm-0007cd-UP
	for grub-devel@gnu.org; Fri, 15 Aug 2008 18:39:05 -0400
Received: from [199.232.76.173] (port=59426 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU7wm-0007ca-S9
	for grub-devel@gnu.org; Fri, 15 Aug 2008 18:39:04 -0400
Received: from mta21.charter.net ([216.33.127.81]:36480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KU7wm-0004W1-H7
	for grub-devel@gnu.org; Fri, 15 Aug 2008 18:39:04 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080815223857.RJMJ9229.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 18:38:57 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080815223857.DRVW570.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 18:38:57 -0400
Message-ID: <48A6057C.6010704@isaac.cedarswampstudios.org>
Date: Fri, 15 Aug 2008 18:38:52 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218684975.8757.139.camel@localhost>
	<48A4589D.3040902@nic.fi>	<bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>	<20080814180005.GB5614@thorin>
	<1218749362.19647.20.camel@localhost>	<48A5AF50.2040906@nic.fi>
	<1218819798.2510.13.camel@localhost>	<48A5B96D.7040209@nic.fi>
	<1218823154.2510.23.camel@localhost>	<48A5CC71.3020508@nic.fi>
	<1218827894.2510.51.camel@localhost>
In-Reply-To: <1218827894.2510.51.camel@localhost>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Fri, 15 Aug 2008 22:39:05 -0000

my view of the "interface breakage" problem in this project:

Either the property of the kernel you're relying on is going 
to change, or it isn't; it doesn't/shouldn't have stable 
APIs, and it will change only if there's a reason for it to 
change.  So I think the best we can do is to document what 
code relies on what properties of the kernel.  Wherever's 
appropriate and will likely be noticed and kept up-to-date. 
for example:

if you rely on a property of the kernel, you should document 
it somewhere in the kernel, and document everyone 
(hopefully) who relies on that property; or the users could 
have some symbol in the source that you can search for.  It 
doesn't have to be a function that takes up any actual 
kernel disk-space.

a bit at a distance,
-Isaac



