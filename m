Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Esoor-0002n8-2P
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 17:03:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Esooo-0002lL-VF
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:03:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Esooh-0002gl-2N
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:03:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Esoog-0002gc-SK
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:03:10 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsopS-0002lJ-1I
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:03:58 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EsonA-0002DJ-KF
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:01:36 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <E1EqYHm-0001Wi-H3@savannah.gnu.org>
References: <E1EqYHm-0001Wi-H3@savannah.gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <c55100e19fd6024444e9ac3126247948@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 31 Dec 2005 16:01:28 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792170edcd8a4b7c601b685bd5b3caf696350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: HFS+ support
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
X-List-Received-Date: Sat, 31 Dec 2005 22:03:19 -0000

On Dec 25, 2005, at 9:59 AM, Marco Gerards wrote:

> 	Add support for Apple HFS+ filesystems.

Thanks very much for committing this!

However, all normal HFS+ filesystems are wrapped in a plain HFS 
filesystem. Therefore, the HFS+ filesystem code is never used, and 
instead we get the "Where_have_all_my_files_gone?" HFS crap. How can we 
fix this?

-Hollis



