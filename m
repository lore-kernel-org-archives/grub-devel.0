Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSd4i-00028E-SP
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 16:33:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSd4g-00027h-T8
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:33:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSd4c-00025s-69
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:33:34 -0400
Received: from [199.232.76.173] (port=48378 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSd4c-00025n-3K
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:33:30 -0400
Received: from c60.cesmail.net ([216.154.195.49]:14877)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSd4b-0004qF-IJ
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:33:29 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 19 Jul 2009 16:33:28 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 9597634C6A
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 16:43:35 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0907191124r62be7c7dp68b8adb7ace9e9e5@mail.gmail.com>
References: <20090715234038.31016.40532.stgit@mj.roinet.com>
	<20090715234045.31016.49690.stgit@mj.roinet.com>
	<d7ead6de0907160924i4ed9f791q2905353794368de3@mail.gmail.com>
	<20090718181821.GC8867@thorin> <1248025527.2519.8.camel@mj>
	<d7ead6de0907191124r62be7c7dp68b8adb7ace9e9e5@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 19 Jul 2009 16:33:26 -0400
Message-Id: <1248035606.2519.35.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 2/2] Disable lzo compression, lzma is doing its job
 just fine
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
X-List-Received-Date: Sun, 19 Jul 2009 20:33:35 -0000

On Sun, 2009-07-19 at 20:24 +0200, Vladimir 'phcoder' Serbinenko wrote:
> Now I agree with you. No further oppositions from me

Committed.

-- 
Regards,
Pavel Roskin


