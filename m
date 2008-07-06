Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFZ7f-0001Pg-RU
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 14:38:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFZ7e-0001On-66
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:38:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFZ7c-0001MZ-Fe
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:38:05 -0400
Received: from [199.232.76.173] (port=40696 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFZ7c-0001MO-Bm
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:38:04 -0400
Received: from aybabtu.com ([69.60.117.155]:41289)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KFZ7b-0008Mv-Sp
	for grub-devel@gnu.org; Sun, 06 Jul 2008 14:38:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KFZ3M-0005Tg-Vt
	for grub-devel@gnu.org; Sun, 06 Jul 2008 20:33:41 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KFZ6y-0005ol-AZ
	for grub-devel@gnu.org; Sun, 06 Jul 2008 20:37:24 +0200
Date: Sun, 6 Jul 2008 20:37:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080706183724.GC22023@thorin>
References: <487002C8.3030307@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <487002C8.3030307@isaac.cedarswampstudios.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sun, 06 Jul 2008 18:38:06 -0000

On Sat, Jul 05, 2008 at 07:24:56PM -0400, Isaac Dupree wrote:
> I thought I remembered somewhere a discussion how the message
> "GRUB Loading kernel"
> is confusing, because it doesn't say what kernel it's loading, and grub 
> loads lots of kernels

I think this is not accurate.  GRUB loads payloads.  It doesn't care if they're
a standalone OS like invaders.elf or the kernel part of an OS that resides on
disk/network/whatever.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


