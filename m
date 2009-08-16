Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McljF-0006AS-7H
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 15:49:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McljC-0006AC-TI
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:49:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mclj6-0006A0-SI
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:49:17 -0400
Received: from [199.232.76.173] (port=34962 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mclj6-00069w-Kf
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:49:12 -0400
Received: from mail-fx0-f219.google.com ([209.85.220.219]:38054)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mclj6-0004pw-8u
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:49:12 -0400
Received: by fxm19 with SMTP id 19so2089187fxm.2
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 12:49:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ndyUUc1iRCWckCDQ1DvIV77DtabQbawoaSqUQQtXF8Q=;
	b=F7AsqTr/5mErpC5j+ZHjVXdezgygzihS3OkhGXJ44+NMcWacbx9Q6Enhn2BO+1CRpR
	ckW+5cCnWNXfQ58O4//MfDnL1KdLwCOSdco8xmmwhsgJce1F594S40FiOZmfA4WrxCg7
	VuEdDeShPkCl54fnHrrwl0/njek2IrkJ4bjtg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mMInaZ1rEMjnWhGFQsfy5OR0ra9rsxL9dvRw/ixnryU6XLgmFO5v+h6Yvxmf9uV6R4
	M7vbKjDbniq62fwUs5LbOLTyyY+W1q6ijoVWp2Vm/ImbbFSH87SrZMUozVVsg7YDBHKo
	pDwCgoe4HJM9GIJvPHtJK518JCM0OJ+XDp3k0=
MIME-Version: 1.0
Received: by 10.204.115.73 with SMTP id h9mr783053bkq.39.1250452151080; Sun, 
	16 Aug 2009 12:49:11 -0700 (PDT)
In-Reply-To: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
Date: Sun, 16 Aug 2009 21:49:11 +0200
Message-ID: <d7ead6de0908161249y107ab626s39de103291b9411d@mail.gmail.com>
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
X-List-Received-Date: Sun, 16 Aug 2009 19:49:19 -0000

On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> This patch fixes a few size limits of xfs fs.
>
For sector numbers I would recommend to use grub_disk_addr_t but
otherwise the patch looks good. Provided you write a Changelog and it
passes the test, I'm ok with you comitting it.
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


