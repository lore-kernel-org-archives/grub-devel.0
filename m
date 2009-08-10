Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Maaub-0003GV-K0
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 15:52:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaauX-0003DZ-Qb
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:52:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaauS-00037Z-6l
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:52:00 -0400
Received: from [199.232.76.173] (port=51976 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaauS-00037O-42
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:51:56 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:62663)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaauR-00006P-KB
	for grub-devel@gnu.org; Mon, 10 Aug 2009 15:51:55 -0400
Received: by fxm1 with SMTP id 1so2522671fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 12:51:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cT83WAChVqbZ0g7CMaGBYLEmdcsfYmDLGNAOQ9Ur55c=;
	b=PNNRSlD2vIF+MyytIs7dIoNl7j+SDWJWuX8BgHGQnGzmxDRB/oR4lxaQnKSSFjVd/k
	wyl+IcA6zpoBZkVCW3XdkXw5IWjE3Lafk6wHzU8tRIcn8Ow6phSXwKUZjSpS54zEqv98
	GGfvBl3d5LiEfYftAUiDGA1iadrkt+S+NdYkc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BiSmbMR2wlvfZg54/7n25BowBtsqa/AzLdfTJmgVnGvbZow9FJwR/S76ktsW+JM9Oi
	lTP9KkB+1kcw3CzEQtDonAtNkAzfYfYfiileQEfngx51n9uyqhHRaK7PqOOTNeG1RXNI
	RxFzupJ7jVoT8kACM5PCZGSszkXGpzIQ6UnOw=
MIME-Version: 1.0
Received: by 10.204.58.73 with SMTP id f9mr6292860bkh.164.1249933914339; Mon, 
	10 Aug 2009 12:51:54 -0700 (PDT)
In-Reply-To: <a5d587fb0908101120v5a0cf05emd1e3448202bfb103@mail.gmail.com>
References: <20090810161040.GA16306@thorin>
	<a5d587fb0908101120v5a0cf05emd1e3448202bfb103@mail.gmail.com>
Date: Mon, 10 Aug 2009 21:51:54 +0200
Message-ID: <d7ead6de0908101251l536080f4ne4847ecb483cbb20@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RFC: 1.97 roadmap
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
X-List-Received-Date: Mon, 10 Aug 2009 19:52:02 -0000

>
> What is the state of graphics on EFI?
in efi/linux.c there is a stub with a mixture of UGA and direct
access. I would prefer to switch to own drivers since EFI tries to
"abstract" video. Bean has GOP patch but only few mobos support it.
>
> Thanks
>
> Michal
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


