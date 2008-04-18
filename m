Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmpU1-0000b7-Az
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 08:14:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmpTy-0000Zd-N5
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:14:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmpTw-0000Yd-Ng
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:14:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmpTw-0000YY-CP
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:14:20 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JmpTv-0006R2-Ve
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:14:20 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JmpTu-0003a9-L2
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:14:19 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JmpTY-0007L3-MN
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:13:56 +0200
Date: Fri, 18 Apr 2008 14:13:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080418121356.GA27967@thorin>
References: <1208212240.3971.48.camel@localhost.localdomain>
	<20080415133805.GG21548@thorin>
	<1208433201.770.43.camel@localhost.localdomain>
	<20080417201107.GB13794@thorin>
	<20080417222114.reel0vq6f40gsskc@webmail.spamcop.net>
	<20080418113259.GD26239@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080418113259.GD26239@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Make gdb debugging a bit less painful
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
X-List-Received-Date: Fri, 18 Apr 2008 12:14:23 -0000

On Fri, Apr 18, 2008 at 01:32:59PM +0200, Robert Millan wrote:
> -	jmp EXT_C(cmain)
> +	jmp EXT_C(grub_main)

Or maybe that should be a "call" instead..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


