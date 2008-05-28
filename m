Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1MEc-0002J3-Qu
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:02:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1MEb-0002Hd-B1
	for grub-devel@gnu.org; Wed, 28 May 2008 10:02:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1MEa-0002Gd-Nr
	for grub-devel@gnu.org; Wed, 28 May 2008 10:02:32 -0400
Received: from [199.232.76.173] (port=55768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1MEa-0002GS-IM
	for grub-devel@gnu.org; Wed, 28 May 2008 10:02:32 -0400
Received: from aybabtu.com ([69.60.117.155]:48939)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1MEa-0001fD-Hd
	for grub-devel@gnu.org; Wed, 28 May 2008 10:02:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K1MEA-0006op-F1
	for grub-devel@gnu.org; Wed, 28 May 2008 16:02:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K1ME3-0007Af-Cy
	for grub-devel@gnu.org; Wed, 28 May 2008 16:01:59 +0200
Date: Wed, 28 May 2008 16:01:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080528140159.GF26495@thorin>
References: <200805221557.00974.michael@gorven.za.net>
	<200805271324.53904.michael@gorven.za.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200805271324.53904.michael@gorven.za.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: LUKS Cryptography Support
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
X-List-Received-Date: Wed, 28 May 2008 14:02:33 -0000

On Tue, May 27, 2008 at 01:24:47PM +0200, Michael Gorven wrote:
> Here is an initial version of my LUKS patch. I still need to clean some things 
> up, but I'd like to get some feedback regarding the design of the patch and 
> things like coding style. I currently have the following ciphers, hashes and 
> cipher modes implemented:
> 
> Ciphers: AES, CAST5, Serpent, Twofish
> Hashes: MD5, SHA1, SHA256, SHA512
> Modes: ECB, CBC-plain, CBC-ESSIV
> 
> Can someone please advise me on the issues I brought up in my previous 
> message?

Sorry for the delay.  I appreciate your effort on this.  Will reply to your
other mail now.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


