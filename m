Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPU4R-0001vz-Tq
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 21:43:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPU4O-0001v5-VZ
	for grub-devel@gnu.org; Wed, 13 Feb 2008 21:43:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPU4N-0001uE-E0
	for grub-devel@gnu.org; Wed, 13 Feb 2008 21:43:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPU4N-0001u7-6m
	for grub-devel@gnu.org; Wed, 13 Feb 2008 21:43:27 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JPU4M-0007aY-JM
	for grub-devel@gnu.org; Wed, 13 Feb 2008 21:43:26 -0500
Received: by ti-out-0910.google.com with SMTP id a20so251075tia.10
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 18:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=0tD/qZzfa8MNPS0eexQliiN/MojtHeP27gwCR8dqTpM=;
	b=qTjcZi0XU1l/cRgDNAihw0fZOtPs7EjEIhcQKpyHfC4ahF/jtOMvGrVYGeKgkijkJEejipfFj3KsuOxDqepfYNl39q8juIm3QH3iAtYDOSKXnqOnOghrkB/GAotIcUaV0eRBtjQFL2i+LiBQZ06G+0SPNgNlJoKkjhHzvfQTJag=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tgrWLtMERUHUw8ozvhdC8ApBSv6GbwBKuUksJvJG9JL3hqSBaPapiUMpxb6rIljuU5Ic36XDX/sw0c0z3AbN/2ItNtBvpxl8ZHedIL6GVx9VLRMeho9q13UdkZgCp3vOWSogJ9Vc+PJQdfH/pEr0rvaVrg3lY8b7BepYDY+jP9M=
Received: by 10.110.37.17 with SMTP id k17mr723615tik.7.1202957002837;
	Wed, 13 Feb 2008 18:43:22 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 13 Feb 2008 18:43:22 -0800 (PST)
Message-ID: <ca0f59980802131843u7524dc5ew1d32cc07448306c7@mail.gmail.com>
Date: Thu, 14 Feb 2008 10:43:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fovk0e$j4c$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
	<1202766709.5108.7.camel@k9.localnet> <20080212111902.GC18073@thorin>
	<ca0f59980802121047i1b482dacvb606b120fbdfc5b6@mail.gmail.com>
	<20080212193650.GA3319@thorin>
	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>
	<fov95d$7sn$1@ger.gmane.org>
	<ca0f59980802130937w19d47caap68e43c19ebcb90d7@mail.gmail.com>
	<fovk0e$j4c$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Thu, 14 Feb 2008 02:43:29 -0000

On Feb 14, 2008 4:31 AM, walt <wa1ter@myrealbox.com> wrote:
> Yes, this works perfectly except that I still can't read my openbsd
> filesystem correctly.  I can list / but none of the subdirectories,
> and I can't even read a small text file from /.  (I guess that also
> means I can't properly read the directories in /).  Everything I try
> gives me 'out of partition' or similar.
>
> Progress! :o)

In that case, it should be a fs problem, what's the disk layout, how
big is your ufs partition ? It could be handy if you can make a small
image that produce similar results.

-- 
Bean


