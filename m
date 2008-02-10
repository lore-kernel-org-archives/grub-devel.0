Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOFVJ-00089w-BX
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 11:58:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOFVG-00089K-VY
	for grub-devel@gnu.org; Sun, 10 Feb 2008 11:58:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOFVF-000898-MH
	for grub-devel@gnu.org; Sun, 10 Feb 2008 11:58:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOFVF-000895-FC
	for grub-devel@gnu.org; Sun, 10 Feb 2008 11:58:05 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOFVF-0000R8-Ez
	for grub-devel@gnu.org; Sun, 10 Feb 2008 11:58:05 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOFVC-0003Hw-8j
	for grub-devel@gnu.org; Sun, 10 Feb 2008 17:58:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOFTQ-0003MM-Am
	for grub-devel@gnu.org; Sun, 10 Feb 2008 17:56:12 +0100
Date: Sun, 10 Feb 2008 17:56:12 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080210165612.GA12707@thorin>
References: <20071103230631.GA2875@boeglin.org> <87hcjuhzo8.fsf@xs4all.nl>
	<20071118181403.GA11941@boeglin.org>
	<20080123114331.GA27060@thorin>
	<20080205213929.GB21086@boeglin.org>
	<20080205221023.GA30724@thorin>
	<20080210163727.GA32575@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080210163727.GA32575@boeglin.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Generic halt and reboot commands (was: Re: grub2 efi patches)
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
X-List-Received-Date: Sun, 10 Feb 2008 16:58:07 -0000

On Sun, Feb 10, 2008 at 05:37:27PM +0100, Alexandre Boeglin wrote:
> 
> * commands/halt.c: ... to here.
>   Add some precompiler directive to include the correct header for each
>   machine.

Can we simplify this?  Since grub_halt() is put in kernel anyway, why not
always export it from kernel.h ?

Also, could you provide the diff after you have issued
"mv commands/ieee1275/halt.c commands/halt.c" or so?  That will make it much
easier to read than comparing files by hand.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


