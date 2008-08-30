Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZVdX-0005Ru-Jg
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 14:57:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZVdV-0005RX-Ev
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:57:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZVdR-0005QI-MN
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:57:24 -0400
Received: from [199.232.76.173] (port=58087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZVdR-0005Q9-If
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:57:21 -0400
Received: from gateway13.websitewelcome.com ([69.56.144.10]:37039)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KZVdR-0007zP-1W
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:57:21 -0400
Received: (qmail 11225 invoked from network); 30 Aug 2008 19:04:55 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 30 Aug 2008 19:04:55 -0000
Received: from localhost ([127.0.0.1]:45401 helo=gibibit.com)
	by gator297.hostgator.com with esmtpa (Exim 4.68)
	(envelope-from <colin@gibibit.com>) id 1KZVdM-0005tA-L9
	for grub-devel@gnu.org; Sat, 30 Aug 2008 13:57:16 -0500
MIME-Version: 1.0
Date: Sat, 30 Aug 2008 13:57:16 -0500
From: <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48B9608B.5080509@nic.fi>
References: <48B75500.9080706@mandel.name> <48B80E15.1070103@nic.fi>
	<48B8D666.5040502@mandel.name> <48B9608B.5080509@nic.fi>
Message-ID: <3a58420b61a280e6f0e5eb321fab9a1f@gibibit.com>
X-Sender: colin@gibibit.com
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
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
X-List-Received-Date: Sat, 30 Aug 2008 18:57:26 -0000

On Sat, 30 Aug 2008 18:00:27 +0300, Vesa Jääskeläinen <chaac@nic.fi>
wrote:
> Olaf Mandel wrote:
>> thanks. I must admit to not looking at the source code for the project.
>> Will scaling also be used for "simple" background_image commands? If yes
>> and if the scaling does preserve the aspect ratio of the image, then the
>> background picture is not necessarily in the upper left corner of the
>> screen (an assumption in the code in grub2 trunk).
> 
> Basically there is no background_image command anymore in new
> implementation. Idea is that you specify behavior in theme file. In
> theme file you could have attributes what is the scaling behavior (if it
> was not there already).

Actually I have left the 'background_image' in the gfxterm module, and the
background of the terminal windows contents (but not the frame) is still
controlled through it.  I did add scale-to-fit functionality to it,
however.

>> I hope some version of the gfxmenu project finds its way into the trunk
>> of the grub2 repository soon.  :-)
> 
> Me too :). It just needs to be fine tuned and then committed. We should
> receive sliced patches in here in near term. Colin will be on holiday
> for a while so don't hold your breath.

I'm working on slicing-and-dicing some patches up today!  I probably won't
have everything done by Wednesday (when I'm leaving) but I hope to at least
have several patches ready.

Regards,
Colin



