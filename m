Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ip3w7-0003wX-M7
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2007 10:32:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ip3w5-0003vx-Qu
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:32:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ip3w3-0003v8-W7
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:32:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ip3w3-0003v5-Sn
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:32:19 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1Ip3w0-0003GH-OK; Mon, 05 Nov 2007 10:32:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1Ip3vz-0007nD-M2; Mon, 05 Nov 2007 16:32:16 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Ip3vn-0001hx-40; Mon, 05 Nov 2007 16:32:03 +0100
Date: Mon, 5 Nov 2007 16:32:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071105153153.GB5390@thorin>
References: <1785e56c0711020734y32080ea0i3cd0d5a64eb103a1@mail.gmail.com>
	<1194015119.6523.5.camel@dv>
	<1785e56c0711020832r279c48adh2c965d95140cb497@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1785e56c0711020832r279c48adh2c965d95140cb497@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: Compile Grub2 in pure 64 bits ?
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
X-List-Received-Date: Mon, 05 Nov 2007 15:32:22 -0000

On Fri, Nov 02, 2007 at 03:32:24PM +0000, Ghotcom wrote:
> Re,
> 
> well, there isn t much more in config.log. anyhow, from what I understand I
> won t go anywhere with Grub and pure 64 bits ?

Not untill someone volunteers to debug the problem (it really isn't trivial).

Besides, you can never get rid of 32-bit completely because of legacy cruft :-)
In fact GRUB starts in 16-bit mode...

> So maybe I should just
> rebuild my toolchain with multilib support ?

If you just want a working GRUB, that's your best option.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


