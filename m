Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKuT9-0003G6-LI
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 06:54:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKuT7-0003EA-PV
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:54:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKuT4-0003DW-9q
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:54:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKuT4-0003DO-6V
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:54:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKuT3-00045U-Om
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:54:01 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKuSx-0008Qx-GL
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:54:00 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKuR2-0000NU-0X
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:51:56 +0100
Date: Fri, 1 Feb 2008 12:51:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201115155.GB1126@thorin>
References: <61125.201.21.145.69.1201816431.squirrel@webmail.sistemafenix.com.br>
	<20080131221856.GA21803@thorin>
	<60851.201.21.145.69.1201819147.squirrel@webmail.sistemafenix.com.br>
	<20080131225429.GA23112@thorin>
	<63683.201.21.145.69.1201824323.squirrel@webmail.sistemafenix.com.br>
	<65113.201.21.145.69.1201824798.squirrel@webmail.sistemafenix.com.br>
	<20080201005211.GA1185@thorin>
	<64787.201.21.145.69.1201828857.squirrel@webmail.sistemafenix.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <64787.201.21.145.69.1201828857.squirrel@webmail.sistemafenix.com.br>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Gilberto -Problem Grub2 compilation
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
X-List-Received-Date: Fri, 01 Feb 2008 11:54:06 -0000

On Thu, Jan 31, 2008 at 11:20:57PM -0200, gilberto@sistemafenix.com.br wrote:
> oot@fenix:/etc/apt# grub-install /dev/hda
> cannot find a GRUB drive for /dev/ide/host0/bus0/target0/lun0/part4.

What's in your /boot/grub/device.map ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


