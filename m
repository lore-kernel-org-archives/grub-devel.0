Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FGdRs-0003EM-Na
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2006 09:46:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FGYuo-000283-OG
	for grub-devel@gnu.org; Tue, 07 Mar 2006 04:55:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FGYul-0001zY-R7
	for grub-devel@gnu.org; Tue, 07 Mar 2006 04:55:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FGYul-0001yr-4y
	for grub-devel@gnu.org; Tue, 07 Mar 2006 04:55:35 -0500
Received: from [155.198.5.114] (helo=mr4.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FGYxL-0001ZP-8K
	for grub-devel@gnu.org; Tue, 07 Mar 2006 04:58:15 -0500
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr4.cc.ic.ac.uk with smtp (Exim 4.51) id 1FGYui-0006QS-Lo
	for grub-devel@gnu.org; Tue, 07 Mar 2006 09:55:32 +0000
Received: from [155.198.117.83] ([155.198.117.83]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Tue, 7 Mar 2006 09:54:46 +0000
Message-ID: <440D5862.2070203@imperial.ac.uk>
Date: Tue, 07 Mar 2006 09:54:42 +0000
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20060206185815.2A2483C9E0@irulan.endorphin.org>
	<87u0afg2wz.fsf@xs4all.nl>
In-Reply-To: <87u0afg2wz.fsf@xs4all.nl>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-OriginalArrivalTime: 07 Mar 2006 09:54:46.0338 (UTC)
	FILETIME=[2A7A0A20:01C641CD]
Subject: Re: PCI config space patcher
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
X-List-Received-Date: Tue, 07 Mar 2006 09:55:39 -0000

Marco Gerards wrote:

>Clemens Fruhwirth <clemens@endorphin.org> writes:
>
>Hi Clemens,
>
>  
>
>>I have had a problem with VIA chipsets. I abused GRUB to solve it. The
>>intermediate product is a PCI config space patcher in GRUB. Not that
>>it's anything new, as GRUB already contains proper PCI in
>>netboot. However, I added a command line interface so it's available at
>>boot.
>>    
>>
>
>This list is about GRUB 2, while what you did is for GRUB Legacy.
>
>But I think you might be interested in GRUB 2 as well.  It will get
>PCI support by default (Vincent is working on this, at the moment), so
>it might be easier to patch GRUB 2 when it is ready.
>
>--
>Marco
>
>  
>
indeed the PCI implementation for grub2 is on its way. As the rest of 
grub2, it will be object oriented and will allow for
easily adding a new implementation. You should therefore find it easy to 
add your patch to this framework once it is done.

At least I hope so !

-- 
		Vincent Guffens
		Intelligent Systems & Networks Group
		Research associate, Imperial College 



