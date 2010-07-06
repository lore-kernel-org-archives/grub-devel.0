Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWG84-0002t5-TB
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 17:56:36 -0400
Received: from [140.186.70.92] (port=35125 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWG82-0002sH-49
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OWG80-0003Xb-I1
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:56:33 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:52142)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OWG80-0003XW-Di
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:56:32 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.105])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1OWG7w-0002Dl-GF; Tue, 06 Jul 2010 17:56:28 -0400
Message-ID: <4C33A698.1070504@isaac.cedarswampstudios.org>
Date: Tue, 06 Jul 2010 17:56:40 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.4) Gecko/20100624 Lanikai/3.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100706063751.2639.80213.reportbug@mac.home>	<20100706085437.GF12396@riva.ucam.org>
	<4C339789.1060607@gmail.com>
In-Reply-To: <4C339789.1060607@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
Subject: Re: Bug#588208: grub-efi-ia32: breaks video of Mac Mini Core 2 Duo
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Jul 2010 21:56:35 -0000

On 07/06/10 16:52, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> It's possible that some video registers are preserved accross soft
> reboots. Buggy firmware may be unable to restore these registers to
> working state. Try disconnecting power completely.

And wait a few minutes to improve chances that capacitors and other 
persistent electrical effects discharge/randomize!  (At least, there's a 
similar effect with my laptop's built-in webcam)

-Isaac

