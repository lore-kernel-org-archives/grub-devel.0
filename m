Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtFtk-0003br-Ju
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtFtj-0003bN-LU
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtFti-0003bB-9A
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:02 -0400
Received: from [199.232.76.173] (port=40637 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtFti-0003b8-3V
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:02 -0400
Received: from mx20.gnu.org ([199.232.41.8]:14769)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1LtFth-0001Bd-LH
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:01 -0400
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtFth-0006ad-2b
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:44:01 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 45D9735C4AC;
	Sun, 12 Apr 2009 23:38:50 -0700 (PDT)
Date: Sun, 12 Apr 2009 23:38:50 -0700 (PDT)
Message-Id: <20090412.233850.213733465.davem@davemloft.net>
To: grub-devel@gnu.org, okuji@enbug.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090411.044644.82196010.davem@davemloft.net>
References: <20090411.010831.253612421.davem@davemloft.net>
	<200904111923.23652.okuji@enbug.org>
	<20090411.044644.82196010.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: 
Subject: Re: [PATCH]: grub: Allow to control objcopy '-B' argument from
 foo.rmk files.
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
X-List-Received-Date: Mon, 13 Apr 2009 06:44:03 -0000

From: David Miller <davem@davemloft.net>
Date: Sat, 11 Apr 2009 04:46:44 -0700 (PDT)

> From: "Yoshinori K. Okuji" <okuji@enbug.org>
> Date: Sat, 11 Apr 2009 19:23:23 +0900
> 
>> On Saturday 11 April 2009 17:08:31 David Miller wrote:
>>> This patch allows a platform to specify the image file output
>>> format, it also adds the --strip-unneeded option to the objcopy
>>> invocation as well.
>> 
>> IIRC, --strip-unneeded was dangerous.
> 
> I would like to have information about this :-)
 ...
>>> I've left the i386-pc.mk portion of this patch out of the posting,
>>> but rest assured I will check that part in once this gets an ACK :-)
>> 
>> I don't like "IMG_FMT". How about "FORMAT"? If too ambiguous, "IMAGE_FORMAT". 
>> I prefer not to use uncommon abbrevs.
> 
> That's fine with me, I'll update the patch once the strip issue
> is resolved.

In the name of progress I've commited these changes, with the
recommended use of *_FORMAT instead of *_IMG_FMT.

If this stripping of the resulting image is found to cause a
real problem, we can revert that part of the change and work
out a solution.

Thanks.


