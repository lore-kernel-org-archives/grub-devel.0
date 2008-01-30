Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JK76I-0003Ua-7d
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 02:11:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JK76G-0003Th-74
	for grub-devel@gnu.org; Wed, 30 Jan 2008 02:11:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JK76E-0003Sz-HF
	for grub-devel@gnu.org; Wed, 30 Jan 2008 02:11:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JK76E-0003Ss-CC
	for grub-devel@gnu.org; Wed, 30 Jan 2008 02:11:10 -0500
Received: from wa-out-1112.google.com ([209.85.146.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JK76E-0006KI-0n
	for grub-devel@gnu.org; Wed, 30 Jan 2008 02:11:10 -0500
Received: by wa-out-1112.google.com with SMTP id k34so212116wah.10
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 23:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=dnS8yrZcqeinmlorCMoWxLNxC10lVgv7HDDrdvn9AHg=;
	b=BStOXi493BTpoOc0kLLuTr/Fdq7in9+7BddzyWmvZ19JzAs2CHvKxR9pO7xQ1v/39V/Z31yMJ22Ckj3CsnacLio6HEaOAWu18P6WSXX3QAztIoy86LRNblyTWdfVQDZRbbtdfjE/Y3HwjwMX4fVHjaPma50uTEZsrIUVHTw074s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AyjkcwBphAHXvLgE7jwOrMikBzFKvcRouqXlRq2TjY+P4HAtKCJnKEaSPAxt4llDihLC10dNbPS9qipCEHZ6lQt5rsmiAnjK3SK4Sbj49Ot4HY0widyEQQlEnAHqPVW3hqbS12LEAM50XvVqFk6rsbXqepvmcNljMqmEEH1pSDI=
Received: by 10.110.21.17 with SMTP id 17mr10105tiu.49.1201677066409;
	Tue, 29 Jan 2008 23:11:06 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 23:11:06 -0800 (PST)
Message-ID: <ca0f59980801292311q4240d378ue86399033f1d3a1f@mail.gmail.com>
Date: Wed, 30 Jan 2008 15:11:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080129213911.GA4954@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080129122733.GA24823@thorin> <20080129132922.GC26291@thorin>
	<20080129144733.GF18831@tufnell.london.poggs.net>
	<20080129151529.GB3869@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin> <479F9B60.1080509@poggs.co.uk>
	<20080129213911.GA4954@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Wed, 30 Jan 2008 07:11:12 -0000

On Jan 30, 2008 5:39 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jan 29, 2008 at 09:32:16PM +0000, Peter Hicks wrote:
> >
> > It appears that grub is no longer able to read from an xfs filesystem, and
> > an example 32Mb image is contained in a .bz2 file linked to from the bug
> > page above.
>
> Available at:  http://stash.poggs.com/grub-xfs-example.bz2
>
> It can be reproduced with qemu at least.  I gave it a try but get lost too
> easily on filesystem stuff.  Anyone feels like having a look? Bean what do
> you think? :-)

when using grub-fstest, i can list and compare files in the example
xfs, but if i run it in qemu, it shows

qemu: fatal: Trying to execute code outside RAM or ROM at 0x2e2e002e

i guess it's caused by invalid memory access somewhere.

-- 
Bean


