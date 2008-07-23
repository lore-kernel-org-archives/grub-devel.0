Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLlFS-0006dl-C8
	for mharc-grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLlFR-0006dP-Bd
	for grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLlFP-0006cZ-KH
	for grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:44 -0400
Received: from [199.232.76.173] (port=60117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLlFP-0006cT-A9
	for grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:43 -0400
Received: from lethe.ofobscurity.com ([64.85.165.57]:59426)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1KLlFP-00069v-1N
	for grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:43 -0400
Received: from user-160u3tu.cable.mindspring.com ([76.15.15.190]
	helo=anan7.local) by lethe.ofobscurity.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1KLlFJ-0006Ho-Lz
	for grub-devel@gnu.org; Wed, 23 Jul 2008 16:47:37 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 23 Jul 2008 16:47:42 -0400
User-Agent: KMail/1.9.9
References: <200804131734.50447.Chris.Knadle@coredump.us>
	<20080722234800.7ebar1eoro40c0w8-cebfxv@webmail.spamcop.net>
	<200807231510.38838.Chris.Knadle@coredump.us>
In-Reply-To: <200807231510.38838.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807231647.42719.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Wed, 23 Jul 2008 20:47:45 -0000

On Wednesday 23 July 2008, Chris Knadle wrote:
> Right now part_map_iterate() detects an Apple partition based on Sector 0
> [which is unavoidable, since Sector 0 is not going to have an HFS+ magic
> number]

   Sorry, I meant *partition 0*, not Sector 0...

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


