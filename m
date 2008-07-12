Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHg51-0005gx-47
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 10:28:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHg4z-0005gT-3j
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:28:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHg4y-0005fj-9i
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:28:04 -0400
Received: from [199.232.76.173] (port=50137 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHg4y-0005fd-64
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:28:04 -0400
Received: from aybabtu.com ([69.60.117.155]:59785)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KHg4x-00084g-S3
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:28:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KHg04-0003Uj-Kp
	for grub-devel@gnu.org; Sat, 12 Jul 2008 16:23:03 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KHg43-0006go-E1
	for grub-devel@gnu.org; Sat, 12 Jul 2008 16:27:07 +0200
Date: Sat, 12 Jul 2008 16:27:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080712142707.GA25455@thorin>
References: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Test for files with ls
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
X-List-Received-Date: Sat, 12 Jul 2008 14:28:05 -0000

On Mon, Jul 07, 2008 at 09:46:58AM +0200, Lampersperger Andreas wrote:
> Hi,
> 
> I have there a small patch to commands/ls.c, whichs makes the
> ls-command return an error for non existing fils (as the bash ls
> command).
> 
> With this patch, one can have in the grub.cfg files statements like:
> 
> if ls /boot/grub/grub.cfg.gfx ; then
>     source /boot/grub/grub.cfg.gfx
> fi

You don't need this kind of protection.  Your script is equivalent to:

  source /boot/grub/grub.cfg.gfx

because commands are (intentionaly) allowed to fail.  Is there another use
case for your proposed change?  (if not, I think it's better not to add it;
we don't need to implement every feature in coreutils/bash).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


