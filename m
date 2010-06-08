Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLzEW-0003is-Kk
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 09:52:48 -0400
Received: from [140.186.70.92] (port=56468 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLzEL-0003YP-6v
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:52:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <henrique.ferreiro@gmail.com>) id 1OLz3o-0007F4-GS
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:41:45 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:36748)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <henrique.ferreiro@gmail.com>) id 1OLz3o-0007Eu-C6
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:41:44 -0400
Received: by fg-out-1718.google.com with SMTP id 16so1612401fgg.12
	for <grub-devel@gnu.org>; Tue, 08 Jun 2010 06:41:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=pOcWEE6ErUqG+dUNHH5VPsONRV7mQmDEl6F0VW00ry8=;
	b=u5xIv4RrDoKyfFoJEIgP754jdwe3SBFKB8mpm6zcRwRkFxvJap5qZI0pqBcbvhQwWA
	yhISzYqCZrM2LkymuOTbfLenPww9yatVSrzvgz0LcW4JhYTuQSquzoSAcSIrvIfstr5I
	eQUSJsT6mPeFR7Vwu7T8RNZ0pLCdvO4S1VtPg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=PeUs0MnqPmsXLHJZZxJnxM8rHAtbsSdXrPiEFRBmPTjbhen/gFbvdoA8XFi3hbDlGu
	5cfnZPtCL+1sDJeujOEn8pigP4z9vClyhheYGiSsVUKgb4MnpHu/+TNycQfI21/QJ4Zg
	6uiCPXxXOp1IiHNwyeXi2yNGXy5Nw0HX/XfjM=
Received: by 10.87.42.2 with SMTP id u2mr96741fgj.79.1276004502236; Tue, 08 
	Jun 2010 06:41:42 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.86.92.16 with HTTP; Tue, 8 Jun 2010 06:41:22 -0700 (PDT)
In-Reply-To: <4C0D5600.20003@gmail.com>
References: <AANLkTimOJ9HoDUATUt6c4ItqeWqrqOjHxSHLCfjWaLkK@mail.gmail.com> 
	<4C0D5600.20003@gmail.com>
From: Henrique Ferreiro <henrique.ferreiro@gmail.com>
Date: Tue, 8 Jun 2010 14:41:22 +0100
Message-ID: <AANLkTikOF1Y_8-sHNOedc5jgQ_NSjC3F1NTcFaK_u8T9@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Vendor power-on button
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Jun 2010 13:52:46 -0000

> It looks correct. Did you try using GRUB_DEFAULT_BUTTON ?

Sorry I am not using mainline and I can't do such a change right now.

