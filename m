Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J5C0l-0006WX-CX
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2007 22:23:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J5C0j-0006Ri-As
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:23:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J5C0i-0006PD-9J
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:23:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J5C0i-0006Os-4C
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:23:48 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J5C0i-0005nu-Eb
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:23:48 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 19 Dec 2007 22:23:47 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id C968A618FE1;
	Wed, 19 Dec 2007 22:23:46 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <op.t3l51njgiu4mnu@metu-833acedf8e>
References: <7081850b0712181337y794898e6m263f2763302cdcde@mail.gmail.com>
	<op.t3l51njgiu4mnu@metu-833acedf8e>
Content-Type: text/plain
Date: Wed, 19 Dec 2007 22:23:46 -0500
Message-Id: <1198121026.23424.27.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-2.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: mehmet <e144107@metu.edu.tr>
Subject: Re: Reading a kernel from a NTFS partition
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
X-List-Received-Date: Thu, 20 Dec 2007 03:23:49 -0000


On Thu, 2007-12-20 at 05:16 +0200, mehmet wrote:
> Nobody answers?
> I also wonder that if it could be done in seconds so we can use linux  
> within windows (in a ntfs folder for example).

The ntfs nodule is present in the current sources of GRUB 2, and it
worked for me the last time I tried.  I suggest that you do the easy
part yourself (checking that it works for you) and leave the real
questions for the list.

-- 
Regards,
Pavel Roskin


