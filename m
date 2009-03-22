Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlMhU-0003tM-3J
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2009 08:22:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlMhR-0003sy-O6
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:22:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlMhM-0003sF-9S
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:22:44 -0400
Received: from [199.232.76.173] (port=54768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlMhM-0003s7-4k
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:22:40 -0400
Received: from aybabtu.com ([69.60.117.155]:45575)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LlMhL-0002td-MS
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:22:39 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlMY0-0004BA-Gw
	for grub-devel@gnu.org; Sun, 22 Mar 2009 13:13:00 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlMhG-0008C8-LA
	for grub-devel@gnu.org; Sun, 22 Mar 2009 13:22:34 +0100
Date: Sun, 22 Mar 2009 13:22:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090322122234.GA31466@thorin>
References: <20090315.154116.198032129.davem@davemloft.net>
	<20090318101846.GD20072@thorin>
	<20090318.135522.254268985.davem@davemloft.net>
	<20090318.140153.206376672.davem@davemloft.net>
	<49C58950.90104@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49C58950.90104@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Sun, 22 Mar 2009 12:22:45 -0000

On Sun, Mar 22, 2009 at 01:41:52AM +0100, phcoder wrote:
> I don't see why  
> sth like
> (/pci@1e\,600000/pci@0/pci@9/pci@0/scsi@1/disk@0,1)
> is a problem.

FWIW, I like this much better than replacing our comma separator with
something else, thereby making GRUB inconsistent among platforms.

I'll see if I can read the whole thread and think if there can be other
solutions, but can't do it today.  Maybe wednesday or next weekend.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


