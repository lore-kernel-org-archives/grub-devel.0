Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gox88-0006ES-3v
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 02:11:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gox84-0006Bj-I4
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:11:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gox80-00069a-5t
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:11:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gox7z-00069C-Gi
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:11:39 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gox7z-0003GQ-9j
	for grub-devel@gnu.org; Tue, 28 Nov 2006 02:11:39 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 8D4953CCA0181
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 11:02:30 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5FDCF3CCA017B
	for <grub-devel@gnu.org>; Tue, 28 Nov 2006 11:02:30 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 28 Nov 2006 08:11:37 +0100
User-Agent: KMail/1.8.2
References: <1163466980.1801.44.camel@basalt>
	<200611250356.51500.okuji@enbug.org>
	<87irh1bz5z.wl%jeroen@vrijschrift.org>
In-Reply-To: <87irh1bz5z.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611280811.38093.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.015342, version=0.17.2
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Tue, 28 Nov 2006 07:11:45 -0000

On Sunday 26 November 2006 23:50, Jeroen Dekkers wrote:
> Nothing prevents you from writing a C library - the POSIX and C
> standards are available independently. Yet the C library is under
> LGPL. Also nothing prevents you from writing an ogg vorbis
> implementation, but the FSF advocated the BSD license for ogg vorbis
> however.
>
> What RMS said is that the GPL isn't an end itself. I agree with that,
> and I think the BSD license is more suitable for the multiboot header
> files and/or multiboot example kernel than the GPL.

You are right at the point that we adopt weaker licenses by compromise from 
time to time. But you completely miss the point that code in GRUB is not 
meant to be used for other projects. So we have no reason to compromise in 
GRUB.

Okuji


