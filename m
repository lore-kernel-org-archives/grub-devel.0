Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8MIs-0002r3-JV
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 17:31:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8MIq-0002qx-Ru
	for grub-devel@gnu.org; Mon, 16 Jun 2008 17:31:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8MIo-0002ql-Sg
	for grub-devel@gnu.org; Mon, 16 Jun 2008 17:31:52 -0400
Received: from [199.232.76.173] (port=53311 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8MIo-0002qi-OB
	for grub-devel@gnu.org; Mon, 16 Jun 2008 17:31:50 -0400
Received: from aybabtu.com ([69.60.117.155]:41201)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K8MIo-0000R1-FO
	for grub-devel@gnu.org; Mon, 16 Jun 2008 17:31:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K8MGR-00037W-79
	for grub-devel@gnu.org; Mon, 16 Jun 2008 23:29:23 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K8MIG-0003lP-Sc
	for grub-devel@gnu.org; Mon, 16 Jun 2008 23:31:16 +0200
Date: Mon, 16 Jun 2008 23:31:16 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080616213116.GC6108@thorin>
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost>
	<ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Mon, 16 Jun 2008 21:31:53 -0000

On Mon, Jun 16, 2008 at 08:37:43PM +0800, Bean wrote:
> 
> But do we really need those space ?

The typical use case where space is a PITA is boot an LVM system without a
separate /boot partition.  There we don't have the ressort of using a
blocklist (which is already bad), so embedding core.img is mandatory, but
at the same time, we have to load lvm.mod in (possibly raid.mod as well),
and then you see where I'm going...

For example, with current CVS:

$ ./grub-mkimage -d . biosdisk pc ext2 lvm -o /tmp/core.img && du -b /tmp/core.img
30511   /tmp/core.img

$ ./grub-mkimage -d . biosdisk pc ext2 lvm raid -o /tmp/core.img && du -b /tmp/core.img
32940   /tmp/core.img

The first is close to the limit (32256 B) and the second surpasses it, so
boot from LVM on RAID with DOS label and ext2 is a use case we can't support
right now.

> I think lzo is working fine, we
> should avoid switching unless there is a good reason to do so.

ISTR Okuji didn't like it;  can't remember why.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


