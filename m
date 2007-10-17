Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IiEqC-0001zH-8t
	for mharc-grub-devel@gnu.org; Wed, 17 Oct 2007 15:46:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IiEq9-0001yr-Uq
	for grub-devel@gnu.org; Wed, 17 Oct 2007 15:46:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IiEq8-0001yb-Cg
	for grub-devel@gnu.org; Wed, 17 Oct 2007 15:46:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IiEq8-0001yY-7J
	for grub-devel@gnu.org; Wed, 17 Oct 2007 15:46:00 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IiEq7-0003Uv-OH
	for grub-devel@gnu.org; Wed, 17 Oct 2007 15:45:59 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IiEq4-0007Rx-9M
	for grub-devel@gnu.org; Wed, 17 Oct 2007 21:45:56 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IiEpa-0006Ip-Uw
	for grub-devel@gnu.org; Wed, 17 Oct 2007 21:45:26 +0200
Date: Wed, 17 Oct 2007 21:45:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071017194526.GA23951@thorin>
References: <20071017084431.GA17289@thorin> <471651D2.3010600@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <471651D2.3010600@nic.fi>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] split i386-generic part of i386/pc/loader.h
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
X-List-Received-Date: Wed, 17 Oct 2007 19:46:02 -0000

On Wed, Oct 17, 2007 at 09:17:54PM +0300, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > This patch splits the i386-generic part of i386/pc/loader.h into i386/loader.h.
> > 
> > Comments?
> 
> Why did you move stuff from i386/pc to i386 ?
> 
> I do see a point on running grub2 on non-pc i386...

It's for LinuxBIOS.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


