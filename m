Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KN0bC-000811-3T
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KN0bA-00080N-J9
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KN0b9-000808-4q
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:20 -0400
Received: from [199.232.76.173] (port=47684 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KN0b8-000805-UG
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:18 -0400
Received: from mx20.gnu.org ([199.232.41.8]:48900)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KN0b8-0002Ab-PA
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:19 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1KN0b7-0003vT-Rg
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:23:17 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 27 Jul 2008 03:23:02 -0400
Received: from [192.168.1.225] (pool-71-185-138-248.phlapa.east.verizon.net
	[71.185.138.248])
	by relay.cesmail.net (Postfix) with ESMTP id 02DCA618F22
	for <grub-devel@gnu.org>; Sun, 27 Jul 2008 03:23:01 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807270014l39457ea7u3bbf63086002174b@mail.gmail.com>
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<20080725205339.GH18149@thorin>
	<ca0f59980807252128i2a479332ia725b04b42acb65b@mail.gmail.com>
	<1217134545.15984.13.camel@ct>
	<ca0f59980807262300s3c29bac3ga7e0a9ecde86edfb@mail.gmail.com>
	<1217142302.16601.40.camel@ct>
	<ca0f59980807270014l39457ea7u3bbf63086002174b@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 27 Jul 2008 03:20:44 -0400
Message-Id: <1217143244.16601.45.camel@ct>
Mime-Version: 1.0
X-Mailer: Evolution 2.23.4 (2.23.4-3.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Sun, 27 Jul 2008 07:23:20 -0000

On Sun, 2008-07-27 at 15:14 +0800, Bean wrote:
> > Fine.
> 
> I'm sorry, do you mean it's fine to use bootcamp, or keep the name appleloader ?

Fine to use "appleloader".  Actually, I've never had a chance to play
with an Intel Mac, so I don't know the details.

> >> BTW, any comment about the other changes ?
> >
> > Why do we need "crc"?  If there are chances that it will be used for
> > security, we should be using SHA-1.
> 
> crc is useful in many place. For example, png, jffs2, etc.

But why make it a command?

-- 
Regards,
Pavel Roskin


