Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lhi3s-0002cU-4Y
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2009 06:22:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lhi3p-0002an-8Y
	for grub-devel@gnu.org; Thu, 12 Mar 2009 06:22:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lhi3l-0002ab-Vb
	for grub-devel@gnu.org; Thu, 12 Mar 2009 06:22:43 -0400
Received: from [199.232.76.173] (port=50516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lhi3l-0002aY-Q6
	for grub-devel@gnu.org; Thu, 12 Mar 2009 06:22:41 -0400
Received: from ironport-smtp02.maxnet.net.nz ([123.100.71.102]:31237)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1Lhi3k-0006h2-Np
	for grub-devel@gnu.org; Thu, 12 Mar 2009 06:22:41 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAJ9/uEnAqAJa/2dsb2JhbADSSYQNBmE
X-IronPort-AV: E=Sophos;i="4.38,350,1233486000"; d="scan'208";a="117571931"
Received: from smtp01.maxnet.net.nz ([123.100.71.110])
	by ironport-smtp02.maxnet.net.nz with ESMTP; 12 Mar 2009 23:22:32 +1300
Received: from [192.168.2.90] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp01.maxnet.net.nz (Postfix) with ESMTPA id DD8AEA3B84
	for <grub-devel@gnu.org>; Thu, 12 Mar 2009 23:22:32 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090311231632.w672x2v9c4g8owsg-cebfxv@webmail.spamcop.net>
References: <1236731686.9908.22.camel@localhost.localdomain>
	<1236744273.27368.7.camel@mj>
	<1236815560.8320.78.camel@localhost.localdomain>
	<20090311231632.w672x2v9c4g8owsg-cebfxv@webmail.spamcop.net>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Thu, 12 Mar 2009 23:22:32 +1300
Message-Id: <1236853352.8320.99.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Search command.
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
X-List-Received-Date: Thu, 12 Mar 2009 10:22:45 -0000

On Wed, 2009-03-11 at 23:16 -0400, Pavel Roskin wrote:
> Quoting "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>:
> 
> > Nope, as above, because we cannot set Prefix to include the device
> > programmatically, as soon as you've changed your root, you can no longer
> > load modules or use commands.
> 
> You can preload all the modules you need with insmod in the common  
> section.  Then you don't need to worry about the prefix anymore.  The  
> memory will be freed once the OS starts loading.
> 
Tried that too.  Fails with command not found.  
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



