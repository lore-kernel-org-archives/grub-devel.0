Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HaAZz-0007OK-O2
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2007 09:03:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HaAZx-0007OC-Vw
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:03:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HaAZw-0007Nw-G6
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:03:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HaAZw-0007Nt-BQ
	for grub-devel@gnu.org; Sat, 07 Apr 2007 09:03:40 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HaAWK-00045I-S2
	for grub-devel@gnu.org; Sat, 07 Apr 2007 08:59:57 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id C9C7D3CEC3C6F
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 18:47:02 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A646E3CEC3C6E
	for <grub-devel@gnu.org>; Sat,  7 Apr 2007 18:47:02 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 7 Apr 2007 14:59:50 +0200
User-Agent: KMail/1.8.2
References: <e12e59640703240526g5e9c112di550962f312f910b8@mail.gmail.com>
	<200703282045.14142.okuji@enbug.org>
	<1175135734.27498.5.camel@colyT43.site>
In-Reply-To: <1175135734.27498.5.camel@colyT43.site>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200704071459.50899.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000006, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Two SoC ideas (comments are welcome!)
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
X-List-Received-Date: Sat, 07 Apr 2007 13:03:42 -0000

On Thursday 29 March 2007 04:35, coly wrote:
> This is a good idea. The new structures can do what "modaddr" command
> can, but more flexible.

It is a bit different. The argument about "modaddr" was to specify explicitly 
where modules will be loaded, so that an OS image does not have to care about 
relocations later. On the other hand, even if a boot loader passes 
information in a more convenient way, an OS image still needs to relocate 
modules, if modules must reside at certain addresses.

Okuji


