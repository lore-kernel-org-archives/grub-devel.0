Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZRw5-0003me-Jk
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 11:00:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZRw4-0003m5-Nz
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:00:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZRw4-0003lh-Cf
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:00:20 -0400
Received: from [199.232.76.173] (port=37218 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZRw4-0003ld-88
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:00:20 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:58037 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KZRw3-0004fy-KP
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:00:19 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.inet.fi (8.5.014)
	id 489066C50167ED06 for grub-devel@gnu.org;
	Sat, 30 Aug 2008 18:00:17 +0300
Message-ID: <48B9608B.5080509@nic.fi>
Date: Sat, 30 Aug 2008 18:00:27 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48B75500.9080706@mandel.name> <48B80E15.1070103@nic.fi>
	<48B8D666.5040502@mandel.name>
In-Reply-To: <48B8D666.5040502@mandel.name>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [patch] background_image: image centering and scaling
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
X-List-Received-Date: Sat, 30 Aug 2008 15:00:20 -0000

Olaf Mandel wrote:
> thanks. I must admit to not looking at the source code for the project.
> Will scaling also be used for "simple" background_image commands? If yes
> and if the scaling does preserve the aspect ratio of the image, then the
> background picture is not necessarily in the upper left corner of the
> screen (an assumption in the code in grub2 trunk).

Basically there is no background_image command anymore in new
implementation. Idea is that you specify behavior in theme file. In
theme file you could have attributes what is the scaling behavior (if it
was not there already).

> I hope some version of the gfxmenu project finds its way into the trunk
> of the grub2 repository soon.  :-)

Me too :). It just needs to be fine tuned and then committed. We should
receive sliced patches in here in near term. Colin will be on holiday
for a while so don't hold your breath.


