Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BONk2-0006ch-Cd
	for mharc-grub-devel@gnu.org; Thu, 13 May 2004 17:27:46 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BONk0-0006cY-LP
	for grub-devel@gnu.org; Thu, 13 May 2004 17:27:44 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BONjU-0006XN-LW
	for grub-devel@gnu.org; Thu, 13 May 2004 17:27:43 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BONjU-0006X1-27
	for grub-devel@gnu.org; Thu, 13 May 2004 17:27:12 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id F1B9C1EACAB51
	for <grub-devel@gnu.org>; Thu, 13 May 2004 17:27:08 -0400 (EDT)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 13 May 2004 23:30:45 +0200
User-Agent: KMail/1.5.3
References: <87ekpoe3qx.fsf@marco.marco-g.com>
In-Reply-To: <87ekpoe3qx.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200405132330.45053.okuji@enbug.org>
Subject: Re: UFS support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 May 2004 21:27:45 -0000

On Thursday 13 May 2004 17:38, Marco Gerards wrote:
> - minixfs

If you can, please add support for version 2 as well. Currently, GRUB 
Legacy supports only version 1 (I have a patch for version 2 locally, 
though).

> If I forgot to mention one important filesystem, please tell me.
> Requests for less important are of course welcome, but do not expect
> anything.

Probably these are less important, but some people would want these:

- cramfs
- squashfs
- jffs
- jffs2
- ntfs

Regards,
Okuji



