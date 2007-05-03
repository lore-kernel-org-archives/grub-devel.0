Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjcCy-0001d5-D1
	for mharc-grub-devel@gnu.org; Thu, 03 May 2007 10:23:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjcCw-0001aN-PN
	for grub-devel@gnu.org; Thu, 03 May 2007 10:22:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjcCv-0001Yt-5w
	for grub-devel@gnu.org; Thu, 03 May 2007 10:22:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjcCv-0001Yo-0y
	for grub-devel@gnu.org; Thu, 03 May 2007 10:22:57 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hjc6N-0007xN-LK
	for grub-devel@gnu.org; Thu, 03 May 2007 10:16:11 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hjc6K-0001Iq-6W
	for grub-devel@gnu.org; Thu, 03 May 2007 16:16:08 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hjc7J-0000TS-3Q
	for grub-devel@gnu.org; Thu, 03 May 2007 16:17:09 +0200
Date: Thu, 3 May 2007 16:17:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070503141708.GA1668@aragorn>
References: <20070501191808.GA19766@aragorn>
	<5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5f4e66f70705030633w2dc3492dtdd34bb69da58fcbd@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: GPT on PC/BIOS computers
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
X-List-Received-Date: Thu, 03 May 2007 14:22:58 -0000

On Thu, May 03, 2007 at 03:33:58PM +0200, Javier Rodríguez Sánchez wrote:
> Hello Robert,
> 
> I have applied the patch to the latest CVS rev. but when I compile grub2 I
> get this error:
> 
> grub_setup-util_i386_pc_grub_setup.o: In function `main':
> /usr/src/grub2/util/i386/pc/grub-setup.c:666: undefined reference to
> `grub_gpt_partition_map_init'
> /usr/src/grub2/util/i386/pc/grub-setup.c:768: undefined reference to
> `grub_gpt_partition_map_fini'
> collect2: ld returned 1 exit status
> make: *** [grub-setup] Error 1

Did you regenerate conf/i386-pc.mk ?

  ruby genmk.rb < conf/i386-pc.rmk > conf/i386-pc.mk

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


