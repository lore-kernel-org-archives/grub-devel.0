Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPyP3-0000Ij-2O
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2006 04:57:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPyP1-0000IR-Qn
	for grub-devel@gnu.org; Sun, 02 Apr 2006 04:57:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPyOz-0000I3-9a
	for grub-devel@gnu.org; Sun, 02 Apr 2006 04:57:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPyOz-0000Hy-16
	for grub-devel@gnu.org; Sun, 02 Apr 2006 04:57:41 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPyRm-0003YN-7k
	for grub-devel@gnu.org; Sun, 02 Apr 2006 05:00:34 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 7053C3C00627C
	for <grub-devel@gnu.org>; Sun,  2 Apr 2006 12:06:28 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5726E3C004AD1
	for <grub-devel@gnu.org>; Sun,  2 Apr 2006 12:06:27 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 2 Apr 2006 10:57:36 +0200
User-Agent: KMail/1.8.2
References: <86r74i1p66.fsf@borg.borderworlds.dk>
In-Reply-To: <86r74i1p66.fsf@borg.borderworlds.dk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200604021057.36990.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.128688, version=0.17.2
Subject: Re: Problem building grub 1.93 on FreeBSD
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
X-List-Received-Date: Sun, 02 Apr 2006 08:57:44 -0000

On Friday 31 March 2006 19:48, Christian Laursen wrote:
> I am defining LDFLAGS and CFLAGS before running ./configure they do not
> seem to be used when trying to detect LZO.

This should be fixed now in the CVS. However, you must specify BUILD_LDFLAGS 
and BUILD_CFLAGS instead, since the flags must be used to link utilities.

Okuji


