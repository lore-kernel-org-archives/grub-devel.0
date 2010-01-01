Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQgYV-0006LN-1V
	for mharc-grub-devel@gnu.org; Fri, 01 Jan 2010 07:24:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQgYT-0006KI-3r
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:24:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQgYO-0006GD-CA
	for grub-devel@gnu.org; Fri, 01 Jan 2010 07:24:32 -0500
Received: from [199.232.76.173] (port=48888 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1NQgYO-0006G0-4k; Fri, 01 Jan 2010 07:24:28 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42019 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>)
	id 1NQgYN-0007gx-No; Fri, 01 Jan 2010 07:24:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NQgYL-0005wt-Mb; Fri, 01 Jan 2010 13:24:25 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NQgYL-0002H8-6H; Fri, 01 Jan 2010 13:24:25 +0100
Date: Fri, 1 Jan 2010 13:24:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100101122425.GO3692@thorin>
References: <4877c76c0912271626y53901c10wec9909f2cc9b264b@mail.gmail.com>
	<714466.91538.qm@web88207.mail.re2.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <714466.91538.qm@web88207.mail.re2.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: help-grub@gnu.org, Michael Evans <mjevans1983@gmail.com>
Subject: Re: grub-setup: error: no mapping exists for ... in GRUB2 v1.97.1
	on fake (IMSM) RAID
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
X-List-Received-Date: Fri, 01 Jan 2010 12:24:33 -0000

On Sun, Dec 27, 2009 at 05:50:35PM -0800, Lapohos Tibor wrote:
> > grub-install --modules=raid /dev/md126

You're not supposed to force addition of raid.mod.  If it wasn't auto-detected,
it means there is a problem somewhere.  Working around it just makes GRUB fail
later on in a more unpleasant way ;-)

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


