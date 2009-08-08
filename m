Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZkWd-0007dD-5u
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZkWb-0007bq-JY
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZkWX-0007Wt-1R
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:49 -0400
Received: from [199.232.76.173] (port=39692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZkWW-0007Wj-Tj
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:44 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:46192)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZkWW-00009e-E0
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:44 -0400
Received: by fxm1 with SMTP id 1so1543409fxm.31
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 04:55:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=SiUGSI8IJB6LAcHlOu0PRCPH9bfiZsTT+IRPwHmTsp8=;
	b=mVXJnpAmjfwyL7rPyeD9Tc8n4crbMmnVGtqsxAyZncvBr9F4DKutSSY2l0KOxL51M1
	cHPmN2amVpTVlD/48d+6FTIh9yzcRBDTpPTwPV+c26JWXfE+/z9HIwH5cuFnWjagq2Bp
	5R62aSzoLmb5vVZIwatgK3ixK/86zwVeQz7WM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EZHmTPflVjL+gzn1Phvoc2r3KZCQVmsRK/Fmog3Kfv6TzsEGroi0QOlowxCysvwxUY
	L/NUieRYnxoSeA2d+XjaMImgRhdPPNtrP/HaKeBxBl1BAErTVFhyqGppvruPkQ8Ru+cG
	d4NAJbc1DB8ybBxILT7GCiAqQ1xGBptmuWV0E=
MIME-Version: 1.0
Received: by 10.204.51.65 with SMTP id c1mr4119673bkg.59.1249732543123; Sat, 
	08 Aug 2009 04:55:43 -0700 (PDT)
In-Reply-To: <5FD279B0-A670-4A9F-8F5C-C3A56AAABFAB@zetam.org>
References: <20090802232422.GA23320@thorin> <20090804192715.GA14820@thorin>
	<d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>
	<4A791A24.8050602@t-online.de> <20090807105810.GB6695@thorin>
	<a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
	<20090807114344.GO6695@thorin>
	<5FD279B0-A670-4A9F-8F5C-C3A56AAABFAB@zetam.org>
Date: Sat, 8 Aug 2009 13:55:43 +0200
Message-ID: <d7ead6de0908080455u49f7a03dt369727298e6db695@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Sat, 08 Aug 2009 11:55:49 -0000

> About the command, i think that it will be simpler for the user if we have
> only one command: chainloader (like in grub4dos) that will try to detect the
> type of the bootloader. This is only my personal opinion.
I don't agree with this. chainloader and ntldr don't share the same
syntax: chainloader expects a bootsector whereas ntldr expects an
ntldr ot bootmgr file. GRUB2 is done to break with bad design
decisions of GRUB1 one of them being "kernel" command. GRUB4DOS
follows GRUB1 on this subject.
Additionally people may want to embed chainloader or ntldr into
core.img to be able to have an emergency boot method. For this reason
I consider we should split functionality into 2 modules which requires
2 different commands
>
> Yves Blusseau
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


