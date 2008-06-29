Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD0rb-0005yH-PK
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 13:38:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD0rZ-0005uc-1c
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:38:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD0rX-0005t1-PR
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:38:55 -0400
Received: from [199.232.76.173] (port=54350 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD0rX-0005sy-MP
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:38:55 -0400
Received: from aybabtu.com ([69.60.117.155]:33769)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KD0rX-0001S1-A7
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:38:55 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KD0o1-0001hM-AU
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:35:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KD0r0-0000XJ-Bm
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:38:22 +0200
Date: Sun, 29 Jun 2008 19:38:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080629173822.GB1982@thorin>
References: <1214601899.9513.58.camel@dv> <20080629112911.GD2347@thorin>
	<48678CCC.9050305@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48678CCC.9050305@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC PATCH] Sector 2 of non-embedded core.img: write early or
	patch later?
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
X-List-Received-Date: Sun, 29 Jun 2008 17:38:57 -0000

On Sun, Jun 29, 2008 at 04:23:24PM +0300, Vesa Jääskeläinen wrote:
> 
> This also relates to problem with installing to MBR and there is no room 
> for embedding core.img there. I have been using USB stick where there is 
> not enough room for core.img what I want to store there. So only option 
> is to leave core.img to filesystem and install MBR.

But then you can add an empty partition (type 0x00) starting at sector 63,
and grub-setup will overwrite it.

Or you could leave that region unpartitioned.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


