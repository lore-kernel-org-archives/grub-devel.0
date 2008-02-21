Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JSIfC-0002CU-FM
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2008 16:09:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JSIfA-0002BM-RU
	for grub-devel@gnu.org; Thu, 21 Feb 2008 16:09:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JSIf6-00027g-Jz
	for grub-devel@gnu.org; Thu, 21 Feb 2008 16:09:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JSIf6-00027Z-DV
	for grub-devel@gnu.org; Thu, 21 Feb 2008 16:09:00 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JSIf6-0005fY-22
	for grub-devel@gnu.org; Thu, 21 Feb 2008 16:09:00 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id E9ABF3D92A
	for <grub-devel@gnu.org>; Thu, 21 Feb 2008 22:17:00 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 21 Feb 2008 22:08:55 +0100
User-Agent: KMail/1.9.4
References: <20080217115240.GB8497@boeglin.org>
In-Reply-To: <20080217115240.GB8497@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802212208.56286.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] fix GRUB_TICKS_PER_SECOND in include/grub/efi/time.h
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
X-List-Received-Date: Thu, 21 Feb 2008 21:09:05 -0000

On Sunday 17 February 2008 12:52, Alexandre Boeglin wrote:
> This small patch fixes grub_get_rtc on EFI architecture. If I understood
> correctly, one minute is 60000 milliseconds, not 3600.

Nope. What's wrong here is the comment but not the code. It should read "This 
is destined to overflow when one hour passes by."

Okuji


