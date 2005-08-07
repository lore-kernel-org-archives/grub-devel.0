Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E1mEu-0007jR-Fh
	for mharc-grub-devel@gnu.org; Sun, 07 Aug 2005 10:35:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E1mEs-0007hz-Ls
	for grub-devel@gnu.org; Sun, 07 Aug 2005 10:34:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E1mBm-0006LZ-5k
	for grub-devel@gnu.org; Sun, 07 Aug 2005 10:31:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E1mBR-0005pC-Fd
	for grub-devel@gnu.org; Sun, 07 Aug 2005 10:31:25 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E1mA0-0001BQ-Kb
	for grub-devel@gnu.org; Sun, 07 Aug 2005 10:29:56 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9FCB5FF96FCB
	for <grub-devel@gnu.org>; Sun,  7 Aug 2005 16:16:00 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	7 Aug 05 14:16:00 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 7 Aug 2005 16:15:07 +0200
User-Agent: KMail/1.7.2
References: <200508061704.47518.okuji@enbug.org>
In-Reply-To: <200508061704.47518.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508071615.08363.okuji@enbug.org>
Subject: Re: arch-specific files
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
X-List-Received-Date: Sun, 07 Aug 2005 14:34:59 -0000

On Saturday 06 August 2005 17:04, Yoshinori K. Okuji wrote:
> Hollis put ieee1275.c under the directory kern directly, and I don't feel
> comfortable with this. Even if that file is shared by multiple cpu types,
> it is still arch-dependent.
>
> I'm thinking what directory should be used for this. Usually, we use
> CPU/PLATFORM, so these are possible:
>
> generic/ieee1275
> common/ieee1275
> any/ieee1275
>
> I don't know which is good. What is your opinion?

For now, I just put it in kern/ieee1275.

Okuji


