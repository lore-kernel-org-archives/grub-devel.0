Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzD3D-0001Gg-D8
	for mharc-grub-devel@gnu.org; Tue, 06 Apr 2010 13:58:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzD3B-0001GX-Ly
	for grub-devel@gnu.org; Tue, 06 Apr 2010 13:58:57 -0400
Received: from [140.186.70.92] (port=45722 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzD35-0001G0-TE
	for grub-devel@gnu.org; Tue, 06 Apr 2010 13:58:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NzD2z-0004Jj-DG
	for grub-devel@gnu.org; Tue, 06 Apr 2010 13:58:51 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:60517)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NzD2z-0004JM-89
	for grub-devel@gnu.org; Tue, 06 Apr 2010 13:58:45 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.102])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1NzD2p-000113-7V; Tue, 06 Apr 2010 13:58:35 -0400
Message-ID: <4BBB7650.5090600@isaac.cedarswampstudios.org>
Date: Tue, 06 Apr 2010 13:58:40 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100330 Shredder/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1270542164.5667.36.camel@simon-laptop>
In-Reply-To: <1270542164.5667.36.camel@simon-laptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
Cc: Simon Kitching <simon.kitching@xnet.co.nz>
Subject: Re: search and boot using GPT GUID values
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
X-List-Received-Date: Tue, 06 Apr 2010 17:58:57 -0000

On 04/06/10 04:22, Simon Kitching wrote:
> So what do you think about
>    (a) adding root=GUID as a kernel option

That's something you need to ask Linux folks, not GRUB folks.  For 
non-initrd usage, it sounds plausible to me that you'd have a chance of 
achieving some linux-kernel-change (as long as you restrict the 
code-bloat to when GPT or a similar partition-table-format-with-uuids is 
enabled in the kernel-config).  But it ought to work in common initrds 
too, not just non-initrd mode! (Distributors, such as Debian, I think 
are the people who arrange initrds currently...)  So you have a few 
people to chase down, and ask, and possibly follow up by sending patches 
to, etc... good luck! Be ingenious in response to flames!

>    (b) optionally using the search command from (1) above
> so that something like the following can be done:

gpt-guid has been discussed on this GRUB list quite recently -- did you 
see Vladmir's post?
http://www.mail-archive.com/grub-devel@gnu.org/msg15345.html

-Isaac


