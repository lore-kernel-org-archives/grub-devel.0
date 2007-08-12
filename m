Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKG5d-0001gx-A5
	for mharc-grub-devel@gnu.org; Sun, 12 Aug 2007 12:14:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKG5a-0001gI-DH
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:14:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKG5Y-0001g0-9t
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:14:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKG5Y-0001fv-19
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:14:48 -0400
Received: from nf-out-0910.google.com ([64.233.182.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1IKG5X-0001Wo-Pt
	for grub-devel@gnu.org; Sun, 12 Aug 2007 12:14:47 -0400
Received: by nf-out-0910.google.com with SMTP id f5so454229nfh
	for <grub-devel@gnu.org>; Sun, 12 Aug 2007 09:14:46 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=oTdZkMuAC1RJCM1HhAp/I4JLb9HhZEQ6I2JiHXvOQ8h45FCqoGPIvC1yDqJxBOxAKo6LN+9OKP14brOZen/xXfbFiTZvNdYegPaqWdldqErgZc5MbhVNDsWBq9uKN4FZyoC1hbA9x9nMmIprTDSGSASfSeIAThYtJpZKxr/m/Zg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=cv7ruEWVI1JM9z5mfExC+4p+9w6QSSo7VFpVaqr++Bvh9KhcQafmfh+kyQOufTyO4UQSCnkIJGe0PlXN5MB3bniDz7Eip6GBiKNutaNWxhWpj4qqolQa4vObQGYNJH33WVPK1EMkTi1n9XSqsNXDpZ8BWU5yx01tgQsqal70bPk=
Received: by 10.86.97.7 with SMTP id u7mr4025943fgb.1186935286603;
	Sun, 12 Aug 2007 09:14:46 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Sun, 12 Aug 2007 09:14:46 -0700 (PDT)
Message-ID: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
Date: Sun, 12 Aug 2007 12:14:46 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Using GRUB2 for booting from CD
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
X-List-Received-Date: Sun, 12 Aug 2007 16:14:51 -0000

Hello list,

I've managed to (finally :( ) use GRUB2 as a bootloader on a CD-ROM.
It loads the kernel and all modules I tell grub-mkimage to include.

The problem is that it doens't know how to mount the root to be able
to load other modules, read configuration files, etc. There is an
iso9660 already there, but how can I tell grub2 to actually mount the
CD-ROM drive as an iso9660 filesystem?


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


