Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5dNV-00072C-Qg
	for mharc-grub-devel@gnu.org; Sun, 17 May 2009 06:13:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5dNR-000717-L0
	for grub-devel@gnu.org; Sun, 17 May 2009 06:13:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5dNK-0006wt-WD
	for grub-devel@gnu.org; Sun, 17 May 2009 06:13:51 -0400
Received: from [199.232.76.173] (port=55838 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5dNK-0006wV-Oy
	for grub-devel@gnu.org; Sun, 17 May 2009 06:13:46 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:33163)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M5dNK-0001rE-EL
	for grub-devel@gnu.org; Sun, 17 May 2009 06:13:46 -0400
Received: by ewy6 with SMTP id 6so3526159ewy.42
	for <grub-devel@gnu.org>; Sun, 17 May 2009 03:13:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=r3vOZvaXF5WbBNlwuf37Vb7vSOOo9rdFrW49tNM6HtI=;
	b=BJmaM1eAJx3rgZ11dvwGoGAxT2C8hdxO/RCj2MwpElwtj7GpiOGdhMumGjLb+zJ4C2
	rHaIDqLDhAHmNnTkT95IPL4PwEGwPXlBzPUHjVz6WbLH0uRWhLI81rGS3iLw2WUye1i4
	74r0TX3fcIIqms+j5nBi/aAlMVef3jVwdEdq4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZdMKk4Rhjqx+Dpmi/dhVK2qFmVOU0aEmcbTtaQV/bPVQOHPfINxUpAWjm0kfw+Zd/H
	o2sgAStzUeJeSwJaIX92LCeani14j68w4rQU4jvEBkeRdzpfJcO8J719CmFJmKHvvcg7
	O7q0W/W3gH7x7LfvJCOR6uwvsdF1NagJhFThs=
MIME-Version: 1.0
Received: by 10.210.11.17 with SMTP id 17mr3038445ebk.84.1242555225402; Sun, 
	17 May 2009 03:13:45 -0700 (PDT)
In-Reply-To: <20090517053338.32177.43678.stgit@ct.roinet.com>
References: <20090517053338.32177.43678.stgit@ct.roinet.com>
Date: Sun, 17 May 2009 12:13:45 +0200
Message-ID: <d7ead6de0905170313n52cc457cr47897be47db68b19@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use common linker script for all i386-pc systems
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
X-List-Received-Date: Sun, 17 May 2009 10:13:54 -0000

Hello.

On Sun, May 17, 2009 at 7:33 AM, Pavel Roskin <proski@gnu.org> wrote:
> This allows us to remove checks for the linker symbols for the beginning
> and the end of the .bss section. =A0Instead, we use the names from the
> linker script. =A0Another benefit is a better unification of the build
> system.
>
I have nothing against this patch. However it modifies similar parts
of build system as my Apple's CC patch. Could we perhaps get my patch
in first? Also Apple's LD has no support for  linker scripts so
unification will not be complete.
> diff --git a/conf/i386-pc.lds b/conf/i386-pc.lds
> new file mode 100644
> index 0000000..a41cac7
> --- /dev/null
> +++ b/conf/i386-pc.lds
> @@ -0,0 +1,53 @@
> +/* Linker script to create grub .img files on Cygwin. =A0*/
This comment is out of sync
> =A0VARIABLE(grub_end_addr)
> - =A0 =A0 =A0 .long =A0 END_SYMBOL
> + =A0 =A0 =A0 .long =A0 __bss_end__
This variable isn't used at all. In my Apple's CC patch I just remove it

--=20
Regards
Vladimir 'phcoder' Serbinenko


