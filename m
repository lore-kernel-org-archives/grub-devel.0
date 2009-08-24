Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mff0M-0004me-EN
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 15:14:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mff0J-0004gE-NC
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:14:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mff0E-0004TI-On
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:14:55 -0400
Received: from [199.232.76.173] (port=57536 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mff0E-0004T3-Lq
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:14:50 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:34183)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mff0E-0007k2-CH
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:14:50 -0400
Received: by bwz22 with SMTP id 22so2169311bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 12:14:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rG0F310QYYzwdhXWe0n9vTOeke6TK1QxmKsmSOkxZjE=;
	b=iay8aADC1/RXoF6ltRH+DVLAcUTJ8PXYYuoVrWPV1mtpybj+5q2zB2h9aCYu5fXjJD
	utxDbZ0J+/2Wg2MKPt8pVL5zoc+IGxbnxnMVH+6LGnfXFYS442OuTBP1ZM2nOOnpGMwY
	lWE8Cm6ZDmmmbJt9zueNfm36UnIAU8nfGysm0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oO4naMY0N69S/comIh0Q0oOMKr2ay4VBufgT6MkdtEuq1G120F9MFqaNbthqyvPwgr
	0ivh/9vO99/4x4TmB7AWnx6dYZkJfAtTP91ROIxEhwrbzm2v5xe1MBIm7eTszavz1Ji1
	OSAmsGpcIcpeBP8wRf3FUkxtWYS9fYJhx2A6U=
MIME-Version: 1.0
Received: by 10.204.13.201 with SMTP id d9mr1722005bka.12.1251141288855; Mon, 
	24 Aug 2009 12:14:48 -0700 (PDT)
In-Reply-To: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
Date: Mon, 24 Aug 2009 21:14:48 +0200
Message-ID: <d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 24 Aug 2009 19:14:56 -0000

On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> This patch fixes a few size limits of xfs fs.
Ping
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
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


