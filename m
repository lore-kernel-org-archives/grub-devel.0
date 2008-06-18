Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8vrN-00058R-GV
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 07:29:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8vrL-00057j-0J
	for grub-devel@gnu.org; Wed, 18 Jun 2008 07:29:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8vrI-00057W-VG
	for grub-devel@gnu.org; Wed, 18 Jun 2008 07:29:49 -0400
Received: from [199.232.76.173] (port=60422 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8vrI-00057T-RY
	for grub-devel@gnu.org; Wed, 18 Jun 2008 07:29:48 -0400
Received: from ag-out-0708.google.com ([72.14.246.249]:11985)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8vrI-0007u5-4l
	for grub-devel@gnu.org; Wed, 18 Jun 2008 07:29:48 -0400
Received: by ag-out-0708.google.com with SMTP id 31so1185287agc.10
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 04:29:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=HLb2jwtZCm2y3pgfLMqWe6p4enJsRxeauXZnnE4pm7w=;
	b=DC9rsGpYtSNCJbmRoTgX4L9ewWWVae+V/o8yjbaXjJLzWR/D591UnrLFbHFGX9s6v3
	ajHwA8jGtJfSrw2OEQZ/FNvZTbU+QkiF+UYM7FJWRprL2ZqBk8iviB+gIUf39XrPzDET
	zPrd9YdPFWS+yLbhnULlADuOxdvBYn/hcG3BU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=bwmnh6cCPGUCoF2XyPW6mF8+vIAMpZ7j4AJbcnGYuZ8C3pz0K79Yr1SFl0U/QhvuRf
	hJnlsHgSiXysLo/cIAfALBqOqsL+YoCcSmtJ7ZfM/Ric+iW1DKGIeOfZDLoAWzSWqeD1
	iHJyiUDRlMhkZ2wGkwiFYwPchnXYWI09NMtzk=
Received: by 10.110.3.15 with SMTP id 15mr350733tic.15.1213788585772;
	Wed, 18 Jun 2008 04:29:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 18 Jun 2008 04:29:45 -0700 (PDT)
Message-ID: <ca0f59980806180429x5b2c455r1da955139d4a37d0@mail.gmail.com>
Date: Wed, 18 Jun 2008 19:29:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213774615.21026.18.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080615174819.GA3506@thorin>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
	<1213758847.6330.59.camel@localhost> <1213760967.2940.8.camel@rd>
	<ca0f59980806172355r7baa70cbk606c91d4810b4302@mail.gmail.com>
	<1213774615.21026.18.camel@rd>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 11:29:51 -0000

On Wed, Jun 18, 2008 at 3:36 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Wed, 2008-06-18 at 14:55 +0800, Bean wrote:
>
>> You can try Robert's case:
>>
>> grub-mkimage -d . -o core.img pc ext2 lvm raid
>
> 50764  image
> 35090  image.lzo
> 27308  image.gz
> 27012  image.bz2
> 24470  image.lzma
>
>> The uncompressed part need to be added as well, which is 1280 byte.
>
> It's actually going to depend on the decompression algorithm.
>
>> My concern about other compression is that even if space problem can
>> be fixed now, but the limit is not far away, so we may have to worry
>> about it again when new code is added, lzma could be a way to solve
>> this once and for all.
>
> We would save 7782 bytes going to gzip or 10620 bytes going to lzma.
> There is not much difference as long as we abandon lzop in favor of
> something else.

Hi,

I'm sorry, I forget about an important module, biosdisk, would you run
the test again with the following modules ?

biosdisk pc ext2 lvm raid

The uncompressed part, without decompresser, is about 1K. If we count
the decompresser, I'd say it's between 1K to 3K.

-- 
Bean


