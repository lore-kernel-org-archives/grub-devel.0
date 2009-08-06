Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ0Uz-00017E-Rw
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 06:47:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ0Uu-00015h-EM
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:47:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ0Uo-00013h-Nv
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:46:59 -0400
Received: from [199.232.76.173] (port=45900 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ0Un-00013U-Ua
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:46:54 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:36864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZ0Un-0005TK-7c
	for grub-devel@gnu.org; Thu, 06 Aug 2009 06:46:53 -0400
Received: by mail-fx0-f205.google.com with SMTP id 1so443057fxm.31
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 03:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=VqVYd6YTTQwiCIkUPGmxMNFUJ9yD+lmR0Vm2cMuyzuc=;
	b=C680w0S7QHOBPC6nO618S0CAZMgAk1FMxvZY+DfIjebhTxgRO7cGKT7S4PdBfwIKiD
	W9cCrQod7CgRLe6l2JvXRSncCFIV7qsoqzLrFXkA3SKITlGMoVCgnu+xbrKCJhaWkLw4
	+ZI2LRNPUoB6/t9a5bbwfp1TNdPw1TKBVmdr8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=psqIx/Z+wBTuAIXnJaqzKo95PjqvFuVpVnjN1aAei81PAXYck7VP3a/EDYs+FngJjg
	JBxAUj/9NyYNjBhYm/OczU9ZoGGzPp7i1MS4VWpwDWwcljhzWicAHPwNtpFF7hkTsXHL
	z08tYBxgZeW0/Fq9rPJXMYElfP3EpBARyjsAI=
MIME-Version: 1.0
Received: by 10.204.66.17 with SMTP id l17mr1278963bki.108.1249555612200; Thu, 
	06 Aug 2009 03:46:52 -0700 (PDT)
In-Reply-To: <5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
Date: Thu, 6 Aug 2009 12:46:52 +0200
Message-ID: <d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 10:47:01 -0000

>> It's not an issue. Just bypass the syslinux and boot the kernel you
>> want with options you want and initrd you want using linux and initrd
>> commands
>>> Thanks
>>>
>
> I have done that and here is the menu entry
>
> ```````````````````
> menuentry "gparted"
> {
> loopback loop (hd0,2)/gparted-live-0.4.5-2.iso
> linux (loop)/live/vmlinuz1 union=3Daufs boot=3Dlive noswap noprompt
> vga=3D791 toram ip=3Dfrommedia nolocales isofrom=3D/gparted-live-0.4.5-2.=
iso
> initrd (loop)/live/initrd1.img
> }
> `````````````````````````
>
> and grub reports "invalid magic number " =A0Obviously the
> gparted-live-0.4.5-2.iso is located at the second partition of my usb
> stick and the file system is reiserfs. =A0The options with kernel is
> collected from the syslinux.cfg file
>
Are you sure your kernel /live/vmlinuz1 is correct? Check that iso was
copied correctly (chacksum)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


