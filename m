Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LNqgk-00075L-9b
	for mharc-grub-devel@gnu.org; Fri, 16 Jan 2009 10:32:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LNqgh-00071j-56
	for grub-devel@gnu.org; Fri, 16 Jan 2009 10:32:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LNqge-0006y1-6B
	for grub-devel@gnu.org; Fri, 16 Jan 2009 10:32:45 -0500
Received: from [199.232.76.173] (port=44686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LNqgd-0006xj-V0
	for grub-devel@gnu.org; Fri, 16 Jan 2009 10:32:44 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:60859 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LNqgd-0005vb-CM
	for grub-devel@gnu.org; Fri, 16 Jan 2009 10:32:43 -0500
Received: from [192.168.1.102] (84.248.105.254) by kirsi1.inet.fi (8.5.014)
	id 48FC5AC903D2A470 for grub-devel@gnu.org;
	Fri, 16 Jan 2009 17:32:39 +0200
Message-ID: <4970A895.3030307@nic.fi>
Date: Fri, 16 Jan 2009 17:32:37 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1232097989.3372.0.camel@fz.local>
In-Reply-To: <1232097989.3372.0.camel@fz.local>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] use grub-mkfont to create ascii.pf2 and unicode.pf2 if
 it's avaible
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
X-List-Received-Date: Fri, 16 Jan 2009 15:32:48 -0000

Felix Zielcke wrote:
> Here's a little patch for Makefile.in to use the new grub-mkfont to
> create the font files.
> Is it okay or is there a better way to do this?

Please remove the java code & toolchain with the same change.


