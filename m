Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GfWwe-0000PI-H1
	for mharc-grub-devel@gnu.org; Thu, 02 Nov 2006 02:25:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GfWwc-0000P0-BU
	for grub-devel@gnu.org; Thu, 02 Nov 2006 02:24:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GfWwa-0000OG-QW
	for grub-devel@gnu.org; Thu, 02 Nov 2006 02:24:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GfWwa-0000OD-Nh
	for grub-devel@gnu.org; Thu, 02 Nov 2006 02:24:56 -0500
Received: from [66.249.92.173] (helo=ug-out-1314.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GfWwa-0000G3-LH
	for grub-devel@gnu.org; Thu, 02 Nov 2006 02:24:56 -0500
Received: by ug-out-1314.google.com with SMTP id j3so64205ugf
	for <grub-devel@gnu.org>; Wed, 01 Nov 2006 23:24:55 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=E8Akdz/MzgbwYX5oR1B4hTQijlJQ2hjcL0DeX7ciwh2cHK2h3gc1GzPcfBNLW+Oi+GbGfj/LBQRLgLZ8OYUG1DbD/vbZ9FIpjYoXoNqj7hL1WpGPIaM1EegYUtzZ15zglUtl1AZnZneG/ht7PuMVf4WE80cKRpNydkenbdUiH8s=
Received: by 10.66.216.6 with SMTP id o6mr162276ugg.1162452295152;
	Wed, 01 Nov 2006 23:24:55 -0800 (PST)
Received: by 10.66.218.11 with HTTP; Wed, 1 Nov 2006 23:24:55 -0800 (PST)
Message-ID: <7e62748d0611012324k473c2882lb429593ef5b4e3f5@mail.gmail.com>
Date: Thu, 2 Nov 2006 16:24:55 +0900
From: "Brandon Sho" <borochan@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Cc: henman@it.to-be.co.jp
Subject: configure failure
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
X-List-Received-Date: Thu, 02 Nov 2006 07:24:58 -0000

Current status of grub2 (October Snapshot)  on cygwin:

Error:   --> configure failure
Note: This same error was reported on cygwin last year !!

I would like to get it fixed now.   Here are the details:

----------------  Below are the last 2 lines output by the
---- grub2 configure script, before it commits harakiri.
checking whether objcopy works for absolute addresses... no
configure: error: GRUB requires a working absolute objcopy; upgrade
your binutils
----------------

The "upgrade your binutils" in the error message is certainly
inappropriate, becuase I have a reasonable new version.  To wit: GNU
objcopy 2.17.50 20060817.   And you shouldn't require anything newer
than that.

Is it possible that the configure script testing for absoluteness is wrong?
Or that cygwin can not handle absolutes (which is nonsense since thats
machine level).

Please look into this GRUB2  build failure.  I'll help you to setup a
cygwin system if you wnat to duplicate this.. or test for you here, if
you give me some clues.

I await your considered response.

Thanks,
   d.j.


