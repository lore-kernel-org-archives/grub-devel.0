Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7bBR-0004OP-Eh
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 15:13:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7bBO-0004Nt-Ol
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:13:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7bBM-0004NQ-Qs
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:13:02 -0400
Received: from [199.232.76.173] (port=46287 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7bBM-0004NL-Ke
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:13:00 -0400
Received: from wa-out-1112.google.com ([209.85.146.182]:54955)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael.grunditz@gmail.com>) id 1K7bBM-0006ZJ-H5
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:13:00 -0400
Received: by wa-out-1112.google.com with SMTP id m34so3663531wag.10
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 12:12:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=z/DoR7+sj7DOM0Zz3Bfdx4kgdJd8pxsN4dfRbeSOfPg=;
	b=aNTptGTK/RhRouPk1T2xaxds44uV9d4zYylGp3rleF+6BKXEILScgCXu6XXPIFIbbg
	LFpVqQgJb2vNcinO+lZdb3DPj2HHFTG6qjbNpGxRpwaTUbdDlnIIC0bKRRDPL4rSr6cK
	W2Zb8v8q7zFktrnaqhtaTVDW+7aO56ivFz2BM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=gQNTXWw09MXUQG1ZFxTVr9qfUDNKVyu76NTaDvI7F3/CsNlypwWsX8OxR/u5HxszIO
	9daMk7NDP059WXJm/w1JMBT1N1yMATpTFMY8ywID3ntuIrBQa+uTmZf6MxYJfrUR+hJK
	kJE+pIVrFe7esLItnrhCXUKvlv0L2lxxRpeF0=
Received: by 10.114.39.16 with SMTP id m16mr4576458wam.98.1213470779030;
	Sat, 14 Jun 2008 12:12:59 -0700 (PDT)
Received: by 10.115.49.10 with HTTP; Sat, 14 Jun 2008 12:12:58 -0700 (PDT)
Message-ID: <275d2ee70806141212t58f8ee1cg7ce175acf596ec87@mail.gmail.com>
Date: Sat, 14 Jun 2008 21:12:58 +0200
From: "Michael Grunditz" <michael.grunditz@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614114430.GC5636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <275d2ee70806130834r54e97d41h44588683ae7c9f3@mail.gmail.com>
	<20080614114430.GC5636@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: riscos grub2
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
X-List-Received-Date: Sat, 14 Jun 2008 19:13:03 -0000

>
> There was someone working on a riscos port of GRUB, but it wasn't finished.
>
Update:

I have been able to run my own builds compiled with a arm-elf compiler.

I have another question. In riscos grub there is no multiboot option
only the linux loader. I want to specify the address in the kernel
that is the starting point, my case 0x164 . I have looked at the
source , but I only found such things in the multiboot module. The
kernel is linked with the -e flag to specify the start function , but
it seems like the linux loader is not using this information.

I have been able to run the same code , in a standalone file , where
the code starts at 0x0.

/Michael Grunditz


