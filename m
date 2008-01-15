Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEqCx-0004Ml-FA
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 13:08:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEqCv-0004M1-86
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:08:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEqCt-0004LN-Om
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:08:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEqCt-0004LG-J0
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:08:15 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEqCt-0008Mn-8w
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:08:15 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEqCo-0005NH-VH
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:08:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEqB7-0005hk-9T
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:06:25 +0100
Date: Tue, 15 Jan 2008 19:06:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115180625.GB21853@thorin>
References: <fmaur6$kp5$2@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fmaur6$kp5$2@ger.gmane.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Using GRUB2 with CoreBoot (formerly known as LinuxBIOS) 2/4:
	Keyboard controller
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
X-List-Received-Date: Tue, 15 Jan 2008 18:08:17 -0000

On Sat, Jan 12, 2008 at 05:53:42PM +0000, Patrick Georgi wrote:
> Hi,
> 
> second installement of my mini-series:
> 
> The AT keyboard driver assumes that the keyboard is set to scancode set 
> #1. It seems like many keyboards use set #2 (or even #3) by default now, 
> and some 8042-emulating chipsets don't enable translation (to #1) by 
> default. The BIOS then enables it to support the legacy compatibility the 
> PC architecture is famous for - but CoreBoot doesn't.
> 
> http://osdever.net/ has some information on programming the 8042 (without 
> BIOS calls), incl. how to configure the scancode set you want to have.
> 
> Also, 0x01 is the scancode for ESC. I didn't look if there's a special 
> case for escapes, but a simple "\e" instead of "\0" at that code point 
> might help.

Is there a way to reproduce this problem without specific hardware?  (with
qemu or so)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


