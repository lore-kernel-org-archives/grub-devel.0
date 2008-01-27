Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJDbD-0008AP-2O
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 14:55:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJDbB-00087l-55
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:55:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJDb9-00084r-Ey
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:55:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJDb9-00084o-7O
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:55:23 -0500
Received: from wa-out-1112.google.com ([209.85.146.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJDb8-0005s3-SK
	for grub-devel@gnu.org; Sun, 27 Jan 2008 14:55:23 -0500
Received: by wa-out-1112.google.com with SMTP id k34so3294488wah.10
	for <grub-devel@gnu.org>; Sun, 27 Jan 2008 11:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=fshiv2w/lpm8sl1wH24xQJ8qGuzFxgxppLPdzdZSTzY=;
	b=fzmyRSx83Y22YC2oo/iPxvikPkS1NW2Rar1od6TDFXmdrXEEcYQAMbVxbXUjEPNFZJvRQTAARxX22IXqzyfmVexonQnXAiYexLdwkMdMTMpaxxBGqZiLql54QJKIMLEZRnHO2Q0rtklxGJOy0JNCbg5zfY2jQKmbiZYt4VxboRc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=mYDA7JmDLxVOudjca/0dCEdn2KsLdAUlzooS2m4bXPFm3PKFveFtAmqrFxThRDAEJyrKo5Au6rt0z6LjwMxmKJsGfpTz51+kN+cVm2PLLWvWMgnKCrUdUnCh90/QsawX1H1n2LjkQs7+3MDP6a3NuyP1SlWn3xCg7seCAasQb8Q=
Received: by 10.110.39.5 with SMTP id m5mr1730514tim.55.1201463719725;
	Sun, 27 Jan 2008 11:55:19 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sun, 27 Jan 2008 11:55:19 -0800 (PST)
Message-ID: <ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
Date: Mon, 28 Jan 2008 03:55:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080127194135.GA7041@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Sun, 27 Jan 2008 19:55:25 -0000

On Jan 28, 2008 3:41 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Jan 28, 2008 at 02:53:14AM +0800, Bean wrote:
> > Hi,
> >
> > This patch add support for a.out kernel, which includes the 4th loader
> > of BSD system. For example, to start FreeBSD:
>
> Cool!
>
> How FreeBSD-specific is this?  Will the same module apply to other a.out
> binaries ?  (I ask since you gave it a generic name)

it's an old format of the unix system:

http://en.wikipedia.org/wiki/A.out

-- 
Bean


