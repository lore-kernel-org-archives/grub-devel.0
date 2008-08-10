Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSBrL-0006Jg-97
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 10:25:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSBrJ-0006Fw-7A
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:25:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSBrI-0006En-7R
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:25:24 -0400
Received: from [199.232.76.173] (port=42246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSBrI-0006Eb-4D
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:25:24 -0400
Received: from aybabtu.com ([69.60.117.155]:58208)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSBrH-0006BB-Vi
	for grub-devel@gnu.org; Sun, 10 Aug 2008 10:25:24 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSBjT-0002X8-IW
	for grub-devel@gnu.org; Sun, 10 Aug 2008 16:17:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSBq7-0007IG-0C
	for grub-devel@gnu.org; Sun, 10 Aug 2008 16:24:11 +0200
Date: Sun, 10 Aug 2008 16:24:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080810142410.GA27953@thorin>
References: <489DB3DC.3D78A2.11538@m12-76.163.com>
	<2258D5C39FDA4FB49A573546AE4DF3CE@hp2003>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2258D5C39FDA4FB49A573546AE4DF3CE@hp2003>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Decompressing error on latest rev. of svn?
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
X-List-Received-Date: Sun, 10 Aug 2008 14:25:25 -0000

On Sun, Aug 10, 2008 at 05:54:27PM +0800, y.volta wrote:
> Hi,
> 
>     i check-out the latest revsion, and confiure it using all default settings, but i failed to get the core.img to run.
> by using the bochdbg, i get to know the decompress with sth. wrong, when  i jump to the grub_main(), the 
> debug screen shows me "CPU_LOOP 1", the asm code is: "int 0xe8". - i tried both lzo and lzma mode.
> (i noticed that, when using lzo mode, after "call lzo1x_decompress", the eax = -8)
>    i tried the rev.1699 in the same build evn, things are OK.
> 
>    is there something wrong i've made? any suggestion?

I don't recall that GRUB 2 has ever worked well in Bochs.  Not sure if it's a
GRUB bug or a Bochs bug.  Anyway, if you can trace it down, this would be
helpful for others.

Can you determine the precise change that broke it between r1699 and HEAD?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


