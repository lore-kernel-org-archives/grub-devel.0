Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IgR3d-0002b9-2n
	for mharc-grub-devel@gnu.org; Fri, 12 Oct 2007 16:24:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IgR3b-0002Z9-PQ
	for grub-devel@gnu.org; Fri, 12 Oct 2007 16:24:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IgR3Z-0002Vb-AM
	for grub-devel@gnu.org; Fri, 12 Oct 2007 16:24:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IgR3Z-0002VY-2p
	for grub-devel@gnu.org; Fri, 12 Oct 2007 16:24:25 -0400
Received: from py-out-1112.google.com ([64.233.166.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1IgR3Y-00073s-Om
	for grub-devel@gnu.org; Fri, 12 Oct 2007 16:24:24 -0400
Received: by py-out-1112.google.com with SMTP id a73so2029597pye
	for <grub-devel@gnu.org>; Fri, 12 Oct 2007 13:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	bh=VRfQLdG/SSUTxDhoLt3OrhB/BvnqjvRFuCCZ6mtgsws=;
	b=ofB1xEI/YyiYkWrBpovu95kAArICTahoqEmQPWUExfFY0qLElXWlkBBurx4YfXQiRjFCfKQRwEQRuXyiJrzaxc8ZNY5f+J3fZDwa8YPuqKDtFNMK1r2HJQYaW9wZX+zHawLkSO2XUwLAtO37hegJGNGPvzbDPnKWHYwmkPiPIaU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=Yy4ipvvsLtanl/SUkFHzYZqV/o6zMTUapag+H1NImFvCPTf/IY6aFThuM8j8WUmyWuKO7NsOzFZ00u69DzTcpuVEYSQqu+p6xl1nLvcw1d5RtlFeLLQMxKVWrQjS78HtzREQs5emKPIVJIFfKRp3McpasU63/rp/k8ghJTGSNdA=
Received: by 10.65.233.16 with SMTP id k16mr7321844qbr.1192220663241;
	Fri, 12 Oct 2007 13:24:23 -0700 (PDT)
Received: from ?192.168.1.64? ( [74.136.217.200])
	by mx.google.com with ESMTPS id c5sm677724qbc.2007.10.12.13.24.22
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 12 Oct 2007 13:24:22 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20071012161955.GA26491@thorin>
References: <20071012161955.GA26491@thorin>
Content-Type: text/plain; charset=KOI8-R; delsp=yes; format=flowed
Message-Id: <6EA40803-2CCB-42B2-A92D-E33804B93187@gmail.com>
Content-Transfer-Encoding: quoted-printable
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Fri, 12 Oct 2007 15:24:06 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ELF program header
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
X-List-Received-Date: Fri, 12 Oct 2007 20:24:28 -0000

12.10.2007, =D7 11:19, Robert Millan =D0=C9=D3=C1=CC(=C1):

>
> It seems that grub-mkimage generates awkward ELF files, in which =20
> the Program
> header table is at the end of the file instead of right after the =20
> ELF header.
>
> I know very little about ELF, but:
>
>   - This figure in ELF standard seems to indicate which is the =20
> "normal" (not
>   sure if mandatory) location:
>
>     http://www.cs.ucdavis.edu/~haungs/paper/node11.html
>
>   - Our own ELF loader doesn't like phdroff > 0x2000 either, from
>     loader/i386/pc/multiboot.c:
>
>   /* FIXME: Should we support program headers at strange =20
> locations?  */
>   if (ehdr->e_phoff + ehdr->e_phnum * ehdr->e_phentsize > =20
> MULTIBOOT_SEARCH)
>     return grub_error (GRUB_ERR_BAD_OS, "program header at a too =20
> high offset");
>
> This breaks self-boot in the LinuxBIOS target.  Moving the Program =20
> header
> (see attached patch) fixed it, with no apparent drawbacks or =20
> regressions in
> any of the ELF loaders around (tested on LinuxBIOS ELF loader and =20
> Efika OF).
>
> I'm not completely sure of its correctness though, and would =20
> appreciate if
> someone with a better understanding of ELF can comment on it.  In =20
> particular,
> I don't know if my proposed solution could overwrite valid data.  =20
> Are the
> segments garanteed to always leave room for the program header, do we
> have to explicitly check for that, or perhaps we need to relocate =20
> the segments
> when needed?

I don't think the ELF TIS says anything about location of PHDRs. =20
That's the whole point of EHDR - so that the location, size of each =20
entry, and count can be variable. The only invalid case would be for =20
phoff or phoff + phentcount * phentsize to exceed end of file offset.

>
> --=20
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
> <phdr.diff>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



