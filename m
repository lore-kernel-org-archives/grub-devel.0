Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdCmx-00068N-8o
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 19:10:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdCmv-000688-1W
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:10:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdCmt-00067w-J3
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:10:40 -0500
Received: from [199.232.76.173] (port=37489 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdCmt-00067t-E5
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:10:39 -0500
Received: from mailout04.t-online.de ([194.25.134.18]:43972)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LdCms-00023R-VT
	for grub-devel@gnu.org; Fri, 27 Feb 2009 19:10:39 -0500
Received: from fwd07.aul.t-online.de by mailout04.sul.t-online.de with smtp 
	id 1LdCmq-0004um-04; Sat, 28 Feb 2009 01:10:36 +0100
Received: from [10.3.2.2]
	(Gt5r-6ZAohrB2NXrucGHzBzE+BN28D7ajY0bgCX2kepN9-fYdTD2WfbUn+W9--zZyc@[217.235.201.214])
	by fwd07.aul.t-online.de
	with esmtp id 1LdCmp-1A6O5Q0; Sat, 28 Feb 2009 01:10:35 +0100
Message-ID: <49A880FC.5020604@t-online.de>
Date: Sat, 28 Feb 2009 01:10:36 +0100
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.16) Gecko/20080702 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5d3bb3090902260315n30ef082epd4321488c5c245cd@mail.gmail.com>	<1LchKH-1cdto00@fwd02.aul.t-online.de>
	<5d3bb3090902260748h3d15e67fg83d2dc6a2838267c@mail.gmail.com>
In-Reply-To: <5d3bb3090902260748h3d15e67fg83d2dc6a2838267c@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: Gt5r-6ZAohrB2NXrucGHzBzE+BN28D7ajY0bgCX2kepN9-fYdTD2WfbUn+W9--zZyc
X-TOI-MSGID: cdee989b-fb15-4a57-a018-2f3a87e404a9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Building grub2 for windows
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
X-List-Received-Date: Sat, 28 Feb 2009 00:10:41 -0000

Alexandre Bique wrote:
> On Thu, Feb 26, 2009 at 2:35 PM, Christian Franke
> <...> wrote:
>   
>> What is the error message you got on Cygwin ?
>>     
>
> The problem is that make install installs elf binaries and not win32
> binaries. But win32 binaries are compiled. I moved win32 binaries by
> hand.
>
>   

I could not reproduce this.

Is the Cygwin PATH correct, such that the Cygwin tools /usr/bin/make, 
/usr/bin/install ... are actually used during build?

Where do those 'elf binaries' come from? The Cygwin gcc toolchain cannot 
produce elf binaries. That's why grub-pe2elf exists to convert the *.mod 
files to ELF format.


> There is also a problem if you specify a root directory with space, i
> think that some variables are not protected with "$my_var" in some
> shell scripts.
>
>   

Yes, that is correct and should IMO be fixed in the future.


-- 
Christian Franke



