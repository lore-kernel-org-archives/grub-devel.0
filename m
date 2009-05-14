Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4bf0-00063e-8p
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 10:11:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4bev-00063A-Fx
	for grub-devel@gnu.org; Thu, 14 May 2009 10:11:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4ber-00062n-Vf
	for grub-devel@gnu.org; Thu, 14 May 2009 10:11:41 -0400
Received: from [199.232.76.173] (port=33771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4ber-00062k-NR
	for grub-devel@gnu.org; Thu, 14 May 2009 10:11:37 -0400
Received: from c60.cesmail.net ([216.154.195.49]:26540)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M4ber-0001wh-Co
	for grub-devel@gnu.org; Thu, 14 May 2009 10:11:37 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 14 May 2009 10:11:37 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 1448734C6A
	for <grub-devel@gnu.org>; Thu, 14 May 2009 10:11:55 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0905132353g6cf38dc7qdc7851c71863c5f6@mail.gmail.com>
References: <49E3E0FB.1070907@verizon.net> <1241384352.2442.133.camel@ct>
	<1241393832.6586.35.camel@accesodirecto.casa>
	<1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
	<d7ead6de0905132353g6cf38dc7qdc7851c71863c5f6@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 14 May 2009 10:11:35 -0400
Message-Id: <1242310295.12546.23.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Thu, 14 May 2009 14:11:42 -0000

On Thu, 2009-05-14 at 08:53 +0200, Vladimir 'phcoder' Serbinenko wrote:

> > Some messages have been clarified.  In particularly, biosdisk is called
> > osdisk now, as it's what the OS sees.  I was thinking of "payload" or
> > "loadee" as more generic terms, but it can be confusing to the users.
> osdisk isn't less confusing than biosdisk. I already can see the users
> doing things like
> drivemap ata1 C:
> and asking why it fails. mapfrom and mapto are much better

Unfortunately, "to" and "from" depend on the point of view.  From the
GRUB standpoint, "drivemap hd1 hd0" remaps "from hd1 to hd0", so that
our hd1 becomes hd0 for the OS.  From the OS standpoint, the same
command remaps "from hd0 to hd1", since the calls to hd0 (or C: or hda)
are routed to hd1.

I think maybe "real disk" and "emulated disk" would be clear, but I
don't feel it would be a big improvement over "GRUB disk" and "OS disk".

-- 
Regards,
Pavel Roskin


