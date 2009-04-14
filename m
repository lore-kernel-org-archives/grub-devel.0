Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ltn6j-00060L-Ur
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 14:11:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ltn6j-00060G-CQ
	for grub-devel@gnu.org; Tue, 14 Apr 2009 14:11:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ltn6e-0005zk-GD
	for grub-devel@gnu.org; Tue, 14 Apr 2009 14:11:40 -0400
Received: from [199.232.76.173] (port=54479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ltn6e-0005zh-CS
	for grub-devel@gnu.org; Tue, 14 Apr 2009 14:11:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:26750)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ltn6d-0002rX-SM
	for grub-devel@gnu.org; Tue, 14 Apr 2009 14:11:36 -0400
Received: by ti-out-0910.google.com with SMTP id y8so2098044tia.10
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 11:11:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=SgXtO6Bc0SnpGhe0djwnaUkGtZt4PjVs+nCIOvBZZ9s=;
	b=nWD/VLqt185Oy1WCXfvBHvPPzSzfpyRyv8N1UWAAJAbOX7IpQv2+hMiPdXQjhs1S4p
	EfZCSQ13bausH7VGjOEMxGDHu9zBv7SNWKjpmumn8fh+3Wvjvo1uAitW2uC0TnqJyv6V
	YjD21rDczwj7+rdoKcYuwVzr+H2rMiyDRwcZU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QEQNXMwL8akhVx6OmPVUCpfUmAM+T8c1CPVyVZOKZCtR/96i90iPGZTT8Aha6G7yXj
	ZAy595D7k+aQJwazgQpQgktHGFMAjS3Y1EI0bJHT9HNS1/6eHkgWfj7zFLcCGE+Xx/Wv
	e6vOqZ8PVAV0hlUyDPr5Z8hPF4MNW8c5yPcwA=
MIME-Version: 1.0
Received: by 10.110.63.17 with SMTP id l17mr7910646tia.48.1239732694121; Tue, 
	14 Apr 2009 11:11:34 -0700 (PDT)
In-Reply-To: <200904150047.56323.okuji@enbug.org>
References: <ca0f59980904110749k5234347ft60733723afffb11a@mail.gmail.com>
	<200904150047.56323.okuji@enbug.org>
Date: Wed, 15 Apr 2009 02:11:34 +0800
Message-ID: <ca0f59980904141111m3c1fa701nf7cdf464b79c9da2@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #1: auto generate handler.lst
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
X-List-Received-Date: Tue, 14 Apr 2009 18:11:41 -0000

Hi,

committed.

On Tue, Apr 14, 2009 at 11:47 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Saturday 11 April 2009 23:49:03 Bean wrote:
>> Hi,
>>
>> This patch generate handler.lst using the register functions. In
>> normal.mod, it reads handler.lst and register commands like:
>>
>> terminal_output.gfxterm
>> ...
>>
>> It also rename static function get_line in normal/main.c to
>> grub_file_getline.
>
> Very good. Please check it in.
>
> Thanks,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


