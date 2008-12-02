Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7YDl-0001hR-2N
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 11:35:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7YDj-0001gt-N5
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:35:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7YDi-0001fd-91
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:35:31 -0500
Received: from [199.232.76.173] (port=43616 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7YDi-0001fT-6X
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:35:30 -0500
Received: from c60.cesmail.net ([216.154.195.49]:2937)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1L7YDh-0001AP-QB
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:35:30 -0500
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 02 Dec 2008 11:35:28 -0500
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id EB68634C6D
	for <grub-devel@gnu.org>; Tue,  2 Dec 2008 11:41:40 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1228234160.6267.62.camel@manoel-laptop>
References: <1228234160.6267.62.camel@manoel-laptop>
Content-Type: text/plain
Date: Tue, 02 Dec 2008 11:35:26 -0500
Message-Id: <1228235726.32248.2.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: device.map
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
X-List-Received-Date: Tue, 02 Dec 2008 16:35:31 -0000

On Tue, 2008-12-02 at 14:09 -0200, Manoel Rebelo Abranches wrote:
> Can someone show me where grub2 uses device.map? I'm having a hard time
> finding it in source.

include/grub/util/misc.h:

#define DEFAULT_DEVICE_MAP    DEFAULT_DIRECTORY "/device.map"

There are several occurrences of DEFAULT_DEVICE_MAP in the code.

-- 
Regards,
Pavel Roskin


