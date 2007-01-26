Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HAVy5-0003AR-GG
	for mharc-grub-devel@gnu.org; Fri, 26 Jan 2007 13:38:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HAVy3-0003AM-S5
	for grub-devel@gnu.org; Fri, 26 Jan 2007 13:38:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HAVy1-0003AA-H8
	for grub-devel@gnu.org; Fri, 26 Jan 2007 13:38:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HAVy1-0003A7-6K
	for grub-devel@gnu.org; Fri, 26 Jan 2007 13:38:29 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HAVy0-000363-Oq
	for grub-devel@gnu.org; Fri, 26 Jan 2007 13:38:29 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 540CD3CD80E19
	for <grub-devel@gnu.org>; Fri, 26 Jan 2007 22:55:00 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 309D53CD80E17
	for <grub-devel@gnu.org>; Fri, 26 Jan 2007 22:55:00 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 26 Jan 2007 19:38:26 +0100
User-Agent: KMail/1.8.2
References: <1169724331.3386.51.camel@pluto>
	<200701261258.20645.okuji@enbug.org> <8764at6alp.fsf@xs4all.nl>
In-Reply-To: <8764at6alp.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200701261938.27058.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.003370, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Making use of argp in GRUB utilities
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
X-List-Received-Date: Fri, 26 Jan 2007 18:38:32 -0000

On Friday 26 January 2007 17:01, Marco Gerards wrote:
> There is the library you mentioned and the argp implementation from
> gnulib.  I personally prefer gnulib, because we don't have to worry
> about copyright at all in this case.  But I agree, including it so
> things work on BSD is prefered.

Yes, it is a good idea to steal code from gnulib. Gnulib exists for the very 
purpose.

Okuji


