Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0qxJ-0001vq-6l
	for mharc-grub-devel@gnu.org; Mon, 14 Feb 2005 19:52:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0qxH-0001v9-Jl
	for grub-devel@gnu.org; Mon, 14 Feb 2005 19:52:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0qxF-0001u7-T4
	for grub-devel@gnu.org; Mon, 14 Feb 2005 19:52:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0qwj-0001Yv-Ol
	for grub-devel@gnu.org; Mon, 14 Feb 2005 19:52:09 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0qRG-0001Sx-C7
	for grub-devel@gnu.org; Mon, 14 Feb 2005 19:19:38 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id DCB84FE9DE07
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 01:19:37 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	15 Feb 05 00:19:37 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Tue, 15 Feb 2005 01:20:45 +0100
User-Agent: KMail/1.7.1
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200502150120.46030.okuji@enbug.org>
Subject: files in rmk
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
X-List-Received-Date: Tue, 15 Feb 2005 00:52:44 -0000

When you add new files into a variable in rmk files, please keep the 
filenames sorted alphabetically. Otherwise it is very hard to know what 
are included and what are not. I fixed grub_emu_SOURCES in i386-pc.rmk 
but didn't do the others, since it takes too much time to fix them 
manually. I will fix them when I feel that I want to do something 
boring.

Okuji


