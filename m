Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxUUi-00026p-6I
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 20:12:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxUUg-000264-7w
	for grub-devel@gnu.org; Thu, 01 Apr 2010 20:12:14 -0400
Received: from [140.186.70.92] (port=48137 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxUUb-00023b-6q
	for grub-devel@gnu.org; Thu, 01 Apr 2010 20:12:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NxUUZ-0001HE-CK
	for grub-devel@gnu.org; Thu, 01 Apr 2010 20:12:08 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:42819)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NxUUZ-0001H2-7h
	for grub-devel@gnu.org; Thu, 01 Apr 2010 20:12:07 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.102])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1NxUUR-00049Z-Jz; Thu, 01 Apr 2010 20:11:59 -0400
Message-ID: <4BB53659.6010606@isaac.cedarswampstudios.org>
Date: Thu, 01 Apr 2010 20:12:09 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100330 Shredder/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BB0FB37.2060906@gmail.com>	<a5d587fb1003300731g3f8ad93asb3516c8cf5517af2@mail.gmail.com>	<4BB23431.3000007@gmail.com>	<201003301546.30857.trustlix@linux.vnet.ibm.com>	<k2ia5d587fb1004010911k63c36366rc4cd25a344ab60f5@mail.gmail.com>
	<4BB5093F.3030402@gmail.com>
In-Reply-To: <4BB5093F.3030402@gmail.com>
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
Subject: Re: GRUB and network (was Re: GRUB and Google Summer of Code)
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
X-List-Received-Date: Fri, 02 Apr 2010 00:12:14 -0000

On 04/01/10 16:59, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>> There is already some crypto imported for password support so adding
>> enough to have SSL would hopefully not be too difficult.
>>
> Not true. Although we have ciphers and hashes we don't have either
> asymetric algorithms or random generator. The first is easy to import
> but generating random numbers involves gathering entropy which is
> cornerstone of network cryptography. Without a good random number
> generator most SSL algorithms will only make the user happier without
> adding any security against attacker.

Is it reasonable to generate some random data during grub-install, and 
write it to the disk, where GRUB will then use it?  Maybe in combination 
with real-time clock, this can be good enough initial entropy? (But I 
have not consulted with security research--this is just a guess.)

-Isaac


