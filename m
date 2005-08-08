Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E299d-0008RO-EH
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 11:03:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E299X-0008O7-Qf
	for grub-devel@gnu.org; Mon, 08 Aug 2005 11:03:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E299V-0008Mw-Sq
	for grub-devel@gnu.org; Mon, 08 Aug 2005 11:02:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E299V-0008Ic-2J
	for grub-devel@gnu.org; Mon, 08 Aug 2005 11:02:57 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E29GI-0006QY-IE
	for grub-devel@gnu.org; Mon, 08 Aug 2005 11:09:58 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9200CFFC1FE0
	for <grub-devel@gnu.org>; Mon,  8 Aug 2005 16:55:48 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	8 Aug 05 14:55:48 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 8 Aug 2005 16:54:51 +0200
User-Agent: KMail/1.7.2
References: <42F72A1A.3090605@gmail.com> <87fytkfy6l.fsf@student.han.nl>
	<42F74FAF.8020005@gmail.com>
In-Reply-To: <42F74FAF.8020005@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508081654.51495.okuji@enbug.org>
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
X-List-Received-Date: Mon, 08 Aug 2005 15:03:03 -0000

On Monday 08 August 2005 14:27, Vladimir Serbinenko wrote:
> It'll give for sure considerable amount of work but the question if
> it'll give real advantages?

Yes, it does. Especially when the implementation of a journaling is loose, the 
superblock of a journaling filesystem often breaks, when you cut the power 
supply while your OS is replaying a journal. In this case, GRUB cannot read 
anything from the filesystem, because the metadata of the root directory is 
corrupted. Due to this, ext3 is more fragile than ext2, in my experience.

Okuji


