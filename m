Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQTnJ-0008LZ-S3
	for mharc-grub-devel@gnu.org; Wed, 29 Aug 2007 16:05:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQTnI-0008LM-6x
	for grub-devel@gnu.org; Wed, 29 Aug 2007 16:05:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQTnG-0008KJ-Cb
	for grub-devel@gnu.org; Wed, 29 Aug 2007 16:05:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQTnG-0008KG-9b
	for grub-devel@gnu.org; Wed, 29 Aug 2007 16:05:38 -0400
Received: from an-out-0708.google.com ([209.85.132.247])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IQTnF-0004Bd-D7
	for grub-devel@gnu.org; Wed, 29 Aug 2007 16:05:38 -0400
Received: by an-out-0708.google.com with SMTP id c25so54919ana
	for <grub-devel@gnu.org>; Wed, 29 Aug 2007 13:04:00 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fRqq8VYr2OpFboZEWjJYVWq2zZidWxeOHGYNVmTXDXeSzKd/nuovrqxhEt/ty5ylbeF8it5C499ikcN7VfmL6SHvziZy2qV460MQ+V4sHDT1ySb2T4E2VIScygWu97FEEJMun53bJcGkwlrhoa1QCDjVsS1BHJgg1HGvHhOF0lU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=snSN0qAXX+Gf2jWc5RY3ZDcAEpCxuGuUQmEcFQgxQcg123ubL6emedrhtxrGRgD7g76RqTCKl64gXfejbkiC2PmMqDUmYQwXRAFJUZ0VPdZIISuRQhPSfE1s3uFlqXkc7TpozdGBSz3hjS9/n0OycgOJHQlvkq5W8dWnY6OBquQ=
Received: by 10.100.190.8 with SMTP id n8mr1074696anf.1188417839115;
	Wed, 29 Aug 2007 13:03:59 -0700 (PDT)
Received: by 10.100.91.2 with HTTP; Wed, 29 Aug 2007 13:03:59 -0700 (PDT)
Message-ID: <9f50a7a00708291303s5b44c11by5d1e026cbc97b25f@mail.gmail.com>
Date: Wed, 29 Aug 2007 15:03:59 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46D5C3FB.2020807@redback.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <46D5C3FB.2020807@redback.com>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: GRUB on powerpc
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
X-List-Received-Date: Wed, 29 Aug 2007 20:05:40 -0000

Hollis Blanchard can better answer this but I think I have most the
answers for you..see below.

On 8/29/07, Proneet Biswas <proneetb@redback.com> wrote:
>
>  Hi,
>    I am fairly new to the grub bootloader. So if the question is already
> answered, please feel free to point me to the relevant pointers/FAQ. We are
>    trying to use GRUB on a new powerpc based platform for loading 2.6 linux
> kernel.
>    Q1: Which is the latest stable version which I should start with ?

Grab the latest cvs build.

>    Q2: Will this require openfirmware to be involved at any intermediate
> stage of loading or GRUB would be able to directly load the kernel.

Yes current powerpc port does require open firmware.
http://grub.enbug.org/TestingOnPowerPC

>    Q3: Are there any specific limitations on the kind of file systems or
> storage media for loading kernel ?

The grub  have to be on a FAT filesystem so that Open Firmware can
read them. I've only tested it with the kernel in the same filesystem.
But since grub can read ext3 I see no reason why it shouldn't be able
to read the kernel from another partition formated ext3...though I
have not tried this.

>
>
>  Regards
>  Proneet.
>  --
> ----------------------------------------------------------------------------
> -
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


