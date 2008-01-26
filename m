Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIoV0-0007B7-PX
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 12:07:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIoUy-0007AH-Hd
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:07:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIoUw-00079f-VW
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:07:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIoUw-00079a-SH
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:07:18 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JIoUw-00005M-IG
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:07:18 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JIoUv-0004hl-94
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:07:17 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JIoTS-0000x8-C2
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:05:46 +0100
Date: Sat, 26 Jan 2008 18:05:46 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080126170546.GB3482@thorin>
References: <23dcc150801260648i32e06160k4c1d46af85ab3bd5@mail.gmail.com>
	<23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <23dcc150801260658u1b81dd13w9ff3eb2b8ca55ea3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: install grub problem with scsi usb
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
X-List-Received-Date: Sat, 26 Jan 2008 17:07:20 -0000

On Sat, Jan 26, 2008 at 04:58:41PM +0200, tsah marco wrote:
>  Hi all,
> 
>  help is needed  ?
> 
>  I am trying to install grub on usb inorder to load linux from grub,
>  when i am connecting the usb i see that sg2 is added to /dev,(with dmesg)
> 
>  the usb is empty, so i will add /boot/grub/stage1 and stage2 and fat_stage1_5,
>  then i will enter grub shell and do
>  -find /boot/grub/stage1
>  (hd0,1)
> 
>  only the Hard disk will be shown the sg2 will not appear,
>  I don't understand why ?
>  any one knows why? because i can't continue

Hi,

Please try with GRUB 2 and come back if you still have this problem.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


