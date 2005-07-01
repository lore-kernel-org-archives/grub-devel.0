Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DoI1u-0001Ox-8X
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2005 05:41:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DoI1r-0001L9-83
	for grub-devel@gnu.org; Fri, 01 Jul 2005 05:41:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DoI1p-0001JB-BK
	for grub-devel@gnu.org; Fri, 01 Jul 2005 05:41:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DoHsi-00060i-I5
	for grub-devel@gnu.org; Fri, 01 Jul 2005 05:32:20 -0400
Received: from [81.56.128.63] (helo=xiii.metz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DoHaL-0000g5-VF
	for grub-devel@gnu.org; Fri, 01 Jul 2005 05:13:22 -0400
Received: from joebar.metz ([192.168.0.4] ident=ludo)
	by xiii.metz with esmtp (Exim 3.36 #1 (Debian)) id 1DoHVF-0006if-00
	for <grub-devel@gnu.org>; Fri, 01 Jul 2005 11:08:05 +0200
Message-ID: <42C507F5.4020102@linbox.com>
Date: Fri, 01 Jul 2005 11:08:05 +0200
From: Ludovic Drolez <ldrolez@linbox.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.2) Gecko/20040803
X-Accept-Language: en-us, en, fr
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C410AE.1030707@linbox.com>
In-Reply-To: <42C410AE.1030707@linbox.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: Broken A20 gate handling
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
X-List-Received-Date: Fri, 01 Jul 2005 09:41:47 -0000

Ludovic Drolez wrote:
> I think it's really important to fix grub's code (by stealing code from 
> isolinux ?),

Also, I've just found that for the linux kernel, they also used sys/isolinux's code.

Cheers,

    Ludovic DROLEZ


