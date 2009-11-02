Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4xNn-0000A3-1K
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 08:55:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4xNk-000090-Ht
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:55:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4xNf-00005J-AN
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:55:39 -0500
Received: from [199.232.76.173] (port=48714 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4xNf-00005E-6X
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:55:35 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52474 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4xNe-0005cl-H9
	for grub-devel@gnu.org; Mon, 02 Nov 2009 08:55:34 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xNZ-0007oC-0M
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:55:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4xNc-00024d-3r
	for grub-devel@gnu.org; Mon, 02 Nov 2009 14:55:32 +0100
Date: Mon, 2 Nov 2009 14:55:32 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102135532.GE7765@thorin>
References: <20091102023334.GD4557@const.famille.thibault.fr>
	<20091102023940.GE4557@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091102023940.GE4557@const.famille.thibault.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix 10_hurd for separate /boot case.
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
X-List-Received-Date: Mon, 02 Nov 2009 13:55:41 -0000

On Mon, Nov 02, 2009 at 03:39:40AM +0100, Samuel Thibault wrote:
> Hello,
> 
> This patch fixes the 10_hurd script in the case where /boot is in a
> separate partition.

Committed, thanks.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


