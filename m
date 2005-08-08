Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E291R-0006Fz-UE
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 10:54:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E291N-0006EI-Kn
	for grub-devel@gnu.org; Mon, 08 Aug 2005 10:54:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E291K-0006Ck-46
	for grub-devel@gnu.org; Mon, 08 Aug 2005 10:54:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E291J-0006BT-S3
	for grub-devel@gnu.org; Mon, 08 Aug 2005 10:54:29 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E29BA-0005yu-UG
	for grub-devel@gnu.org; Mon, 08 Aug 2005 11:04:41 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0B9EAFFC1FE0
	for <grub-devel@gnu.org>; Mon,  8 Aug 2005 16:50:31 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	8 Aug 05 14:50:30 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 8 Aug 2005 16:49:34 +0200
User-Agent: KMail/1.7.2
References: <42F72A1A.3090605@gmail.com> <87fytkfy6l.fsf@student.han.nl>
In-Reply-To: <87fytkfy6l.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508081649.34297.okuji@enbug.org>
Subject: Re: [DISCUSSION] Journal playback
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
X-List-Received-Date: Mon, 08 Aug 2005 14:54:35 -0000

On Monday 08 August 2005 13:46, Marco Gerards wrote:
> The size of a filesystem module is now about 4KB.  We do not know yet
> how much the size will increase when journaling is possible.

According to the experience in GRUB Legacy, it will increase the size by 1KB 
or so. Since pre-loaded modules are compressed, it won't be be that much.

> The data should not be written to the filesystem.  Instead the
> journal should be played back for the data that is read.  I am not yet
> sure if it is possible, easy and fast enough.  But I do think it is
> worthwhile to consider journaling support.

It should be feasible, since Jochen succeeded to implement journaling support 
for ReiserFS in GRUB Legacy. In GRUB 2, it should be much easier, because we 
can use more memory dynamically.

Okuji


