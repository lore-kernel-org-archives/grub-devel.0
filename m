Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSbnd-0007FI-Ae
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 15:11:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSbnb-0007FB-EZ
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:11:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSbnW-00079q-Jk
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:11:50 -0400
Received: from [199.232.76.173] (port=44880 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSbnW-00079h-He
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:11:46 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:47957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <patrik.hornik@gmail.com>) id 1MSbnW-00036i-4P
	for grub-devel@gnu.org; Sun, 19 Jul 2009 15:11:46 -0400
Received: by bwz19 with SMTP id 19so2018028bwz.42
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 12:11:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:reply-to:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=q/lTu71uhlQCY0RKiSPaghOHeAZ/Mu0pb5ljKsim+iE=;
	b=rG6LwyJzLMtyFLfuX1xOlSLQnp9DCQI4u1ubirE2FsStLuNfLQOLPkB1OxifdUKXtk
	5nWkvvcWexClaIN5oKc+lnnmQeH4vMb9jWedYUNS6BGKbeo1uknRkG4gEz9r+NgUbBSe
	fj6YQqC3RdKnjjRnSW6zohr+LNoJHsH8uCRTg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:reply-to:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=JK2LB0SC6fS4BXbS9cNOkrreTpJ40o4A7hdAxi41+5Gfx1mXZD+7BoshXjYPWgfSeG
	7YszqI5fOdqdl3Os57dpMzGrI+zWcFGTG3X3pfxB71cwvjKW4XkJUA9vBswSXpN82NKS
	MKeVPXyp0vvZpWvQj4LeUx5aTxI8s7fOT0pt0=
MIME-Version: 1.0
Sender: patrik.hornik@gmail.com
Received: by 10.223.105.9 with SMTP id r9mr982172fao.66.1248030704663; Sun, 19 
	Jul 2009 12:11:44 -0700 (PDT)
In-Reply-To: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
Date: Sun, 19 Jul 2009 21:11:44 +0200
X-Google-Sender-Auth: ee103146d0bf2177
Message-ID: <1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
From: =?ISO-8859-1?Q?Patrik_Horn=EDk?= <patrik@dsl.sk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Sun, 19 Jul 2009 19:11:51 -0000

Bean, should Grub2 with this patch work if the boot partition is LVM
volume and LVM is placed on top of RAID 5 arrays?

Thanks,

Patrik


On Sat, Jul 18, 2009 at 16:11, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> This patch fixes a few bug in lvm.
>
> There can be multiple copies of meta data, it's not an error, ignore
> the extra copy instead of quit.
>
> In case of LVM on RAID, the raid device and first disk would have the
> same lvm header ! The raid device would be found first, so we don't
> replace pv->disk if it has been set.
>
> grub-probe doesn't work in LVM on RAID, as it only assume one layer of
> abstraction, the fix is not to rely on os, but uses grub to get the
> correct abstraction information.
>
> Fix grub-fstest to support lvm.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


