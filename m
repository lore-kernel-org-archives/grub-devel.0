Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G3fEi-0002Qj-OR
	for mharc-grub-devel@gnu.org; Thu, 20 Jul 2006 16:35:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G3fEh-0002QQ-6o
	for grub-devel@gnu.org; Thu, 20 Jul 2006 16:35:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G3fEf-0002Q2-PH
	for grub-devel@gnu.org; Thu, 20 Jul 2006 16:35:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G3fEf-0002Py-HG
	for grub-devel@gnu.org; Thu, 20 Jul 2006 16:35:05 -0400
Received: from [80.91.229.2] (helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1G3fEv-0003UX-If
	for grub-devel@gnu.org; Thu, 20 Jul 2006 16:35:21 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1G3fEc-00054s-7p
	for grub-devel@gnu.org; Thu, 20 Jul 2006 22:35:02 +0200
Received: from 216.240.27.23 ([216.240.27.23])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 20 Jul 2006 22:35:02 +0200
Received: from hoffbrinkle by 216.240.27.23 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 20 Jul 2006 22:35:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Michael Hordijk <hoffbrinkle@hotmail.com>
Date: Thu, 20 Jul 2006 13:28:49 -0400
Message-ID: <44BFBD51.8030608@hotmail.com>
References: <44B3E9B8.8070608@ssd.fsi.com>
	<87ejws6kmi.fsf@xs4all.nl>	<44B3F285.3060509@corest.com>
	<44B3FC3B.5070305@ssd.fsi.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: 216.240.27.23
User-Agent: Thunderbird 1.5.0.4 (X11/20060710)
In-Reply-To: <44B3FC3B.5070305@ssd.fsi.com>
Sender: news <news@sea.gmane.org>
Cc: dennison@ssd.fsi.com, flow@mytum.de
Subject: Re: Finding the list of NIC names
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
X-List-Received-Date: Thu, 20 Jul 2006 20:35:07 -0000

Ted Dennison wrote:
> E1000 (aka Intel 8254X - series) is the interface that comes on pretty 
> much every Intel-based motherboard's built-in NIC for at least the last 
> 3 years or so. Probably 8 years, since the last series was discontinued.

OK, so I've taken the original grub-diskless patch (originally targeted at 0.95, 
which can be found in the GRUB bug tracker) and applied it to 0.97.  I've had 
success using the e1000 driver.  However, I actually use the UNDI driver with 
the e1000's I have since I need to support both Intel and Broadcom NICs in a PXE 
boot environment.

If there's interest, I can post said patch to the list, or I can just email the 
people who have expressed interest directly.

- michael



