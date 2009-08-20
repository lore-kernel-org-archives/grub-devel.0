Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me4mH-0006xX-IX
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:21:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me4mF-0006ww-JZ
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:21:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me4m9-0006ve-NM
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:21:51 -0400
Received: from [199.232.76.173] (port=55068 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me4m9-0006uw-GI
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:21:45 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:58010)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me4m7-0008Rr-9f
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:21:44 -0400
Received: by fxm26 with SMTP id 26so4106129fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 03:21:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=M4lY1LsE8tOL/SoTKiIEKrluRKivNuiE1Pu/dWThYhk=;
	b=GnOG2kvtJ7cd0LgCr1EKsl2W4KFxNHTwhOCKqmE0f/GbXPMJhT1SrhUi1tTz8031yQ
	G07FyG1E6aCsm4i0NMAiRH+axOyK27AxVpk01ujSi2xnGPQGjcBk5dBNJ0eQdMkbG1Us
	9J4QoBBjfvZwA0zw5cNvnCfguXZFWRTn7Er88=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FVGNbK2NKWhOZTZNmHb2XY1a3p2T4wDBPsaDqf8VJt+nk3Tnwbl+BKuPCIisXhBRVw
	PX37CaZp+7Bn8uHj7L14Gn+9wDOQmuRnKFsJ6Fd186+fOUcaor+F8kF+ZeMF/9nybayM
	uYjpWz/snSr9TBECmMI1FnkpYutTgFfehsIfU=
MIME-Version: 1.0
Received: by 10.204.8.13 with SMTP id f13mr5942919bkf.150.1250763700649; Thu, 
	20 Aug 2009 03:21:40 -0700 (PDT)
In-Reply-To: <200908201033.21202.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 12:21:40 +0200
Message-ID: <d7ead6de0908200321v7e0addecqe929cf826fa62715@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 10:21:52 -0000

>>
>> There is hardware for secure key storage which you can put into some
>> card slot or USB and unlike TPM you can also remove it and store
>> separately from the computer which greatly decreases the chance that
>> your data would be compromised if your computer is stolen.
>
> But that doesn't protect the machine (and crypto card) from being physically
> compromised, so it's not the same as TPM.
Oh well, smartcard is breakable but TPM isn't. As for bootchain
coreboot can do it.
>
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


