Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EOzAw-0000ky-41
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2005 11:02:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EOzAs-0000jL-Sh
	for grub-devel@gnu.org; Mon, 10 Oct 2005 11:02:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EOzAr-0000iQ-Sv
	for grub-devel@gnu.org; Mon, 10 Oct 2005 11:02:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EOzAr-0000iD-Ng
	for grub-devel@gnu.org; Mon, 10 Oct 2005 11:02:45 -0400
Received: from [64.233.162.202] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EOzAr-0008Uk-EI
	for grub-devel@gnu.org; Mon, 10 Oct 2005 11:02:45 -0400
Received: by zproxy.gmail.com with SMTP id k1so727447nzf
	for <grub-devel@gnu.org>; Mon, 10 Oct 2005 08:02:44 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-pgp-agent:x-mailer;
	b=baZycEUL+hL1+QQ3h9sJ4PGev962Fy0EZBQwveMFHjqXg6fgXCcoUQpGi7gR1Bb/zDrYcP60Ym4WrZNqgNxwnCPWupW6ZtbhDiK/3zL8WZpeddEHkuhP3nqhIAHWZyOGyZoyYrHKqbEB1w+eii/uR/oIwYrW3tTHALLZKj1PuW0=
Received: by 10.36.100.3 with SMTP id x3mr2834085nzb;
	Mon, 10 Oct 2005 08:02:44 -0700 (PDT)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id m1sm2602297nzf.2005.10.10.08.02.44;
	Mon, 10 Oct 2005 08:02:44 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v734)
In-Reply-To: <20051010080833.GA16728@suse.de>
References: <DFC6AEC1-38E1-4092-B565-0D03AC2D6FA8@gmail.com>
	<20051010080833.GA16728@suse.de>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <C208F21A-868A-4733-8E18-19F23621AF63@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Mon, 10 Oct 2005 10:03:26 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Pgp-Agent: GPGMail 1.1.1 (Tiger)
X-Mailer: Apple Mail (2.734)
Subject: Re: Booting homebrew ELF kernel on NewWorld OpenFirmware 3.0?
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
X-List-Received-Date: Mon, 10 Oct 2005 15:02:47 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hello,

Thank you for your reply. Thus, all I need for OF 3.0 to load my    
``kernel'' is just a statically-linked ELF file, with proper  
endianness, and a _start symbol? Does anyone know how well OF 3.0  
deals with different endianness if at all?

Thanks again for the information and have a great day.

On Oct 10, 2005, at 3:08 AM, Olaf Hering wrote:

>  On Sun, Oct 09, Andrei Warkentin wrote:
>
>
>> I trying to cobble together a simple Hello World ``kernel'' on the
>> mac, and have a question concerning the booting specifics. I
>> understand that OF 3.0 groks ELF, but the ELF file should contain
>> some special information in the note section (and have the PT_NOTE
>> thing). This special information entails the values for load-base and
>> real-base (among other things) that are to be used. Here is where I
>> become confused.
>>
>
> Noone except IBM CHRP cares about the PT_NOTE.
> Proof: yaboot doesnt have one, and yaboot works fine for everyone.
>
> -- 
> short story of a lazy sysadmin:
>  alias appserv=wotan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (Darwin)

iD8DBQFDSoLCY/rXIPQviuERAk9GAJ4tv/4HABaAjQ76tFp+RbyJ95BmtwCaA78t
rkdVPC189DlMz1b2qjQkB9I=
=lqdQ
-----END PGP SIGNATURE-----


