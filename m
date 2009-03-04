Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeyK5-00006m-0G
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 16:08:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeyK1-00005C-OU
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:08:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeyJz-0008W7-VZ
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:08:08 -0500
Received: from [199.232.76.173] (port=54343 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeyJz-0008Vx-Qd
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:08:07 -0500
Received: from aybabtu.com ([69.60.117.155]:39247)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LeyJz-0006Bi-BS
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:08:07 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LeyCN-0002AW-QO
	for grub-devel@gnu.org; Wed, 04 Mar 2009 22:00:16 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LeyJw-0008AH-Oa
	for grub-devel@gnu.org; Wed, 04 Mar 2009 22:08:04 +0100
Date: Wed, 4 Mar 2009 22:08:04 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090304210804.GG31201@thorin>
References: <b741c2440903030914o54d7d3en6691d4414c4f1e61@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b741c2440903030914o54d7d3en6691d4414c4f1e61@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: fault on compiling grub2 of version 2010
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
X-List-Received-Date: Wed, 04 Mar 2009 21:08:10 -0000

On Wed, Mar 04, 2009 at 01:14:43AM +0800, liu Aleaxander wrote:
> configured with --enable-grub-emu.
> 
> /home/Aleax/project/grub/grub2/commands/handler.c:46: undefined reference to
> `grub_handler_class_list'
> /home/Aleax/project/grub/grub2/commands/handler.c:62: undefined reference to
> `grub_named_list_find'
> /home/Aleax/project/grub/grub2/commands/handler.c:76: undefined reference to
> `grub_named_list_find'
> /home/Aleax/project/grub/grub2/commands/handler.c:83: undefined reference to
> `grub_handler_set_current'
> /home/Aleax/project/grub/grub2/commands/handler.c:69: undefined reference to
> `grub_list_iterate'
> /home/Aleax/project/grub/grub2/commands/handler.c:49: undefined reference to

Felix just fixed this in SVN.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


