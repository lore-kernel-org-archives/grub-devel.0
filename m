Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWtzh-0007wP-NC
	for mharc-grub-devel@gnu.org; Sat, 23 Aug 2008 10:21:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWtzf-0007wK-Ta
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:21:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWtzd-0007w5-Ha
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:21:30 -0400
Received: from [199.232.76.173] (port=37517 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWtzd-0007w2-Bw
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:21:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:34474)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KWtzc-0003fi-VJ
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:21:29 -0400
Received: by ti-out-0910.google.com with SMTP id u5so510851tia.10
	for <grub-devel@gnu.org>; Sat, 23 Aug 2008 07:21:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Ib+oziIv0ym/P3a55pfGSjwMm4QfSqxAYtJInxFmr0E=;
	b=pRpLxPtjwIGhemLbmyNudAnm5G6PMBEhslzI46tawcyFVOc9xdswXE0Fy/RycqsqCj
	6OUsd9haVp993nYU4kEPjrIcpwBdvCohMLlhfASu+tWjExG34EiKN/4LJeC5gViW43FL
	VYdHdTSMgrqHZCa/O324ucCjs91OUCJtUOZjw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=UssVQUeviBVPqCuSsnngyNWRyiXcCeCzoy+ZpyFUDW/zDjhYLOY1JzDUPg5KkUtTvn
	ajAUvTUtR9tE3PPHdlAeNzaxIb9LG5jfYyEKiNK2zNFfcCIAbY/V/lj78pOQdXfm7gIU
	YS4pPXKtZY338ZMVtWV27fhdj2StohDS2FkNc=
Received: by 10.110.47.17 with SMTP id u17mr2592745tiu.27.1219501287104;
	Sat, 23 Aug 2008 07:21:27 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 23 Aug 2008 07:21:27 -0700 (PDT)
Message-ID: <ca0f59980808230721j16ed9c80t6f3fc3a75535456@mail.gmail.com>
Date: Sat, 23 Aug 2008 22:21:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980808211037g3234dcbcw60a2f21fa0ff8b71@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808211037g3234dcbcw60a2f21fa0ff8b71@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for EFI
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
X-List-Received-Date: Sat, 23 Aug 2008 14:21:32 -0000

On Fri, Aug 22, 2008 at 1:37 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch fix two bugs in the EFI port:
>
> 1, grub_longjmp (x86_64 EFI):
>
> Return 1 when val = 0. This behavior is consistent with grub_longjmp
> of i386 platform.
>
> 2, genfslist.sh and genpartmaplist.sh
>
> In EFI, the kernel is in a module kernel.mod. genfslist.sh scans the
> source for grub_fs_register, so kernel.mod would be included in fs.lst
> and partmap.lst, which cause serious problem when grub try to load
> extra file system modules. This patch simply ignore kernel.mod in
> genfslist.sh and genpartmaplist.sh.
>
> 2008-08-22  Bean  <bean123ch@gmail.com>
>
>        * normal/x86_64/setjmp.S (grub_longjmp): Return 1 when val = 0.
>
>        * genfslist.sh: Ignore kernel.mod.
>
>        * genpartmaplist.sh: Likewise.

Committed.

-- 
Bean


