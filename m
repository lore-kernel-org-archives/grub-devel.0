Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JC0rA-0008Tt-Ei
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2008 17:54:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JC0r9-0008SY-34
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:54:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JC0r8-0008Rp-GG
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:54:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JC0r8-0008RS-AB
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:54:06 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JC0r7-0003bp-Tp
	for grub-devel@gnu.org; Mon, 07 Jan 2008 17:54:06 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 695463EB24
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 23:59:06 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 7 Jan 2008 23:54:04 +0100
User-Agent: KMail/1.9.4
References: <200710141556.22613.plr.vincent@gmail.com>
	<200801070000.02943.okuji@enbug.org>
	<20080107091903.GA25426@thorin>
In-Reply-To: <20080107091903.GA25426@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801072354.04757.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [non-finalised patch] reiserfs handling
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
X-List-Received-Date: Mon, 07 Jan 2008 22:54:07 -0000

On Monday 07 January 2008 10:19, Robert Millan wrote:
> Great!  I see that you fixed the endianess issues.
>
> I'll push this to Debian sid ASAP.

I hope I have fixed all the endianness issues, but I am not sure yet. Perhaps 
I need to clean up the code further.

BTW, I noticed that make distcheck didn't work. I added missing files into 
DISTLIST, but it still fails, because update-grub and some related files are 
not deleted after make uninstall. Maybe you know how to fix this?

Okuji


