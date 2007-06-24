Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I2KCw-0007bd-RH
	for mharc-grub-devel@gnu.org; Sun, 24 Jun 2007 01:00:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I2KCv-0007af-7P
	for grub-devel@gnu.org; Sun, 24 Jun 2007 01:00:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I2KCt-0007aT-BB
	for grub-devel@gnu.org; Sun, 24 Jun 2007 01:00:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I2KCt-0007aQ-4X
	for grub-devel@gnu.org; Sun, 24 Jun 2007 01:00:15 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I2KCs-0002gK-L8
	for grub-devel@gnu.org; Sun, 24 Jun 2007 01:00:14 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1213326ugf
	for <grub-devel@gnu.org>; Sat, 23 Jun 2007 22:00:13 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=E9V3E45jp+CzaKRtkNmVt4Gp4CbP7MQMyqPqWe8NqeWbg8PR/T3afIxVQvnHZYOhBQbNU7yQIHOjUotKUcInq/6fBCuKufV0Id7Hp7ZJil0mDjpnS3UP/pkTouf9uZkFfeR2nWjXSARpHvboQec6WXMzHRHRqTl3ucW/lVnAwQ4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ZC62xUzk6Yhiw6KmUFjAr9a2TiMK5/nD/OwkwYsJMKCRxH3WwrUmAhBSvJy/HLsk+qJlt4O63i/NrgHBAtAFGl+b24KfUOUuEwyJxl7mHXnap45Z8pkDf0auGKJ5dmV+t92nFM/LVl/fexJwfcS6xQg6rVl2X7X2+lCbhEMy6Nw=
Received: by 10.78.193.19 with SMTP id q19mr2106485huf.1182661213499;
	Sat, 23 Jun 2007 22:00:13 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 23 Jun 2007 22:00:13 -0700 (PDT)
Message-ID: <8c0c43de0706232200h73f5d857t3cb4fae3f655ddbb@mail.gmail.com>
Date: Sun, 24 Jun 2007 01:00:13 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070624045135.GA8487@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706232131t48e63e45jf99963529a2f2304@mail.gmail.com>
	<20070624045135.GA8487@ws3.vdp.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Loading boot image retrieved from CD-ROM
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
X-List-Received-Date: Sun, 24 Jun 2007 05:00:17 -0000

On 24/06/07, Bean <bean123@126.com> wrote:
> Maybe the image overwrites code in statrt.S after it's copied to 0x7c00. To
> verify, you can print the address of function like grub_eltorito_boot,
> grub_gate_a20 and prot_to_real, see if they're within range of 0x7c00 to
> 0x7c00 + image length.

I don't have access from C code to grub_gate_a20 or prot_to_real
(unless I don't include the right header files)... However
grub_eltorito_boot ends up being at address 0x872c

I happen to copy 4 sectors, 2048 bytes each, so it would definitely
overwrite the code for grub_eltorito_boot.

So, what do I do in this case? The eltorito specs say the code should
reside at segment 7c0h...

-- 
Alex Roman <alex.roman@gmail.com>


