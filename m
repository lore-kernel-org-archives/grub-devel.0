Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlrVX-0002P7-83
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2009 17:16:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlrVU-0002Oc-I7
	for grub-devel@gnu.org; Mon, 23 Mar 2009 17:16:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlrVP-0002O6-LR
	for grub-devel@gnu.org; Mon, 23 Mar 2009 17:16:27 -0400
Received: from [199.232.76.173] (port=59704 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlrVP-0002O3-Fo
	for grub-devel@gnu.org; Mon, 23 Mar 2009 17:16:23 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:54453)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1LlrVP-0000Fh-5B
	for grub-devel@gnu.org; Mon, 23 Mar 2009 17:16:23 -0400
Received: by fxm10 with SMTP id 10so1850429fxm.42
	for <grub-devel@gnu.org>; Mon, 23 Mar 2009 14:16:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3GhX2buGdZS1mEuysBRhb1X8COLA2g86s7L3veK0Psw=;
	b=K34fip/O8FPSbmAbHiLrj4tZERbNnTAD+Ye0s/yaCY1GO6SfzHRDJe2BBnSKRdN7cw
	7lCXD8VLOadW4OGgCTNu7XpermEuoEV1vYkkakuA1ZFTx/6iCx9r0qJ0NOS6SNpi7wAZ
	8U3d7aU0fYQOYGiOn3zlpLBqs/RfFjPo1J9Uw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Yn6W9E6lJ12aEqhTt27bqkH8tSV6MaUfiC9ku3MfFbW/mhs+Ws3R0SdF6qsNdI0MSM
	X9HYGxbGF5R69LJf85IqYYYiMChs3Sbjw78JvvTCcwEfw23aSHZjNYzPjZPpinZvEdC1
	g/kBvyrGtnc+oBxM6zTgpmmCW02AdjGZQWai8=
MIME-Version: 1.0
Received: by 10.204.113.198 with SMTP id b6mr2649667bkq.115.1237842980741; 
	Mon, 23 Mar 2009 14:16:20 -0700 (PDT)
In-Reply-To: <49C780C3.4010403@gmail.com>
References: <49C780C3.4010403@gmail.com>
Date: Mon, 23 Mar 2009 23:16:20 +0200
Message-ID: <fd8d61830903231416m4f61e791vd8dc0add241113b0@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot on EFI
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
X-List-Received-Date: Mon, 23 Mar 2009 21:16:29 -0000

Vladimir,

First of all I'd like to say thank you for a quick feedback and development.

I  tried to apply your patches and test it on my Apple Xserve Intel 32 bit.
I've done following;

# svn co svn://svn.sv.gnu.org/grub/trunk/grub2
# cd ./grub2
# patch -b -p1 < ./uppermem.diff
patching file conf/i386.rmk
patching file lib/i386/uppermem.c
 --- it's Ok
 --- Than
#  patch -b -p1 < ./efiboot.diff
patching file conf/common.rmk
Hunk #1 succeeded at 503 (offset -4 lines).
patching file conf/i386-coreboot.rmk
Hunk #1 succeeded at 99 with fuzz 2 (offset -3 lines).
Hunk #2 succeeded at 200 (offset -10 lines).
patching file conf/i386-efi.rmk
Hunk #1 FAILED at 80.
Hunk #2 FAILED at 103.
...
etc.


I would like to ask you for what revision of grub2 this patches where done?
Do I have to checkout any specific branch of grub2?

Thank you in advance.

2009/3/23 phcoder <phcoder@gmail.com>:
> Hello. Here is an initial version of patch for booting multiboot kernels on
> i386-efi. No Changelog yet because it's not for inclusion yet.
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


