Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEqC9-00026K-3k
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 14:39:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEqC7-000260-7C
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:39:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEqC4-00025o-SN
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:39:41 -0400
Received: from [199.232.76.173] (port=53972 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEqC4-00025l-If
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:39:40 -0400
Received: from aybabtu.com ([69.60.117.155]:34870)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KEqC4-0007wT-Az
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:39:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KEq81-0002P6-R6
	for grub-devel@gnu.org; Fri, 04 Jul 2008 20:35:30 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KEqBS-00008X-7w
	for grub-devel@gnu.org; Fri, 04 Jul 2008 20:39:02 +0200
Date: Fri, 4 Jul 2008 20:39:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080704183902.GA32625@thorin>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Fri, 04 Jul 2008 18:39:43 -0000

On Sat, Jul 05, 2008 at 01:59:56AM +0800, Bean wrote:
> Hi,
> 
> This patch add support for extents in ext4.

Nice..  how big is the size increase?  I wonder if it would make sense to
to split it in a separate module using a hook or a build system hack.

Or maybe this is overkill..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


