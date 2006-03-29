Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOjRl-0004XM-6y
	for mharc-grub-devel@gnu.org; Wed, 29 Mar 2006 17:47:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOjRk-0004X9-IM
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:47:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOjRi-0004WO-VL
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:47:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOjRi-0004WL-RA
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:47:22 -0500
Received: from [204.127.200.82] (helo=sccrmhc12.comcast.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOjTl-0002Le-9x
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:49:29 -0500
Received: from [192.168.1.35]
	(c-67-163-39-124.hsd1.il.comcast.net[67.163.39.124])
	by comcast.net (sccrmhc12) with ESMTP
	id <20060329224718012007t343e>; Wed, 29 Mar 2006 22:47:18 +0000
Message-ID: <442B0DFE.4080603@personnelware.com>
Date: Wed, 29 Mar 2006 16:45:18 -0600
From: Carl Karsten <carl@personnelware.com>
User-Agent: Thunderbird 2.0a1 (Windows/20060328)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1143670279.4280.8.camel@ir2ip.net>
	<1170.213.192.3.1.1143671112.squirrel@drak.ucw.cz>
In-Reply-To: <1170.213.192.3.1.1143671112.squirrel@drak.ucw.cz>
Content-Type: text/plain; charset=ISO-8859-2; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: hd cloning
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
X-List-Received-Date: Wed, 29 Mar 2006 22:47:24 -0000

> partition (like hda1), and how it does not work. The text that it writes
> on screen is useful to know if some part of grub was loaded, or your problem
> is 'generic' (i.e. any boot loader will fail this way...).
> 
> Anyway, I'm responding to this, because I don't know where is the right
> place for this question. This (development list of grub2) is not.


Something close to grub dev that I am surprised doesn't exist yet, mainly to 
assist in grub(2) dev: some way to display what is installed on a HD.

Are there some signatures or such that can be looked for?  maybe in the new 
version of grub, the parameters could be stored somewhere for later retrieval, 
just for debugging both grub-dev and grub usage.  Human readable would be great, 
assuming there is room.

Carl K


