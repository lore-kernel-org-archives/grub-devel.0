Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6kMr-0002uI-7W
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2005 03:35:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6kMk-0002sh-Gk
	for grub-devel@gnu.org; Sun, 21 Aug 2005 03:35:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6kMa-0002qn-9G
	for grub-devel@gnu.org; Sun, 21 Aug 2005 03:35:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6kMX-0002oY-4m
	for grub-devel@gnu.org; Sun, 21 Aug 2005 03:35:25 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E6kGP-0003OC-GT
	for grub-devel@gnu.org; Sun, 21 Aug 2005 03:29:05 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2EC37FF78295
	for <grub-devel@gnu.org>; Sun, 21 Aug 2005 09:28:45 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	21 Aug 05 07:28:44 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 21 Aug 2005 09:27:20 +0200
User-Agent: KMail/1.7.2
References: <200508200739.04549.okuji@enbug.org>
In-Reply-To: <200508200739.04549.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508210927.20885.okuji@enbug.org>
Subject: Re: font in open firmware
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
X-List-Received-Date: Sun, 21 Aug 2005 07:35:43 -0000

On Saturday 20 August 2005 07:39, Yoshinori K. Okuji wrote:
> I have implemented a new function getcharwidth in the terminal interface. I
> updated all terminals for PC but didn't ofconsole. This is only because I
> don't know how it behaves precisely.
>
> According the standard, the default font seems to be
> implementation-dependent. There is an attribute "character-set", but I
> don't know if this is used.
>
> So, in reality, what kind of font is used in Open Firmware? Does it only
> contain US-ASCII or is it like the VGA font? For now, ofconsole does not
> map any Unicode character to another character, but does this work well?

Now I really use getcharwidth in the menu interface. So the menu interface 
will be broken until someone implements getcharwidth for ofconsole.

Okuji


