Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrCdb-0004EF-Ry
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 11:23:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrCda-0004Cr-4N
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:23:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrCdV-00046X-87
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:23:09 -0400
Received: from [199.232.76.173] (port=42127 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrCdV-00046M-2B
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:23:05 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:59238 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MrCdU-00038b-K3
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:23:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MrCdF-0003bY-Q7; Fri, 25 Sep 2009 17:22:50 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MrCdE-0001tL-Kp; Fri, 25 Sep 2009 17:22:48 +0200
Date: Fri, 25 Sep 2009 17:22:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Ric Wheeler <rwheeler@redhat.com>
Message-ID: <20090925152248.GB7197@thorin>
References: <4ABBC1F5.70808@redhat.com> <20090924202146.GA16412@thorin>
	<20090924223810.GA2638@brong.net>
	<20090925140951.GA6318@thorin> <4ABCD0A9.4040408@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4ABCD0A9.4040408@redhat.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Bron Gondwana <brong@fastmail.fm>, Chris Mason <chris.mason@oracle.com>,
	The development of BTRFS <linux-btrfs@vger.kernel.org>
Subject: Re: grub-0.97: btrfs multidevice  support [PATCH]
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
X-List-Received-Date: Fri, 25 Sep 2009 15:23:10 -0000

On Fri, Sep 25, 2009 at 07:16:09AM -0700, Ric Wheeler wrote:
>
> That would be rather unusual - we certainly discuss ext2 and ancient file 
> systems in our ext development lists.
>
> A lot of distros (and their users) still use grub, just like a lot of 
> users still use ext2.

We support ext2 too.  And even awfully old things like fat (which is often
used with supposedly modern *cough* EFI).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


