Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA8y0-0003eM-Q1
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 15:41:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA8xz-0003eH-Qm
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:41:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA8xy-0003e5-F4
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:41:43 -0400
Received: from [199.232.76.173] (port=41548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA8xy-0003e2-8t
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:41:42 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:39917
	helo=kirsi1.rokki.sonera.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KA8xx-0002FH-Ls
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:41:42 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi1.rokki.sonera.fi (8.5.014)
	id 483E837C0117C1A1 for grub-devel@gnu.org;
	Sat, 21 Jun 2008 22:41:37 +0300
Message-ID: <485D5978.8030700@nic.fi>
Date: Sat, 21 Jun 2008 22:41:44 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.14 (Windows/20080421)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <f72b9560806211228p3ea6dd32oe8f7f8008ce3a3fd@mail.gmail.com>
In-Reply-To: <f72b9560806211228p3ea6dd32oe8f7f8008ce3a3fd@mail.gmail.com>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: gfxmode 640 x 480 is smaller then the help list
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
X-List-Received-Date: Sat, 21 Jun 2008 19:41:44 -0000

Bram Diederik wrote:
> the gfxmode=640 x 480 is Smaller then the help list.
> It looks like the width of the help is just to long, (perhaps one or two chars)
> After every row of help commands there is a empty row,
> doubling up the needed rows. pushing the upper rows out of the console.

This code will be rewritten during summer so lets see if this problem 
persist.

btw. what help are you talking about ?


