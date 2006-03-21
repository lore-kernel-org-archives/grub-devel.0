Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FLnvB-0007eh-O9
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2006 15:57:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FLnv9-0007du-My
	for grub-devel@gnu.org; Tue, 21 Mar 2006 15:57:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FLnv6-0007d0-RY
	for grub-devel@gnu.org; Tue, 21 Mar 2006 15:57:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FLnv6-0007cx-N5
	for grub-devel@gnu.org; Tue, 21 Mar 2006 15:57:36 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FLnvA-0001Xd-0K
	for grub-devel@gnu.org; Tue, 21 Mar 2006 15:57:40 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 8D6813C78CC35
	for <grub-devel@gnu.org>; Tue, 21 Mar 2006 23:01:14 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 63BAD3C78CC30
	for <grub-devel@gnu.org>; Tue, 21 Mar 2006 23:01:14 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 21 Mar 2006 21:57:25 +0100
User-Agent: KMail/1.8.2
References: <000e01c64c70$e0f5efa0$6401a8c0@who7>
In-Reply-To: <000e01c64c70$e0f5efa0$6401a8c0@who7>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200603212157.25168.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.194773, version=0.17.2
Subject: Re: Lzo configure failure.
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
X-List-Received-Date: Tue, 21 Mar 2006 20:57:40 -0000

On Monday 20 March 2006 23:51, Gregg C Levine wrote:
> Actually libraries such as the LZO one belong in /usr/lib not
> usr/local/lib (Note my correct spelling.) that might be most of
> his/your problems.

It is interesting when this changed. In the past, the standard location for 
add-on packages were always /usr/local, even with GNU/Linux.

Okuji


