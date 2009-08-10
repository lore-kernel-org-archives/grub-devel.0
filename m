Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaWp4-0002H9-TL
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 11:30:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaWp2-0002FR-Ua
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:30:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaWoy-0002Bk-4d
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:30:04 -0400
Received: from [199.232.76.173] (port=52189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaWox-0002Bh-Vm
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:30:00 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58375 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaWox-00014l-Hz
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:29:59 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaWov-0003Yz-HY
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:29:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaWou-0002zR-Ur
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:29:56 +0200
Date: Mon, 10 Aug 2009 17:29:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810152956.GE11134@thorin>
References: <1249057611.3635.11.camel@fz.local> <20090804211955.GA16346@thorin>
	<1249453109.3549.6.camel@fz.local> <20090807112732.GH6695@thorin>
	<1249655340.3592.12.camel@fz.local> <20090807192212.GB14498@thorin>
	<1249708400.3537.0.camel@fz.local> <20090810113158.GC9344@thorin>
	<1249908373.3579.10.camel@fz.local>
	<1249909119.3579.11.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1249909119.3579.11.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] use UUID to map system devices to grub devices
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
X-List-Received-Date: Mon, 10 Aug 2009 15:30:05 -0000

On Mon, Aug 10, 2009 at 02:58:39PM +0200, Felix Zielcke wrote:
> 
> Oh and it's limited to 2 TiB on 32bit systems, so I think it would be
> good if we find an alternative to it.
> Western Digital and Seagate sell now 2 TB disks.

Does BLKGETSIZE64 help?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


