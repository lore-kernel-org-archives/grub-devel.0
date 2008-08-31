Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZjGD-0007bQ-N6
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 05:30:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZjGB-0007bI-Bl
	for grub-devel@gnu.org; Sun, 31 Aug 2008 05:30:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZjG9-0007b5-P4
	for grub-devel@gnu.org; Sun, 31 Aug 2008 05:30:14 -0400
Received: from [199.232.76.173] (port=56257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZjG9-0007ay-GR
	for grub-devel@gnu.org; Sun, 31 Aug 2008 05:30:13 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:48748 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KZjG8-0008NQ-S4
	for grub-devel@gnu.org; Sun, 31 Aug 2008 05:30:13 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi1.inet.fi (8.5.014)
	id 48B55E9A002EA7D1 for grub-devel@gnu.org;
	Sun, 31 Aug 2008 12:30:12 +0300
Message-ID: <48BA64B0.7070605@nic.fi>
Date: Sun, 31 Aug 2008 12:30:24 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080830235952.4c686b44@gamma.lan>
In-Reply-To: <20080830235952.4c686b44@gamma.lan>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GSoC #08 vbeinfo enhancements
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
X-List-Received-Date: Sun, 31 Aug 2008 09:30:15 -0000

Colin D Bennett wrote:
> This patch adds more information to the vbeinfo output, including the
> video adapter VBE version, total video memory, and the color layout of
> each video mode.

Thanks for the patch. In it went with a slight modification.

I think we need to get rid of those magic values there thou...


