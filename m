Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Felth-0006G8-Rj
	for mharc-grub-devel@gnu.org; Sat, 13 May 2006 00:38:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Feltg-0006G2-Dp
	for grub-devel@gnu.org; Sat, 13 May 2006 00:38:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Feltf-0006Fq-3G
	for grub-devel@gnu.org; Sat, 13 May 2006 00:38:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Felte-0006Fn-UO
	for grub-devel@gnu.org; Sat, 13 May 2006 00:38:30 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FelvX-0001cB-QB
	for grub-devel@gnu.org; Sat, 13 May 2006 00:40:28 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 187CE3C000F41;
	Sat, 13 May 2006 08:05:06 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D6B743C000F40;
	Sat, 13 May 2006 08:05:05 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: Lubomir Kundrak <lkundrak@skosi.org>, grub-devel@gnu.org
Date: Sat, 13 May 2006 06:38:26 +0200
User-Agent: KMail/1.8.2
References: <20060512132007.GA88582@meta.morph.sk>
In-Reply-To: <20060512132007.GA88582@meta.morph.sk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200605130638.26578.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.491147, version=0.17.2
Cc: 
Subject: Re: Debugging GRUB2 with GDB and QEMU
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
X-List-Received-Date: Sat, 13 May 2006 04:38:32 -0000

On Friday 12 May 2006 15:20, Lubomir Kundrak wrote:
> I wrote some GDB macros that might be helpful for people
> that want to debug GRUB 2 modules with QEMU. [1]

Great!

I guess it is necessary to compile the binary with -O0 or -O1 to get a 
reasonable backtrace... I'd appreciate if you can write a HOWTO. :)

Okuji


