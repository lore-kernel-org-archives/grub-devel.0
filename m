Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M7c67-0004wv-I8
	for mharc-grub-devel@gnu.org; Fri, 22 May 2009 17:16:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M7c65-0004wP-5t
	for grub-devel@gnu.org; Fri, 22 May 2009 17:16:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M7c60-0004qD-0W
	for grub-devel@gnu.org; Fri, 22 May 2009 17:16:08 -0400
Received: from [199.232.76.173] (port=45215 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M7c5z-0004pk-Sn
	for grub-devel@gnu.org; Fri, 22 May 2009 17:16:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:41986)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M7c5z-0002OB-FT
	for grub-devel@gnu.org; Fri, 22 May 2009 17:16:03 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 22 May 2009 17:16:00 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id A7FD534C6A
	for <grub-devel@gnu.org>; Fri, 22 May 2009 17:17:35 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A16A51F.8040402@earthlink.net>
References: <4A16A51F.8040402@earthlink.net>
Content-Type: text/plain
Date: Fri, 22 May 2009 17:16:01 -0400
Message-Id: <1243026961.2174.5.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Segmentation fault keeps coming!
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
X-List-Received-Date: Fri, 22 May 2009 21:16:09 -0000

On Fri, 2009-05-22 at 09:14 -0400, BandiPat wrote:
> Any hope that this segmentation problem will be fixed soon?  Now at 
> svn2230 and still getting the problem.
> 
> root# grub-install /dev/sda --recheck
> /usr/sbin/grub-install: line 307:  1834 Segmentation fault 
> $grub_setup ${setup_verbose} ${setup_force} --directory=${grubdir} 
> --device-map=${device_map} ${install_device}
> 
> Thanks for any help in repairing this problem!

It should be fixed by r2233.

-- 
Regards,
Pavel Roskin


