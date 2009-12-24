Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNvQK-0001ib-O3
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 16:40:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNvQJ-0001en-16
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:40:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNvQE-0001TI-8Z
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:40:42 -0500
Received: from [199.232.76.173] (port=42895 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNvQE-0001T5-46
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:40:38 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60588 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NNvQD-0003yJ-Q6
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:40:37 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNvQB-0008Ul-QN
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:40:36 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNvQA-0003Hs-QX
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:40:34 +0100
Date: Thu, 24 Dec 2009 22:40:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091224214034.GN12122@thorin>
References: <ca0f59980907102258p3658bf92wc7bb4959f9f23c50@mail.gmail.com>
	<4B2D1573.2000806@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B2D1573.2000806@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] osdetect.lua improvement
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Dec 2009 21:40:43 -0000

On Sat, Dec 19, 2009 at 07:03:31PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Bean wrote:
> > Hi,
> >
> > This patch would check for drive number and use drivemap to map disks,
> > this is required to boot DOS/Windows from secondary drive. 
> Committed with exception for Vista (it neither needs nor supports
> drivemap). Thanks

Uhm it's a bit confusing to discuss grub-extras patches here.  I wouldn't
want to give the impression that the GRUB / grub-extras separation is just
a "charade", since it has a purpose for legal reasons.

Should I create a new mailing list for grub-extras?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


